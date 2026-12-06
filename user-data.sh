#!/bin/bash
set -euo pipefail
dnf update -y
dnf install docker -y
dnf install git -y
systemctl start docker
systemctl enable docker
usermod -aG docker ec2-user

compose_download=$(mktemp)
trap 'rm -f -- "$compose_download"' EXIT
curl -fsSL https://github.com/docker/compose/releases/download/v5.0.1/docker-compose-linux-x86_64 -o "$compose_download"
printf '%s  %s\n' cdc1df64412ed009312afbc044b3625144d06c07736e2f7a77fb0460531b9327 "$compose_download" | sha256sum --check --status
install -m 0755 "$compose_download" /usr/local/bin/docker-compose
rm -f "$compose_download"
trap - EXIT

cd /home/ec2-user/
git clone https://github.com/${user-data-git-user-name}/bookstore-api-app.git
cd bookstore-api-app
docker build -t bookstore:latest .
if [ -r /etc/bookstore.env ]; then
  docker-compose --env-file /etc/bookstore.env up -d
else
  echo "Image ready. Configure /etc/bookstore.env before starting Compose."
fi