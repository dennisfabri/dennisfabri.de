#!/bin/sh
# Runs Jekyll inside the official Ruby Docker image, so Ruby does not need to be
# installed on this machine. Gems are cached in vendor/docker-gems/<image>.
# Override the image with RUBY_IMAGE, e.g. RUBY_IMAGE=ruby:4.0 ./jekyll.sh build
#
# Usage (from anywhere):
#   ./jekyll.sh build --config _config.yml,_config_production.yml
#   ./jekyll.sh serve --config _config.yml,_config_development.yml

set -e

RUBY_IMAGE="${RUBY_IMAGE:-ruby:4.0}"
# One gem cache per image, since native gems differ between Ruby versions.
GEM_DIR="vendor/docker-gems/$(echo "$RUBY_IMAGE" | tr ':/' '--')"

WEB_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(dirname "$WEB_DIR")"

TTY=""
[ -t 0 ] && [ -t 1 ] && TTY="-it"

PORTS=""
EXTRA=""
if [ "$1" = "serve" ]; then
    PORTS="-p 4000:4000 -p 35729:35729"
    EXTRA="--host 0.0.0.0"
fi

# With rootless Docker, root in the container already is the host user.
# With classic Docker, run as the host user so generated files are not owned by root.
USER_OPT=""
if ! docker info -f '{{.SecurityOptions}}' 2>/dev/null | grep -q rootless; then
    USER_OPT="--user $(id -u):$(id -g)"
fi

mkdir -p "$WEB_DIR/$GEM_DIR"

# The whole repository is mounted because the build writes to ../build/www.
exec docker run --rm $TTY $PORTS $USER_OPT \
    -e HOME=/tmp \
    -e GEM_HOME="/site/web/$GEM_DIR" \
    -e BUNDLE_APP_CONFIG=/tmp/.bundle \
    -e GIT_CONFIG_COUNT=1 -e GIT_CONFIG_KEY_0=safe.directory -e GIT_CONFIG_VALUE_0='*' \
    -e JEKYLL_ENV \
    -v "$ROOT_DIR":/site \
    -w /site/web \
    "$RUBY_IMAGE" \
    sh -c 'export PATH="$GEM_HOME/bin:$PATH"; bundle check >/dev/null 2>&1 || bundle install; exec bundle exec jekyll "$@"' jekyll "$@" $EXTRA
