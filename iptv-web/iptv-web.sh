#!/bin/bash
# $> ./iptv-web.sh DE

if [ "$#" -ne 1 ]; then
  echo -e "Должен быть 1 параметр страны\nПример:\n ./iptv-web.sh DE" && exit 0
fi

country="$1"
playlist="playlist_${country}.m3u"
user_agent='User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:162.0) Gecko/20100101 Firefox/162.0'

urls=($(curl -s "https://iptv-web.app/$country/" \
        -H "$user_agent" | grep -oP "href=\"/$country[^\"]+" \
        | sort -u | sed "s/href=\"\/$country/https:\/\/iptv-web.app\/$country/g"))

echo '#EXTM3U' > "$playlist"

for url in "${urls[@]}"; do
  echo "$url" | sed 's/^.\{24\}//g ; s/.$//g'
  links=($(curl -s "$url" -H "$user_agent" \
           | grep -oP 'props="\K[^"]+' | grep -oP 'http[^;]+m3u8'))
  for i in "${links[@]}"; do
    if [[ $(curl -s "$i" --max-time 5 -H "$user_agent" | head -1) = '#EXTM3U' ]]; then
      echo "$url" | sed 's/^.\{24\}/#EXTINF:-1,/g ; s/.$//g' >> "$playlist"
      echo "$i" >> "$playlist"
      # break  # до первой активной ссылки
    fi
  done
done
