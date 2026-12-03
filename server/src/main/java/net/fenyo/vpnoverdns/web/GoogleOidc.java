package net.fenyo.vpnoverdns.web;

import java.io.IOException;
import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.Duration;
import java.util.Base64;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.stream.Collectors;

import net.fenyo.vpnoverdns.db.Database.GoogleIdentity;

/**
 * Sign-in with Google, OpenID Connect authorization code flow with PKCE (S256), state and nonce. The ID token comes
 * straight from Google's token endpoint over TLS, authenticated with the client secret: as OpenID Connect Core 1.0
 * §3.1.3.7 allows in this case, its signature is not checked, but its issuer, audience, expiry and nonce are.
 */
final class GoogleOidc {
    private static final String AUTH = "https://accounts.google.com/o/oauth2/v2/auth";
    private static final String TOKEN = "https://oauth2.googleapis.com/token";

    private final String clientId;
    private final String clientSecret;
    private final String redirectUri;
    private final HttpClient http = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(10)).build();

    GoogleOidc(final String clientId, final String clientSecret, final String redirectUri) {
        this.clientId = clientId;
        this.clientSecret = clientSecret;
        this.redirectUri = redirectUri;
    }

    boolean configured() {
        return !clientId.isEmpty() && !clientSecret.isEmpty();
    }

    static String challenge(final String verifier) {
        try {
            final byte[] h = MessageDigest.getInstance("SHA-256").digest(verifier.getBytes(StandardCharsets.US_ASCII));
            return Base64.getUrlEncoder().withoutPadding().encodeToString(h);
        } catch (final NoSuchAlgorithmException e) {
            throw new IllegalStateException(e);
        }
    }

    private static String form(final Map<String, String> params) {
        return params.entrySet().stream()
                .map(e -> URLEncoder.encode(e.getKey(), StandardCharsets.UTF_8) + "=" + URLEncoder.encode(e.getValue(), StandardCharsets.UTF_8))
                .collect(Collectors.joining("&"));
    }

    String authorizationUrl(final String state, final String nonce, final String verifier) {
        final Map<String, String> p = new LinkedHashMap<>();
        p.put("client_id", clientId);
        p.put("redirect_uri", redirectUri);
        p.put("response_type", "code");
        p.put("scope", "openid email profile");
        p.put("state", state);
        p.put("nonce", nonce);
        p.put("code_challenge", challenge(verifier));
        p.put("code_challenge_method", "S256");
        p.put("prompt", "select_account");
        return AUTH + "?" + form(p);
    }

    /** Exchanges the authorization code and checks the ID token. */
    GoogleIdentity exchange(final String code, final String verifier, final String nonce) throws IOException, InterruptedException {
        final Map<String, String> p = new LinkedHashMap<>();
        p.put("code", code);
        p.put("client_id", clientId);
        p.put("client_secret", clientSecret);
        p.put("redirect_uri", redirectUri);
        p.put("grant_type", "authorization_code");
        p.put("code_verifier", verifier);
        final HttpRequest req = HttpRequest.newBuilder(URI.create(TOKEN)).timeout(Duration.ofSeconds(15))
                .header("Content-Type", "application/x-www-form-urlencoded")
                .POST(HttpRequest.BodyPublishers.ofString(form(p))).build();
        final HttpResponse<String> resp = http.send(req, HttpResponse.BodyHandlers.ofString());
        if (resp.statusCode() != 200) throw new IOException("token endpoint: HTTP " + resp.statusCode() + " " + resp.body().replaceAll("\\s+", " "));
        final Object idToken = Json.object(resp.body()).get("id_token");
        if (!(idToken instanceof String jwt)) throw new IOException("no id_token in the answer of the token endpoint");
        final String[] parts = jwt.split("\\.");
        if (parts.length != 3) throw new IOException("malformed id_token");
        final Map<String, Object> c = Json.object(new String(Base64.getUrlDecoder().decode(parts[1]), StandardCharsets.UTF_8));
        final String iss = str(c, "iss");
        if (!"https://accounts.google.com".equals(iss) && !"accounts.google.com".equals(iss)) throw new IOException("bad issuer " + iss);
        final Object aud = c.get("aud");
        if (!(clientId.equals(aud) || (aud instanceof java.util.List<?> l && l.contains(clientId)))) throw new IOException("bad audience");
        if (c.get("azp") != null && !clientId.equals(c.get("azp"))) throw new IOException("bad authorized party");
        if (!(c.get("exp") instanceof Number exp) || exp.longValue() * 1000 < System.currentTimeMillis() - 60_000) throw new IOException("expired id_token");
        if (!nonce.equals(c.get("nonce"))) throw new IOException("bad nonce");
        final String sub = str(c, "sub");
        if (sub == null || sub.isEmpty()) throw new IOException("no subject in the id_token");
        return new GoogleIdentity(sub, str(c, "email"), Boolean.TRUE.equals(c.get("email_verified")) || "true".equals(c.get("email_verified")),
                str(c, "name"), str(c, "given_name"), str(c, "family_name"), str(c, "picture"), str(c, "locale"), str(c, "hd"));
    }

    private static String str(final Map<String, Object> m, final String k) {
        final Object v = m.get(k);
        return v == null ? null : v.toString();
    }
}
