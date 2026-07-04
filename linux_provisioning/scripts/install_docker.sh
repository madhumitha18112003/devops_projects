#!/bin/bash

echo "Installing docker"

apt install docker.io -y
systemctl enable docker
systemctl start docker
docker --version
