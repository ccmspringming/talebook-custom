#!/bin/bash
# ============================================================
# TaleBook 定制版构建脚本（可维护方案）
# 用法: ./build-talebook-custom.sh [TAG]
# 默认 TAG=v26.05.19，改成对应版本号即可跟随上游更新
# ============================================================
set -e

TAG=${1:-v26.05.19}
BUILD_DIR="/mnt/user/appdata/talebook-custom"

echo "=== 拉取 TaleBook $TAG 源码 ==="
rm -rf "$BUILD_DIR/talebook-src"
git clone --depth=1 --branch="$TAG" https://github.com/talebook/talebook.git "$BUILD_DIR/talebook-src" 2>&1

echo "=== 应用 Legado 补丁 ==="
cd "$BUILD_DIR/talebook-src"
git apply "$BUILD_DIR/talebook-legado.patch"

echo "=== 构建定制镜像 talebook-custom:legado ==="
docker build --no-cache -t talebook-custom:legado . 2>&1

echo "=== 构建完成 ==="
echo "镜像: talebook-custom:legado"
echo "如需替换现有 talebook，执行:"
echo "  docker tag talebook-custom:legado talebook/talebook:latest"
echo "  docker stop talebook"
echo "  docker rm talebook"
echo "  然后在 Unraid Docker 页面重新部署"
