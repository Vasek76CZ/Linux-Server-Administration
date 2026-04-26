# Síťová konfigurace – statická IP
#Po prvním přihlášení zjisti aktuální nastavení:
ip a

#Nastav statickou IP na poslední použitelnou adresu v subnetu (fedora):
nmcli connection show 
nmcli con modify "hodnota ze sloupce NAME" ipv4.addresses 172.16.255.254/16
nmcli con modify "hodnota ze sloupce NAME" ipv4.gateway 172.16.0.2
nmcli con modify "hodnota ze sloupce NAME" ipv4.dns 8.8.8.8
nmcli con modify "hodnota ze sloupce NAME" ipv4.method manual
nmcli con up "hodnota ze sloupce NAME"

# Ověření:
ip a
ping 172.16.0.2
ping 8.8.8.8 