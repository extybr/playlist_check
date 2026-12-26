#!/bin/bash
# tvprovider arpinet.am

for ch in {1..500}; do
  if [[ $(curl -s --location http://timeshift.arpinet.am:80/$ch/index.m3u8 | head -1) == '#EXTM3U' ]]; then
    echo -e "добавлен адрес \e[35mhttp://timeshift.arpinet.am:80/$ch/index.m3u8\e[0m"
    echo http://timeshift.arpinet.am:80/$ch/index.m3u8 >> arpinet.m3u
  fi
  sleep 0.5
done

