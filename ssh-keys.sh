# SSH – přihlášení klíčem
# Na Windows 11 – vygeneruj klíč
# Otevři PowerShell a spusť:

ssh-keygen
# Potvrď výchozí cestu, heslo můžeš nechat prázdné.


# Zkopíruj klíč na server
ssh-copy-id user@172.16.255.254

#Tip: Pokud ssh-copy-id na Windows nefunguje, použij: type $env:USERPROFILE\.ssh\id_ed25519.pub | ssh user@172.16.255.254 "mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys"

# Ověření přihlášení
# Přihlášení heslem zůstává aktivní – SSH klíč slouží pouze jako pohodlný doplněk pro důvěryhodný stroj (Windows 11). Ostatní uživatelé se stále musí přihlásit heslem nebo mít správný klíč.
# Ověř konfiguraci SSH na serveru:
sudo nano /etc/ssh/sshd_config

# Zkontroluj, že následující hodnoty jsou nastaveny (výchozí stav):
PasswordAuthentication yes
PubkeyAuthentication yes

# Pokud jsi něco změnil, restartuj službu:
sudo systemctl restart sshd


# Test z Windows:
ssh user@172.16.255.254

#Z důvěryhodného stroje (s klíčem) proběhne přihlášení bez hesla. Z jiného stroje bude vyžadováno heslo.