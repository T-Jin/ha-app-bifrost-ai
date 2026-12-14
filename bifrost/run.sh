#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

# /config is this app's config folder (mapped via `app_config` in config.yaml).
APP_DIR=/config
mkdir -p "${APP_DIR}/logs"

LOG_LEVEL="$(bashio::config 'log_level')"
LOG_STYLE="$(bashio::config 'log_style')"

if bashio::config.has_value 'setup_token'; then
    BIFROST_SETUP_TOKEN="$(bashio::config 'setup_token')"
    export BIFROST_SETUP_TOKEN
fi

bashio::log.info "Starting Bifrost (app dir: ${APP_DIR})"

exec /usr/bin/bifrost \
    -app-dir "${APP_DIR}" \
    -host 0.0.0.0 \
    -port 8080 \
    -log-level "${LOG_LEVEL}" \
    -log-style "${LOG_STYLE}"
