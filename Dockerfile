# ============================================
# Multiport Vite Demo 扩展镜像
# 基于 Code Interpreter 镜像进行扩展
# ============================================

# 基于 Code Interpreter v0.8.38 镜像
FROM serverless-registry.cn-hangzhou.cr.aliyuncs.com/functionai/sandbox-code-interpreter:v0.9.29

LABEL layer="multiport-vite-extension"
LABEL description="Vesa test dockerfile"
LABEL maintainer="Vesa"

USER root

# 安装 ossutil（阿里云 OSS 命令行工具）
# 参考：https://help.aliyun.com/zh/oss/developer-reference/install-ossutil
RUN apt-get update && apt-get install -y --no-install-recommends unzip curl \
    && curl -sL https://gosspublic.alicdn.com/ossutil/install.sh | bash \
    && rm -rf /var/lib/apt/lists/*

# 安装 esa-cli
RUN npm install -g esa-cli@latest --registry https://registry.npmjs.org/
