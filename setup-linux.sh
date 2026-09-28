#!/bin/sh

# Clone jekyll-external-links plugin if not present
if [ ! -d "web/_plugins/jekyll-external-links" ]; then
    cd web/_plugins
    git clone https://github.com/riboseinc/jekyll-external-links.git
    cd ../..
fi

# Jekyll runs in Docker (see web/jekyll.sh), so no local Ruby is needed
cd web
npm install
cd ..
docker pull ruby:4.0

# Install npm dependencies for the score calculator
cd punkterechner
npm install
cd ..

sudo npm install -g minify
sudo npm install -g typescript
