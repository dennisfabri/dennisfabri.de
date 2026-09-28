@echo off
rem Jekyll runs in Docker (see web\jekyll.cmd), so only Docker Desktop is needed besides Node.
cd web
call npm install
cd ..
docker pull ruby:3.3

npm install -g minify
npm install -g typescript