sudo dnf install samba -y
sudo mkdir -p /mnt/share/SHARE
sudo chmod 777 /mnt/share/SHARE

# Nastaveni prav 
chown -R user:user /mnt/share
chmod 755 /mnt
chmod 755 /mnt/share
chmod 770 /mnt/share/SHARE

# Pokud komunikace neprochází nejprve zkusit vypnout selinux (0 - vypnout, 1 - zapnout)
setenforce 0 

# Konfigurace Samba v /etc/samba/smb.conf
sudo nano /etc/samba/smb.conf

#Na konec souboru přidat
[SHARE]
   path = /mnt/share/SHARE
   browseable = yes
   writable = yes
   valid users = user
   create mask = 0660
   directory mask = 0770

# Vytvoreni Samba hesla a spusteni
sudo smbpasswd -a user
sudo systemctl enable --now smb

# Ve Windows otevrit pruzkumnik a zadat
\\172.16.255.254\SHARE

# Pokud se otevre, zadam samba uzivatelske jmeno a heslo. Pokud ne, zkontroluji ve Windows v Sit jestli je povoleno Sdileni souboru a tiskaren