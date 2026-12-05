#!/bin/zsh
# Atemoya 보관 모드 상태 확인 (읽기 전용). 아무것도 시작·중지·수정하지 않는다.
set -u
ROOT="/Users/orange/Banana"
cd "$ROOT" || exit 1

echo "host=$(scutil --get ComputerName 2>/dev/null)"
echo "git=$(git status -sb | head -1 | sed 's/^## //') dirty=$(git status --porcelain | wc -l | tr -d ' ')"

running=$(launchctl list | awk '$3 ~ /^(com\.atemoya\.|com\.orange3718\.)/ && $3 != "com.atemoya.remote-access-keepalive" {print $3}' | paste -sd ',' -)
echo "launchagents_unexpected=${running:-none}"

up=""
if [ -x /usr/local/bin/docker ] && /usr/local/bin/docker info >/dev/null 2>&1; then
  up=$(/usr/local/bin/docker ps --format '{{.Names}}' | grep '^atemoya-' | paste -sd ',' -)
  echo "containers_running=${up:-none}"
else
  echo "containers_running=docker-not-running"
fi

ports=$(lsof -iTCP -sTCP:LISTEN -nP 2>/dev/null | awk 'NR>1 && tolower($1) ~ /python|ollama|node/ {print $1":"$9}' | sort -u | paste -sd ',' -)
echo "listening=${ports:-none}"

echo "archived=$(ls -d ~/Library/LaunchAgents/Archived-Legacy-* 2>/dev/null | xargs -n1 basename | paste -sd ',' -)"

if [ -z "${running}" ] && [ -z "${up}" ] && [ -z "${ports}" ]; then
  echo "verdict=ARCHIVED_OK"
else
  echo "verdict=REVIEW"
fi
