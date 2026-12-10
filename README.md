# Pro System & Process Controller (`sysmon`)

Termux အသုံးပြုသူများအတွက် ဖုန်း၏ RAM၊ Storage နှင့် Run နေသော Process များကို အလွယ်တကူ စစ်ဆေးထိန်းချုပ်နိုင်မည့် Bash Tool ဖြစ်ပါသည်။

## ပါဝင်သော လုပ်ဆောင်ချက်များ
- စက်ဖွင့်ထားသည့် ကြာချိန် (Uptime) စစ်ဆေးခြင်း
- RAM နှင့် Storage အသုံးပြုမှု ကြည့်ရှုခြင်း
- လက်ရှိ Run နေသည့် Process များနှင့် PID စစ်ဆေးခြင်း
- ဟန်းနေသော Process များကို PID ဖြင့် ရပ်တန့်ခြင်း

## ထည့်သွင်းအသုံးပြုနည်း (Installation)

```bash
git clone https://github.com့်Username/sysmon-tool.git
cd sysmon-tool
chmod +x sysmon.sh
cp sysmon.sh \$PREFIX/bin/sysmon
```

## စတင်အသုံးပြုရန်
Termux ၏ မည်သည့်နေရာမှမဆို အောက်ပါ Command ကို ရိုက်ထည့်ပါ-
```bash
sysmon
```
