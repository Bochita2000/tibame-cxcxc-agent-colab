#!/bin/bash
# EC2 User Data（Amazon Linux 2023）：第一次開機時安裝 Docker 並執行專題網站。
# 組長的 Docker Hub 帳號。這裡不要放密碼或 token。
DOCKERHUB_USER="dennis89106"

set -euxo pipefail

dnf install -y docker
systemctl enable --now docker

# 容器裡的 nginx 聽 8080，對外開 80
docker run -d --name agent-collab-site --restart unless-stopped \
  -p 80:8080 "${DOCKERHUB_USER}/agent-collab-site:latest"
