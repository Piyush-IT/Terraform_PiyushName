#!/usr/bin/env bash
# Builds both images and pushes them to ECR. Usage: ./scripts/build_and_push.sh [tag] [region]
set -euo pipefail
TAG="${1:-v1}"
REGION="${2:-ap-south-1}"
PROJECT="tf-part3"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ACCOUNT="$(aws sts get-caller-identity --query Account --output text)"
REGISTRY="$ACCOUNT.dkr.ecr.$REGION.amazonaws.com"

aws ecr get-login-password --region "$REGION" | docker login --username AWS --password-stdin "$REGISTRY"

for app in backend frontend; do
  image="$REGISTRY/$PROJECT-$app:$TAG"
  docker build --platform linux/amd64 -t "$image" "$ROOT/app/$app"
  docker push "$image"
done
