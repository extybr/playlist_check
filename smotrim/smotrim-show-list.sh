#!/bin/bash
# $> ./smotrim-show-list.sh
# smotrim.ru

# Год
year=2026
# Название плейлиста (полный путь)
playlist='show.m3u'
# Количество ссылок в плейлисте
count=5
# Качество видеопотока
auto='.episode.title,.streams.m3u8'
medium='.episode.airDate,.directLinks.video.[2].link'
# Исходный код html-страницы
html=$(curl -s 'https://smotrim.ru/show')
# Название шоу
brand=$(echo "$html" | grep -oP 'class="card-brand__title">\K[^<]+' | head -1)
# id-шоу
id_brand=$(echo "$html" | grep -oP '<a href="/brand/\K[^"]+' | head -1)
# Список id-видео
idsvideo=($(curl -s "https://smotrim.ru/brand/$id_brand/year-$year" | grep -oP 'href="/video/\K[^"]+' | head -$(( $count * 2 )) | uniq))

# Получение названия и ссылки на каждое видео в цикле
for i in "${idsvideo[@]}"; do
  # Название и ссылка на видео
  curl -s "https://player-api.smotrim.ru/api/v1/video/$i" | jq -r ".data | \"#EXTINF:-1,\" + $medium" | sed "s/#EXTINF:-1,/#EXTINF:-1,($brand) /g" >> "$playlist"
done

echo -e "\n\e[35m$brand\e[0m"
