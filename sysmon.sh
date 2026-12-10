#!/bin/bash

GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

while true; do
    clear
    echo -e "${CYAN}=========================================${NC}"
    echo -e "${YELLOW}    PRO SYSTEM & PROCESS CONTROLLER      ${NC}"
    echo -e "${CYAN}=========================================${NC}"
    echo "1) စက်အခြေအနေ (RAM & Storage) စစ်ဆေးရန်"
    echo "2) လက်ရှိ Run နေသည့် Process များကြည့်ရန်"
    echo "3) Process တစ်ခုကို ရပ်တန့်ရန် (Kill PID)"
    echo "4) ထွက်ရန် (Exit)"
    echo -e "${CYAN}=========================================${NC}"
    read -p "နံပါတ် ရွေးချယ်ပါ [1-4]: " choice

    case $choice in
        1)
            echo -e "\n${GREEN}[+] Uptime:${NC} $(uptime -p)"
            echo -e "${GREEN}[+] RAM:${NC}"
            free -h | awk 'NR==1 || NR==2 {print $1, $2, $3, $4}'
            echo -e "${GREEN}[+] Storage (/data):${NC}"
            df -h /data | awk 'NR==1 || NR==2 {print $2, $3, $4, $5}'
            read -p $'\nဆက်လုပ်ရန် Enter ခေါက်ပါ...'
            ;;
        2)
            echo -e "\n${GREEN}[+] Active Processes:${NC}"
            ps -o pid,comm,%mem,%cpu
            read -p $'\nဆက်လုပ်ရန် Enter ခေါက်ပါ...'
            ;;
        3)
            echo ""
            ps -o pid,comm
            read -p $'\nရပ်တန့်လိုသည့် PID နံပါတ် ရိုက်ထည့်ပါ: ' pid
            if kill -9 "$pid" 2>/dev/null; then
                echo -e "${GREEN}PID $pid ကို အောင်မြင်စွာ ရပ်တန့်ပြီးပါပြီ!${NC}"
            else
                echo -e "${RED}မှားယွင်းနေပါသည် (PID မရှိပါ သို့မဟုတ် ခွင့်ပြုချက်မရှိပါ)${NC}"
            fi
            read -p $'\nဆက်လုပ်ရန် Enter ခေါက်ပါ...'
            ;;
        4)
            echo -e "${YELLOW}Tool မှ ထွက်ခွာပါပြီ။ ကောင်းသောနေ့ဖြစ်ပါစေ!${NC}"
            exit 0
            ;;
        *)
            echo -e "${RED}မှားယွင်းနေပါသည်! 1 မှ 4 အတွင်းသာ ရွေးပါ။${NC}"
            sleep 1
            ;;
    esac
done
