#!/bin/bash
LOGFILE="logs/install.log"
echo "========================" | tee -a "$LOGFILE"
echo "Provisioning started $(date)" | tee -a "$LOGFILE"
echo "========================" | tee -a "$LOGFILE"

if ["$EUID" -ne 0 ]
then
   echo "please run as sudo"
   exit
fi

chmod +x scripts/*.sh

bash scripts/install_git.sh
bash scripts/update_system.sh
bash scripts/install_python.sh
bash scripts/install_docker.sh
bash scripts/create_user.sh
bash scripts/setup_ssh.sh

echo " "
echo "Provision completed successfully"
echo " "
