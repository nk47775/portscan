#!/bin/bash
C="\e[36m"; G="\e[32m"; N="\e[0m"
clear
echo -e "${C}=== 🚀 सुपर फ़ास्ट पोर्ट स्कैनर ===${N}"
read -p "टारगेट (IP/URL): " host
read -p "शुरुआती पोर्ट: " start
read -p "अंतिम पोर्ट: " end

echo "स्कैनिंग जारी है... ⏳"

scan_port() {
  (timeout 0.5 bash -c "echo >/dev/tcp/$host/$1") 2>/dev/null && echo -e "पोर्ट $1: ${G}खुला है ✅${N}"
}

for ((port=start; port<=end; port++)); do
  scan_port $port &
  # टर्मिनल क्रैश न हो, इसलिए एक बार में 50 प्रोसेस चलाएं
  if (( port % 50 == 0 )); then wait; fi
done
wait
echo -e "${C}स्कैन पूरा हुआ! 🎉${N}"
