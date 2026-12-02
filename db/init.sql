-- VPN-over-DNS schema, applied once when the PostgreSQL volume is created.

CREATE TABLE users (
    id         BIGSERIAL PRIMARY KEY,
    username   TEXT NOT NULL UNIQUE,
    -- the uuid is the only credential sent by clients (inside each tunnel message)
    uuid       TEXT NOT NULL UNIQUE,
    type       TEXT NOT NULL DEFAULT 'NORMAL'
               CHECK (type IN ('NORMAL', 'TRIAL', 'BLOCKED', 'INITIALIZE', 'ANONYMOUS')),
    -- crypt(password, gen_salt('bf')) (pgcrypto), set by "manage.sh passwd"; used by getuuid / vpnoverdns.pl -i
    password_hash TEXT,
    -- optional message displayed by clients at each connection (GetMessage)
    message    TEXT,
    bytes_in   BIGINT NOT NULL DEFAULT 0,
    bytes_out  BIGINT NOT NULL DEFAULT 0,
    watch      BOOLEAN NOT NULL DEFAULT FALSE,
    slowdown   BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    last_seen  TIMESTAMPTZ
);

-- Addresses DNS messages come from: usually the recursive resolver of the client, not the client itself.
CREATE TABLE ips (
    ip         TEXT PRIMARY KEY,
    type       TEXT NOT NULL DEFAULT 'NORMAL' CHECK (type IN ('NORMAL', 'SLOWDOWN', 'BLOCKED')),
    message    TEXT,
    watch      BOOLEAN NOT NULL DEFAULT FALSE,
    bytes_in   BIGINT NOT NULL DEFAULT 0,
    bytes_out  BIGINT NOT NULL DEFAULT 0,
    first_seen TIMESTAMPTZ NOT NULL DEFAULT now(),
    last_seen  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- Well-known uuid used by "vpnoverdns.pl -A" (only usable when ANONYMOUS_ENABLED=true).
INSERT INTO users (username, uuid, type) VALUES ('anonymous', 'anonymou', 'ANONYMOUS');
-- Well-known uuid used by "vpnoverdns.pl -i" to reach the web site through the tunnel and fetch a uuid.
INSERT INTO users (username, uuid, type) VALUES ('initialize', 'initiali', 'INITIALIZE');
