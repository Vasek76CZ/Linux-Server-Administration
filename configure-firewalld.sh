#!/bin/bash

sudo systemctl enable --now firewalld

# Povolení potřebných služeb a portů:
sudo firewall-cmd --permanent --add-service=ssh
sudo firewall-cmd --permanent --add-port=8080/tcp
sudo firewall-cmd --permanent --add-port=8081/tcp
sudo firewall-cmd --permanent --add-service=samba
sudo firewall-cmd --permanent --add-service=cockpit
sudo firewall-cmd --permanent --add-port=5900/tcp
sudo firewall-cmd --reload

# Kontrola
sudo firewall-cmd --list-all