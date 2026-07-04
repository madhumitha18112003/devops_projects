#!/bin/bash

echo "creating user"

USERNAME = "developer"

if id "$USERNAME" >/dev/null 2>&1
then 
   echo "user already exists"
else
   adduser --disabled-password --gecos "" "$USERNAME"
   usermod -aG sudo "$USERNAME"
   echo "User created"
fi
