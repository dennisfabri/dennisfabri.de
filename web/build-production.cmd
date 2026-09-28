@echo off
rem Jekyll runs in Docker via jekyll.cmd, no local Ruby needed.
call jekyll.cmd clean
call jekyll.cmd clean -d ../build/www
SET JEKYLL_ENV=production
call jekyll.cmd build -d ../build/www  --config _config.yml,_config_production.yml

SET JEKYLL_ENV=
call jekyll.cmd clean

copy ..\build\www\assets\favicons\favicon.ico ..\build\www\favicon.ico