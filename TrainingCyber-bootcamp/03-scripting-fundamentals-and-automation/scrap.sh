#!/usr/bin/env bash

URL="https://webscraper.io/test-sites/e-commerce/allinone/computers/laptops"

paste \
  <(curl -s "$URL" | grep -oP 'title="[^"]+"' | sed 's/^title="//; s/"$//') \
  <(curl -s "$URL" | grep -oP '(?<=itemprop="description">).*?(?=</p>)' | sed 's/&quot;/"/g') \
  <(curl -s "$URL" | grep -oP '(?<=<h4 class="pull-right price">)\$[^<]+') \
| sed 's/\t/ | /g'
