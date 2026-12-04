#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")"
node -e "const major=Number(process.versions.node.split('.')[0]); if(major<22){console.error('Node.js 22 or newer is required.');process.exit(1)}"
if [ ! -f .env ]; then
  cp .env.example .env
  echo "Created .env. Run: npm run setup -- \"a-strong-unique-password-of-14-or-more-characters\" and place the generated values into .env."
  exit 1
fi
exec npm start
