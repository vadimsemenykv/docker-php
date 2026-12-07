#!/bin/bash
#
# Rebuild and push images, keeping history.
#
#   ./build-and-push.sh            rebuild supported versions (SUPPORTED below)
#   ./build-and-push.sh 8.4 8.3    rebuild only the given versions
#   ./build-and-push.sh --snapshot only snapshot current tags, build nothing
#
# Every image gets two tags:
#   X.Y           floating, always the newest build
#   X.Y-YYYYMMDD  immutable, never overwritten
#
# Before anything is overwritten, the current X.Y image is copied (registry-side,
# no rebuild) to X.Y-<date it was pushed>, so older builds stay pullable.
# Each rebuild is appended to CHANGELOG.md.

set -eo pipefail

REPO="vadymsemeniuk/docker-php"
DATE="$(date +%Y%m%d)"
ALL=(7.1 7.2 7.3 7.4 8.0 8.1 8.2 8.3 8.4 8.5)
SUPPORTED=(8.2 8.3 8.4 8.5)   # versions still receiving PHP security fixes
LATEST="8.5"
CHANGE="${CHANGE:-rebuild (fresh base image + apt packages)}"   # CHANGELOG text, override via env

cd "$(dirname "$0")"

platforms_for() {
  case "$1" in
    # Buster/Bullseye bases: QEMU segfaults on libc-bin when emulating arm64
    7.*|8.0|8.1) echo "linux/amd64" ;;
    *)           echo "linux/amd64,linux/arm64" ;;
  esac
}

hub_tag_date() { # prints YYYYMMDD of last push, or nothing if the tag doesn't exist
  curl -fs "https://hub.docker.com/v2/repositories/$REPO/tags/$1" 2>/dev/null \
    | python3 -c 'import sys,json; print(json.load(sys.stdin)["last_updated"][:10].replace("-",""))' 2>/dev/null || true
}

snapshot() { # copy current X.Y to X.Y-<push date> if that dated tag doesn't exist yet
  local v=$1 pushed
  pushed=$(hub_tag_date "$v")
  [ -z "$pushed" ] && return 0
  if [ -n "$(hub_tag_date "$v-$pushed")" ]; then
    echo "snapshot $v-$pushed already exists"
    return 0
  fi
  echo "snapshot $v -> $v-$pushed"
  docker buildx imagetools create -t "$REPO:$v-$pushed" "$REPO:$v"
}

build() {
  local v=$1 file="DockerFile-${1//./}" platforms stamp="$DATE" n=1
  platforms=$(platforms_for "$v")
  # second build on the same day gets X.Y-YYYYMMDD.2, .3, ... so nothing is overwritten
  while [ -n "$(hub_tag_date "$v-$stamp")" ]; do n=$((n + 1)); stamp="$DATE.$n"; done
  local tags=(-t "$REPO:$v" -t "$REPO:$v-$stamp")
  [ "$v" = "$LATEST" ] && tags+=(-t "$REPO:latest")

  echo "=== build $v ($platforms) ==="
  docker buildx build \
    --pull --no-cache \
    --platform "$platforms" \
    --label "org.opencontainers.image.created=$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
    -f "$file" \
    "${tags[@]}" \
    --push \
    .

  local digest
  digest=$(docker buildx imagetools inspect "$REPO:$v-$stamp" --format '{{json .Manifest.Digest}}' | tr -d '"')
  echo "| $(date +%Y-%m-%d) | \`$v\` | \`$v-$stamp\` | $CHANGE | ${platforms//linux\//} | \`${digest:0:19}\` |" >> CHANGELOG.md
}

docker buildx create --name multiarch --use 2>/dev/null || docker buildx use multiarch
docker buildx inspect --bootstrap >/dev/null

# Keep history of everything currently published, before touching any tag.
for v in "${ALL[@]}"; do snapshot "$v"; done

[ "$1" = "--snapshot" ] && exit 0

if [ $# -gt 0 ]; then VERSIONS=("$@"); else VERSIONS=("${SUPPORTED[@]}"); fi
for v in "${VERSIONS[@]}"; do build "$v"; done

echo "Done: ${VERSIONS[*]} rebuilt. See CHANGELOG.md"
