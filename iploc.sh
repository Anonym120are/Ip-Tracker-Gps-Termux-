
#!/bin/bash
# IP to Location Tool für Termux

green='\033[92m'
red='\033[91m'
cyan='\033[96m'
reset='\033[0m'
clear
echo -e "\e[1;32m  ___ ____       \e[0m"
echo -e "\e[1;32m |_ _|  _ \    \e[0m"
echo -e "\e[1;32m  | || |_) | \e[0m"
echo -e "\e[1;32m  | ||  __/   \e[0m"
echo -e "\e[1;32m |___|_|          \e[0m"
echo ""
echo -e "\e[1;33m IP GPS\e[0m"
echo -e "\e[1;33m >>> IP TRACKER v1.0 - Made by : Fake_Nikeboy <<<\e[0m"
echo ""

read -p "IP : " ip adress

if [ -z "$ip" ]; then
  data=$(curl -s https://ipinfo.io/json)
else
  data=$(curl -s https://ipinfo.io/$ip/json)
fi

# Check ob jq da ist
if ! command -v jq &> /dev/null; then
  echo -e "${red}[+] Installiere jq...${reset}"
  pkg install jq -y > /dev/null
fi

if echo "$data" | grep -q "bogon\|Wrong ip"; then
  echo -e "${red}[-] ip not found !${reset}"
  exit 1
fi

echo "$data" | jq -r '"IP: \(.ip)\ncity: \(.city)\nRegion: \(.region)\nCountry: \(.country)\nLocation: \(.loc)\nProvider: \(.org)\nTimezone: \(.timezone)"'

loc=$(echo "$data" | jq -r .loc)
if [ "$loc" != "null" ] && [ -n "$loc" ]; then
  echo -e "\n${green}[+] Excact Location:${reset}"
  echo "https://www.google.com/maps?q=$loc"
fi
echo "Made by : Fake_Nikeboy"
