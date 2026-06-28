#!/bin/bash
# ============================================================
# TaleBook 定制版构建脚本
# 用法: ./build-talebook-custom.sh [TAG]
# 默认 TAG=v26.05.19
# ============================================================
set -e
TAG="${1:-v26.05.19}"
DIR="/mnt/user/appdata/talebook-custom"

echo "=== 拉取 TaleBook $TAG 源码 ==="
rm -rf "$DIR/talebook-src"
git clone --depth=1 --branch="$TAG" https://github.com/talebook/talebook.git "$DIR/talebook-src"

echo "=== 应用定制补丁 ==="
cd "$DIR/talebook-src"
git apply "$DIR/talebook-legado.patch"

echo "=== 构建镜像 ==="
docker build --build-arg BUILD_COUNTRY=CN -t talebook-custom:legado .

echo "=== 打标签替换现有镜像 ==="
docker tag talebook-custom:legado talebook/talebook:latest

echo ""
echo "=== 完成 ==="
echo "在 Unraid Docker 页面重新部署 talebook 容器即可生效"
echo ""
echo "如需将更新同步到 GitHub:"
echo "  cd /tmp && git clone git@github.com:ccmspringming/talebook-custom.git"
echo "  cp $DIR/talebook-legado.patch ./"
echo "  git add . && git commit -m \"更新至 $TAG\" && git push"
