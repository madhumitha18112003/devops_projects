#!/bin/bash

echo "Enabling ssh"

apt install openssh-server -y
systemctl enable ssh
systemctl start ssh
systemctl status ssh --no-pager
