#!/bin/bash

# Renk Kodları 
KIRMIZI='\033[0;31m'
YESIL='\033[0;32m'
SARI='\033[1;33m'
MAVI='\033[0;34m'
RENKSIZ='\033[0m'

# KONTROL BOT 
echo -e "${MAVI}=======================================${RENKSIZ}"
echo -e "${SARI}   ORHAN  SİSTEM KONTROL BOTU   ${RENKSIZ}"
echo -e "${MAVI}=======================================${RENKSIZ}"

# 1. Tarih ve Saat
echo -e "\n${YESIL}[+] Tarih ve Saat:${RENKSIZ}"
date

# 2. Uptime (Ne kadar süredir açık?)
echo -e "\n${YESIL}[+] Çalışma Süresi:${RENKSIZ}"
uptime -p

# 3. Disk Durumu
echo -e "\n${YESIL}[+] Disk Doluluk Oranı:${RENKSIZ}"
df -h | grep '^/dev/'

# 4. RAM Kullanımı
echo -e "\n${YESIL}[+] RAM Kullanımı (MB):${RENKSIZ}"
free -m

# 5. Bağlantı Kontrolü 
echo -e "\n${YESIL}[+] İnternet Bağlantısı Test Ediliyor...${RENKSIZ}"
ping -c 3 google.com > /dev/null 2>&1

# IF - ELSE BLOĞU
if [ $? -eq 0 ]; then
    echo -e "${YESIL}   -> Bağlantı BAŞARILI! İnternet var.${RENKSIZ}"
else
    echo -e "${KIRMIZI}   -> Bağlantı YOK! Kabloyu kontrol et.${RENKSIZ}"
fi

# 6. Güncelleme Menüsü
echo -e "\n${MAVI}=======================================${RENKSIZ}"
read -p "Sistemi güncellemek ister misin? (e/h): " cevap

if [[ "$cevap" == "e" || "$cevap" == "E" ]]; then
    echo -e "\n${SARI}[!] Güncelleme başlatılıyor...${RENKSIZ}"
    sudo apt update && sudo apt upgrade -y
    echo -e "${YESIL}[OK] Güncelleme bitti!${RENKSIZ}"
else
    echo -e "${KIRMIZI}[X] İşlem iptal edildi.${RENKSIZ}"
fi

echo -e "\n${MAVI}Güle güle...${RENKSIZ}"
