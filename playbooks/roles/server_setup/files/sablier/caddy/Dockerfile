ARG CADDY_VERSION=2.11.9
ARG SABLIER_PLUGIN_VERSION=v1.0.2
ARG CADDY_WAF_PLUGIN_VERSION=0.4.19
FROM caddy:${CADDY_VERSION}-builder AS builder

RUN GOFLAGS="-tags=with_ui" \
    xcaddy build \
    --with github.com/sablierapp/sablier/plugins/caddy@${SABLIER_PLUGIN_VERSION} \
    --with github.com/fabriziosalmi/caddy-waf@${CADDY_WAF_PLUGIN_VERSION}

FROM caddy:${CADDY_VERSION}

COPY --from=builder /usr/bin/caddy /usr/bin/caddy