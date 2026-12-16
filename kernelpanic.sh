#!/bin/bash
set_bg_blue=$(tput setab 4 2>/dev/null || true)
printf "$set_bg_blue"
clear
art=$(cat << 'EOF'
    .--.      _
   |o_o |    | |         
   |:_/ |    | |         
  //   \ \   |_|         
 (|     | )   _          
/'\_   _/`\  (_)         
\___)=(___/              
EOF
)

printf '%s\n' "$art"

cols=$(tput cols)
bold=$(tput bold)
reset=$(tput sgr0)

qr=$(curl -s -G --data-urlencode "Thanks for using that funny bash-script" "https://qrenco.de")
first_line=$(printf '%s\n' "$qr" | head -n 1 | sed 's/\x1b\[[0-9;]*[a-zA-Z]//g')
pad=$(( (cols - ${#first_line}) / 2 ))
(( pad < 0 )) && pad=0
spaces=$(printf "%*s" "$pad" "")
while IFS= read -r line; do
printf "%s%s%s\n" "$spaces" "$line" "$set_bg_blue"
done <<< "$qr"

text=$'KERNEL PANIC!\n\nPlease reboot your computer.\n\nVFS: Enabled KernelPanic.sh'

while IFS= read -r line; do
printf "%s%*s%s%s\n" "$bold" $(( (${#line} + cols) / 2 )) "$line" "$reset" "$set_bg_blue"
done <<< "$text"

read -n 1 -s -r
printf '%s' "$reset"
