#!/bin/bash
# $> ./fashiontv.sh
# https://www.fashiontv.com / lite version

html=$(curl -s 'https://www.fashiontv.com' \
       -H 'User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:162.0) Gecko/20100101 Firefox/162.0')
echo $html | grep -oP '"(title|streamURL)":"\K[^"]+'
