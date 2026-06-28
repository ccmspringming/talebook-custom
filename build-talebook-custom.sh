#!/bin/bash
# ============================================================
# TaleBook 定制版构建脚本（含 GitHub 自动备份）
# 用法: ./build-talebook-custom.sh [TAG]
# 默认 TAG=v26.05.19
# ============================================================
set -e
TAG="${1:-v26.05.19}"
DIR="/mnt/user/appdata/talebook-custom"
GIT_SSH="ssh -i $DIR/github_deploy_key -o StrictHostKeyChecking=no"

echo "=== 拉取 TaleBook $TAG 源码 ==="
rm -rf "$DIR/talebook-src"
git clone --depth=1 --branch="$TAG" https://github.com/talebook/talebook.git "$DIR/talebook-src"

echo "=== 应用定制补丁 ==="
cd "$DIR/talebook-src"
git apply "$DIR/talebook-legado.patch"

echo "=== 构建镜像 ==="
docker build --build-arg BUILD_COUNTRY=CN -t talebook-custom:legado .

echo "=== 打标签替换 ==="
docker tag talebook-custom:legado talebook/talebook:latest

echo "=== 同步补丁到 GitHub ==="
cd "$DIR/github-repo"
git pull origin main 2>/dev/null || true
cp "$DIR/talebook-legado.patch" ./
cp "$DIR/build-talebook-custom.sh" ./
chmod +x build-talebook-custom.sh
git add .
if ! git diff --cached --quiet; then
    git commit -m "更新至 $TAG"
    export GIT_SSH_COMMAND="$GIT_SSH"
    git push origin main
    echo "✅ 已同步到 GitHub"
else
    echo "⏭️ 无变更，跳过推送"
fi

echo ""
echo "=== 完成 ==="
echo "在 Unraid Docker 页面重新部署 talebook 容器即可生效"
