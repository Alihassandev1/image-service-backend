#!/bin/sh
set -e

# Build DATABASE_URL from the pieces ECS gives us, unless it is already set.
if [ -z "$DATABASE_URL" ]; then
  : "${DB_HOST:?DB_HOST is required}"
  : "${DB_NAME:?DB_NAME is required}"
  : "${DB_USERNAME:?DB_USERNAME is required}"
  : "${DB_PASSWORD:?DB_PASSWORD is required}"

  DB_USER_ENC=$(node -e 'process.stdout.write(encodeURIComponent(process.env.DB_USERNAME))')
  DB_PASS_ENC=$(node -e 'process.stdout.write(encodeURIComponent(process.env.DB_PASSWORD))')

  export DATABASE_URL="postgresql://${DB_USER_ENC}:${DB_PASS_ENC}@${DB_HOST}:${DB_PORT:-5432}/${DB_NAME}?schema=public&sslmode=${DB_SSLMODE:-require}"
fi

npx prisma migrate deploy
exec node dist/main.js
