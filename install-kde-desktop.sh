#!/bin/bash

sudo dnf group install "kde-desktop" 
sudo dnf install sddm
sudo systemctl set-default graphical.target
sudo systemctl enable sddm
sudo reboot