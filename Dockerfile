FROM nvidia/cuda:11.7.1-cudnn8-devel-ubuntu22.04

# 環境変数を定義して非対話的インストール
ENV DEBIAN_FRONTEND=noninteractive

# 必要なパッケージのインストール + キャッシュのクリーン
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        python3 python3-pip python3-dev python-is-python3 \
        gconf-service \
        libxext6 libxfixes3 libxi6 libxrandr2 libxrender1 \
        libcairo2 libcups2 libdbus-1-3 libexpat1 libfontconfig1 libgcc1 \
        libgconf-2-4 libgdk-pixbuf2.0-0 libglib2.0-0 libgtk-3-0 libnspr4 \
        libpango-1.0-0 libpangocairo-1.0-0 libstdc++6 libx11-6 libx11-xcb1 \
        libxcb1 libxcomposite1 libxcursor1 libxdamage1 libxss1 libxtst6 \
        libappindicator1 libnss3 libasound2 libatk1.0-0 libc6 \
        ca-certificates fonts-liberation lsb-release xdg-utils \
        libgl1 libglu1-mesa libx11-dev && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# pipパッケージのインストール
RUN pip install --no-cache-dir pybullet numpy
