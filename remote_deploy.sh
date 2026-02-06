#!/bin/bash
set -e
REGISTRY="ccr.ccs.tencentyun.com/stock_fetch/lucky-draw"
TAG=$(date +"%Y%m%d_%H%M%S")
echo "🚀 远程构建中..."
docker build -t ${REGISTRY}:${TAG} .
docker tag ${REGISTRY}:${TAG} ${REGISTRY}:latest
echo "📤 推送镜像中..."
docker push ${REGISTRY}:${TAG}
docker push ${REGISTRY}:latest
echo "✅ 构建并推送完成: ${REGISTRY}:${TAG}"
