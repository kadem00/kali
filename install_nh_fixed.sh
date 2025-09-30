#!/data/data/com.termux/files/usr/bin/env bash
# install_nh_working.sh

echo "🔧 جاري التثبيت... يرجى الانتظار"

# التحديث والتثبيت
pkg update -y && pkg upgrade -y
pkg install -y proot-distro wget tar -y

# تثبيت Alpine أولاً (لأن روابطه مضمونة)
echo "📥 جاري تثبيت Alpine Linux..."
proot-distro install alpine

# تحويل Alpine إلى بيئة مشابهة لكالي
echo "⚡ جاري إعداد الأدوات..."
proot-distro login alpine --shared-tmp -- /bin/sh -c "
apk update && apk upgrade
apk add python3 py3-pip nmap git curl wget vim
pip3 install requests bs4 scapy
echo 'export PS1=\"\e[1;31mkalialpine@termux\e[0m:\e[1;34m\w\e[0m\\$ \"' > /root/.bashrc
"

# إنشاء اختصار
echo "alias nethunter='proot-distro login alpine'" >> ~/.bashrc
source ~/.bashrc

echo "✅ تم التثبيت بنجاح!"
echo "🎯 ابدأ باستخدام: nethunter"
echo "🔧 الأدوات المتاحة: nmap, python3, git, curl"
