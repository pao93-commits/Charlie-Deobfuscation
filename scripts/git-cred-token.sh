#!/bin/sh
# Git credential helper for github.com.
# Reads TOKEN from the environment (preferred); falls back to the LAST TOKEN=
# line of /home/z/my-project/luraph-deob/.env. Never echoes or logs the token.
host=
while IFS= read -r line; do
  case "$line" in
    host=*) host=${line#host=} ;;
  esac
done
[ "$host" = "github.com" ] || exit 0
T=${TOKEN:-}
if [ -z "$T" ] && [ -r /home/z/my-project/luraph-deob/.env ]; then
  T=$(sed -n 's/^TOKEN=//p' /home/z/my-project/luraph-deob/.env | tail -n 1)
fi
[ -n "$T" ] || exit 0
printf 'protocol=https\nhost=github.com\nusername=x-access-token\npassword=%s\n' "$T"
