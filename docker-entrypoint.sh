#!/bin/sh
set -e

rm -f tmp/pids/server.pid

# Prepare the database (create + migrate, idempotent)
bundle exec rails db:prepare

exec "$@"
