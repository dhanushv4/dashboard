#!/bin/bash

TARGET="/usr/share/nginx/html/index.html"
SRC_DIR="/usr/share/nginx/html"

PAGES=("index1.html" "index2.html" "index3.html")

INTERVAL=1

while true
do
    for page in "${PAGES[@]}"
    do
        ln -sf "$SRC_DIR/$page" "$TARGET"
        sleep $INTERVAL
    done
done