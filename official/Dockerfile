
FROM ghcr.io/anomalyco/opencode:2.5.1

ARG UID=1000
ARG GID=1000

USER root

# 開発に必要なパッケージ
# 開発に必要なパッケージ
RUN apk add --no-cache \
    sudo \
    shadow \
    git \
    git-lfs \
    bash \
    curl \
    wget \
    ca-certificates \
    build-base \
    pkgconf \
    python3 \
    python3-dev \
    py3-pip \
    py3-virtualenv \
    linux-headers \
    unzip \
    zip \
    less \
    nano

# opencode ユーザー作成
RUN groupadd --gid ${GID} opencode \
    && useradd --uid ${UID} \
       --gid ${GID} \
       --create-home \
       --shell /bin/bash \
       opencode

# sudo をパスワードなしで実行可能にする
RUN echo "opencode ALL=(ALL) NOPASSWD:ALL" \
    > /etc/sudoers.d/opencode \
    && chmod 0440 /etc/sudoers.d/opencode

# OpenCode の設定・データ保存先
RUN mkdir -p \
    /workspace \
    /home/opencode/.config/opencode \
    /home/opencode/.local/share/opencode \
    && chown -R opencode:opencode \
       /workspace \
       /home/opencode

ENV HOME=/home/opencode

WORKDIR /workspace

USER opencode
