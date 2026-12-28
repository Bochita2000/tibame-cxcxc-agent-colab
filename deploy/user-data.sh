#!/bin/bash
# EC2 User Data（Amazon Linux 2023）：第一次開機時安裝 Docker 並執行專題網站。
# 使用前把下一行換成組長的 Docker Hub 帳號。這裡不要放密碼或 token。
DOCKERHUB_USER="請填組長的DockerHub帳號"

set -euxo pipefail

dnf install -y docker
systemctl enable --now docker

# 容器裡的 nginx 聽 8080，對外開 80
docker run -d --name agent-collab-site --restart unless-stopped \
  -p 80:8080 "${DOCKERHUB_USER}/agent-collab-site:latest"
