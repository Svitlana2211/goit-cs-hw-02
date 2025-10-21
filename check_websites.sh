#!/bin/bash

websites=(
    "https://google.com"
    "https://facebook.com"
    "https://twitter.com"
    "https://nema-sayta.com"
)

log_file="website_status_$(date +%Y-%m-%d_%H-%M-%S).log"
> "$log_file"

for site in "${websites[@]}"
do
    http_status=$(curl -o /dev/null -s -w "%{http_code}" -L "$site")

    if [ "$http_status" -eq 200 ]; then
        result="[$site] is UP"
    else
        result="[$site] is DOWN"
    fi

    echo "$(date '+%Y-%m-%d %H:%M:%S') - $result" >> "$log_file"
done

echo "Результати перевірки збережено у файл: $log_file"
