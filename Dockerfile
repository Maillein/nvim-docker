FROM ubuntu:24.04

# 環境変数の定義
ENV DEBIAN_FRONTEND=noninteractive

# ロケール設定用変数を追加
ENV LANG=ja_JP.UTF-8
ENV LC_ALL=ja_JP.UTF-8

# 1. パッケージの一括インストールとクリーンアップ
RUN apt-get update && apt-get install -y software-properties-common && \
    add-apt-repository -y ppa:longsleep/golang-backports && \
    apt-get update && apt-get install -y \
    curl git ripgrep tar unzip vim wget build-essential \
    golang-go php-xml php-cli php-mbstring fd-find libunibilium-dev \
    openjdk-21-jdk python3 python3-venv python3-pip locales zsh \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# 2. ロケールの生成 (UTF-8エラーの解消)
RUN locale-gen ja_JP.UTF-8

# 3. Node.js のインストールと neovim npm パッケージの追加
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs && \
    npm install -g tree-sitter-cli neovim && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# 4. Python provider の追加
# Ubuntu 24.04のPEP668に対応するため --break-system-packages を付与
RUN pip3 install --break-system-packages pynvim

# 5. Neovimのインストール
RUN wget https://github.com/neovim/neovim/releases/download/v0.12.2/nvim-linux-x86_64.tar.gz && \
    tar -C /usr/local --strip-components=1 -xzf nvim-linux-x86_64.tar.gz && \
    rm nvim-linux-x86_64.tar.gz

# 6. Rust ツールチェーンのインストール
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --default-toolchain stable --component rust-analyzer
ENV PATH="/root/.cargo/bin:${PATH}"

# コンテナのデフォルトシェルをzshに変更
RUN chsh -s /bin/zsh root

COPY /config /root/.config/

WORKDIR /usr/projects

RUN chmod -R 777 /root

ENTRYPOINT ["nvim"]
