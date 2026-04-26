# Apache na portu 8080

sudo dnf install httpd -y
sudo nano /etc/httpd/conf/httpd.conf

# V souboru najdi řádek Listen 80 a změň na:
Listen 8080

sudo systemctl enable --now httpd

# Test v prohlížeči
http://172.16.255.254:8080 (Apache)