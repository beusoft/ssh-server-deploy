FROM ubuntu:20.04

# 设置非交互式安装（避免 tzdata 等提示）
ENV DEBIAN_FRONTEND=noninteractive

# 更新包列表并安装所需软件包，安装后清理缓存
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        bash \
        openssh-client \
        sshpass && \
    rm -rf /var/lib/apt/lists/*

COPY entrypoint.sh /
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
