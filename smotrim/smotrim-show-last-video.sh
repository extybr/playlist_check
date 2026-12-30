#!/bin/bash
# $> ./smotrim-show-last-video.sh
# smotrim.ru

# Год
year=2026
# Название плейлиста (полный путь)
playlist='last-video-show.m3u'
# Качество видеопотока
auto='.episode.title,.streams.m3u8'
medium='.episode.airDate,.directLinks.video.[2].link'  # video=480p
# id-шоу
brands=($(curl -s 'https://smotrim.ru/show' | grep -oP '<a href="/brand/\K[^"]+' | head -2))
# Получение названия и ссылки на каждое видео в цикле для каждого id-шоу
for brand in "${brands[@]}"; do
  # id последнего видео
  idvideo=$(curl -s "https://smotrim.ru/brand/$brand/year-$year" | grep -oP 'href="/video/\K[^"]+' | head -1)
  # Название и ссылка на видео
  curl -s "https://player-api.smotrim.ru/api/v1/video/$idvideo" | jq -r ".data | \"#EXTINF:-1,\" + $auto" >> "$playlist"
  # curl -s "https://player-api.smotrim.ru/api/v1/video/$idvideo" | jq -r ".data | \"#EXTINF:-1,\" + $medium" >> "$playlist"
done

cat "$playlist"
