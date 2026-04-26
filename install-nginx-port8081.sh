# Nginx na portu 8081

sudo dnf install nginx -y
sudo nano /etc/nginx/nginx.conf

# V sekci Server změň:
listen 8081;

# Pak pokracuj
sudo systemctl enable --now nginx

#Pokud defined:
/usr/sbin/semanage port -m -t http_port_t -p tcp 8081
systemctl restart nginx


# Test v prohlížeči
http://172.16.255.254:8081 (Nginx)