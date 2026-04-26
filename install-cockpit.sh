#!/bin/bash

# Kontrola, zdali je Cockpit nainstalovaný. V server distribuci většinou je.
# sudo dnf list installed cockpit 

sudo dnf install cockpit -y
sudo systemctl enable --now cockpit

# Web management je na adrese:
# https://172.16.255.254:9090
