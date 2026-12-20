# Node.js 26 LTS from the official image (also Debian 13)
FROM node:26-trixie-slim AS node

# Debian 13 (trixie)
FROM mcr.microsoft.com/devcontainers/base:trixie

COPY --from=node /usr/local/bin/node /usr/local/bin/node
COPY --from=node /usr/local/lib/node_modules/npm /usr/local/lib/node_modules/npm
RUN ln -s ../lib/node_modules/npm/bin/npm-cli.js /usr/local/bin/npm \
  && ln -s ../lib/node_modules/npm/bin/npx-cli.js /usr/local/bin/npx

# Tool versions, tested by the image build before it is published.
# aasvg stays at 0.4.3: later releases add an SVG <style> element that
# xml2rfc rejects (https://github.com/cabo/kramdown-rfc/wiki/SVG).
ARG KRAMDOWN_RFC_VERSION=1.7.43
ARG XML2RFC_VERSION=3.35.0
ARG IDDIFF_VERSION=0.5.1
ARG IDNITS_VERSION=3.4.0
ARG AASVG_VERSION=0.4.3

RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
  && apt-get -y install --no-install-recommends make ruby curl python-is-python3 python3-pip \
  && apt-get autoremove -y && apt-get clean -y && rm -rf /var/lib/apt/lists/* \
  && gem install kramdown-rfc -v ${KRAMDOWN_RFC_VERSION} \
  && npm install -g aasvg@${AASVG_VERSION} @ietf-tools/idnits@${IDNITS_VERSION} \
  && python -m pip install --break-system-packages \
       xml2rfc==${XML2RFC_VERSION} iddiff==${IDDIFF_VERSION}
