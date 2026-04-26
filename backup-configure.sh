# Vytvoreni skriptu
sudo mkdir /backup
sudo nano /usr/local/bin/backup.sh

#Obsah skriptu:

#!/bin/bash
DATE=$(date +%F)
tar -czf /backup/backup_$DATE.tar.gz /mnt/share/SHARE

# Nastavení práv:
sudo chmod +x /usr/local/bin/backup.sh

# Test
sudo /usr/local/bin/backup.sh
ls -l /backup/

# Automaticke spousteni (cron)
sudo crontab -e

# Pak pridat radek (zaloha kazdy den ve 2:00):
0 2 * * * /usr/local/bin/backup.sh


#Vysvetleni cronu:

* * * * * prikaz
│ │ │ │ │
│ │ │ │ └─ den v tydnu (0–7, kde 0 i 7 = neděle)
│ │ │ └── měsíc (1–12)
│ │ └──── den v mesici (1–31)
│ └────── hodina (0–23)
└──────── minuta (0–59)

# Dalsi priklady
0 * * * * → kazdou hodinu v 0. minute
0 0 * * * → kazdy den o pulnoci
0 0 * * 0 → kazdou nedeli o pulnoci
*/5 * * * * → kazdych 5 minut (hvězdička / krok)