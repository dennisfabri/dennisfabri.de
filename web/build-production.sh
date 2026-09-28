#!/bin/sh
# Jekyll runs in Docker via jekyll.sh, no local Ruby needed.
set -e
cd "$(dirname "$0")"

./jekyll.sh clean
./jekyll.sh clean -d ../build/www
JEKYLL_ENV=production ./jekyll.sh build -d ../build/www --config _config.yml,_config_production.yml
./jekyll.sh clean

cp ../build/www/assets/favicons/favicon.ico ../build/www/favicon.ico
