ARG NODE_IMAGE=node:lts-alpine

FROM ${NODE_IMAGE}

ENV pnpm_config_registry="https://registry.npmmirror.com"

# RUN sed -i 's/dl-cdn.alpinelinux.org/mirrors.ustc.edu.cn/g' /etc/apk/repositories
RUN apk update && apk upgrade \
    && apk add --update --no-cache \
        make \
        g++ \
        jpeg-dev \
        cairo-dev \
        giflib-dev \
        pango-dev \
        libtool \
        autoconf \
        automake \
    && rm -rf /var/cache/apk/*

# Copy standalone pnpm 12 (musl build for Alpine, includes node-gyp)
COPY --from=ghcr.io/pnpm/pnpm:12-alpine /opt/pnpm /opt/pnpm
RUN for bin in pnpm pn pnpx pnx; do ln -s "/opt/pnpm/$bin" "/usr/local/bin/$bin"; done \
    && pnpm config set --location=global registry "https://registry.npmmirror.com"

CMD ["pnpm"]