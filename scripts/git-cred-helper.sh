#!/bin/sh
# Git credential helper. Reads TOKEN from the project .env file directly.
# The token never appears in argv, command lines, or terminal output.
# Git invokes this as: git-cred-helper.sh <op>  with query on stdin.
op="$1"
[ "$op" = "get" ] || exit 0

query=$(cat)
case "$query" in
  *host=github.com*) : ;;
  *) exit 0 ;;
esac

env_file="/home/z/my-project/luraph-deob/.env"
[ -f "$env_file" ] || exit 0
token=$(sed -n 's/^TOKEN=//p' "$env_file" | head -n 1)
[ -n "$token" ] || exit 0

printf 'protocol=https\nhost=github.com\nusername=x-access-token\npassword=%s\n' "$token"
