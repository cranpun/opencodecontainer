
FROM ubuntu:26.04

ARG UID=1000
ARG GID=1000

ENV DEBIAN_FRONTEND=noninteractive
ENV HOME=/home/opencode
ENV PATH="/home/opencode/.opencode/bin:/home/opencode/.local/bin:${PATH}"

# 基本ツールのインストール
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        git \
        bash \
        less \
        vim \
        jq \
        tzdata \
        sudo \
    && rm -rf /var/lib/apt/lists/*

# ホストのUID/GIDに合わせてユーザーを作成
RUN groupadd --gid ${GID} opencode && \
    useradd \
        --uid ${UID} \
        --gid ${GID} \
        --create-home \
        --shell /bin/bash \
        opencode

# 必要なときだけsudoで管理者権限を利用
RUN echo 'opencode ALL=(ALL) NOPASSWD: ALL' \
    > /etc/sudoers.d/opencode && \
    chmod 0440 /etc/sudoers.d/opencode

## OpenCode用ディレクトリの作成と権限設定
#USER root

RUN mkdir -p \
    /home/opencode/.config/opencode \
    /home/opencode/.local/share/opencode \
    && chown -R opencode:opencode /home/opencode

COPY ./bin/ /usr/local/bin/
RUN chmod +x /usr/local/bin/*

# OpenCodeのインストール
USER opencode

RUN curl -fsSL https://opencode.ai/v2/install | bash

WORKDIR /workspace

CMD ["/bin/bash"]
