# Static site served by Caddy over plain HTTP; HTTPS is handled by the shared nginx proxy.
# Built and pushed by .github/workflows/deploy.yml on every push to main.
FROM caddy:2.8-alpine

COPY deploy/Caddyfile /etc/caddy/Caddyfile
COPY . /srv
# deploy/Caddyfile is in the build context only for the line above; don't serve it
RUN rm -rf /srv/deploy
