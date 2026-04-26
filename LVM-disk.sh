# Disky – LVM
# 4.1 Zjisti názvy datových disků
lsblk

# Měly by se zobrazit jako /dev/sdb a /dev/sdc.
# Vytvoření LVM
pvcreate /dev/sdb /dev/sdc
vgcreate vg_data /dev/sdb /dev/sdc
lvcreate -l 100%FREE -n lv_share vg_data
mkfs.ext4 /dev/vg_data/lv_share

# Připojení (mount)
mkdir /mnt/share
echo "/dev/vg_data/lv_share /mnt/share ext4 defaults 0 0" >> /etc/fstab
mount -a

# Ověření:
df -h /mnt/share