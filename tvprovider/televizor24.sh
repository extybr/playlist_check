#!/bin/bash
# $> ./televizor24.sh
# televizor24.tv

# https://streaming.skynetconnect.co.za/live/211.m3u8  # ZA2
# https://streaming.thestream.cyou/live/618.m3u8  # T3
# https://streaming.skyconnecting.top/live/29.m3u8  # M4
# дополнительные ссылки:
# https://streaming.televizor-24-tochka.ru/live/38.m3u8
# https://streaming.televizor24.cc/live/38.m3u8

# html-код страницы
html=$(curl -s 'https://televizor24.tv/tv/')
# названия каналов и id каналов
paste -d'\n' \
  <(echo "$html" | grep -oP 'menu2\.addItem\("\K[^"]+' | sed 's/^/#EXTINF:+1,/') \
  <(echo "$html" | grep -oP 'data-bg="{stream_domain}/live_preview/\K[^\.]+' | sed 's|^|https://streaming.thestream.cyou/live/|; s|$|.m3u8|') \
>> televizor24.m3u
