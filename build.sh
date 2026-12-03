#!/bin/sh
# Builds persistent-agent-kit.zip: the kit people download. Top folder inside: agent-basics/
set -e
cd "$(dirname "$0")"
rm -rf dist && mkdir -p dist/stage/agent-basics
for f in AGENTS.md CLAUDE.md MEMORY.md README.md SETUP-PROMPT.md SOUL.md USER.md LICENSE memory skills; do cp -R "$f" dist/stage/agent-basics/; done
rm -f persistent-agent-kit.zip
(cd dist/stage && zip -qrX ../../persistent-agent-kit.zip agent-basics -x '*.DS_Store')
rm -rf dist
unzip -l persistent-agent-kit.zip | tail -1
