ARG IMAGE_VARIANT

FROM ghcr.io/bare-devcontainer/pnpm:12-trixie@sha256:a9228f748b9742e35b692a5b57e62c69d38fb9c27c8b2b84565ce1a4f51df6e1

ENV PNPM_HOME="/home/dev/.local/share/pnpm"
ENV PATH="${PNPM_HOME}/bin:${PATH}"

RUN pnpm runtime set node lts -g && node --version