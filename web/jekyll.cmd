@echo off
rem Runs Jekyll inside the official Ruby Docker image, so Ruby does not need to be
rem installed on this machine. Gems are cached in vendor\docker-gems\<image>.
rem Usage: jekyll.cmd build --config _config.yml,_config_production.yml
setlocal
set WEB_DIR=%~dp0
set ROOT_DIR=%WEB_DIR%..
set PORTS=
set EXTRA=
if "%1"=="serve" (
    set PORTS=-p 4000:4000 -p 35729:35729
    set EXTRA=--host 0.0.0.0
)
docker run --rm -it %PORTS% -e HOME=/tmp -e GEM_HOME=/site/web/vendor/docker-gems/ruby-4.0 -e BUNDLE_APP_CONFIG=/tmp/.bundle -e GIT_CONFIG_COUNT=1 -e GIT_CONFIG_KEY_0=safe.directory -e GIT_CONFIG_VALUE_0=* -e JEKYLL_ENV -v "%ROOT_DIR%":/site -w /site/web ruby:4.0 sh -c "export PATH=\"$GEM_HOME/bin:$PATH\"; bundle check >/dev/null 2>&1 || bundle install; exec bundle exec jekyll \"$@\"" jekyll %* %EXTRA%
