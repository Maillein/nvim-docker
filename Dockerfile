FROM ubuntu:24.04

# 環境変数の定義（インストールの途中で止まらないようにする）
ENV DEBIAN_FRONTEND=noninteractive

# 1. パッケージの一括インストールとクリーンアップ
# PPAを追加した後にまとめてapt installし、最後にキャッシュを消してイメージを軽量化します
RUN apt-get update && apt-get install -y software-properties-common && \
    add-apt-repository -y ppa:longsleep/golang-backports && \
    apt-get update && apt-get install -y \
    curl git ripgrep tar unzip vim wget build-essential \
    golang-go php-xml php-cli php-mbstring fd-find libunibilium-dev \
    openjdk-21-jdk python3 python3-venv \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# 2. Node.js のインストール（PPA経由で最初からモダンなLTSを導入）
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs && \
    npm install -g tree-sitter-cli && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# 3. Neovimのインストール（/usr/local へスマートに一発展開）
RUN wget https://github.com/neovim/neovim/releases/download/v0.12.0/nvim-linux-x86_64.tar.gz && \
    tar -C /usr/local --strip-components=1 -xzf nvim-linux-x86_64.tar.gz && \
    rm nvim-linux-x86_64.tar.gz

# Rust ツールチェーン (rustup, rustc, cargo) のインストール
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
# コンテナ内で cargo や rustc コマンドを使えるように PATH を通す
ENV PATH="/root/.cargo/bin:${PATH}"

# 設定ファイルのコピー（ホスト側が空の時のためのバックアップ用）
COPY /config /root/.config/

WORKDIR /usr/projects

# パーミッション設定
RUN chmod -R 777 /root

ENTRYPOINT ["nvim"]
