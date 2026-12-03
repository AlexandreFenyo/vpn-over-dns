// Top right of every page: "Sign in / Create account", or the name of the signed-in user and a link to the account.
document.addEventListener("DOMContentLoaded", function () {
  var box = document.getElementById("account");
  if (!box || !window.fetch) return;
  fetch("/account/me", { credentials: "same-origin", cache: "no-store" })
    .then(function (r) { return r.ok ? r.json() : null; })
    .then(function (me) {
      if (!me || !me.signedIn) return;
      box.textContent = "";
      var a = document.createElement("a");
      a.href = "/account/";
      a.className = "signup";
      a.textContent = (me.name || "My account") + " · My account";
      box.appendChild(a);
    })
    .catch(function () {});
});
