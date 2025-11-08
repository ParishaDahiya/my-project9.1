#!/bin/sh
# entrypoint.sh
set -e

TEMPLATE="/usr/share/nginx/html/env-config.template.js"
OUT="/usr/share/nginx/html/env-config.js"

if [ -f "$TEMPLATE" ]; then
  echo "Generating env-config.js from template..."
  cp $TEMPLATE $OUT
  sed -i "s|__API_URL__|${API_URL:-http://localhost:8080}|g" $OUT
  sed -i "s|__OTHER_VAR__|${OTHER_VAR:-default}|g" $OUT
fi

exec "$@"
