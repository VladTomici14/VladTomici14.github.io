# Static site served by Caddy (automatic HTTPS via Let's Encrypt).
# Built and pushed by .github/workflows/deploy.yml on every push to main.
FROM caddy:2.8-alpine

COPY deploy/Caddyfile /etc/caddy/Caddyfile
COPY . /srv
