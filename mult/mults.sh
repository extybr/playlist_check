#!/bin/bash
# $> ./mults.sh
# Отечественная и зарубежная мультипликация
# Ресурс: https://mults.info

mult() {
  local page=$1 pref=""
  (( page > 1 )) && pref="p=${page}&"
  curl -sf "https://mults.info/mults/?${pref}wp=1&by=100" \
    | sed -nE "s|.*<a href='(/mults/[^']+)' class='thumbnail' title='([^']+)'.*|#EXTINF:-1,\2\nhttps://mults.info\1|p"
}

last_page=$(curl -sf "https://mults.info/mults/?wp=1&by=100" \
            | grep -oP "/mults/\?p=\K\d+(?=&wp)" | sort -n | tail -1)

for ((i=1; i<=last_page; i++)); do
  mapfile -t items < <(mult "$i")
  ((${#items[@]})) || break
  printf '%s\n' "${items[@]}" >> mults.info.m3u
  sleep 1
done

