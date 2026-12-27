#!/bin/sh
set -eu
APP_HOME=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
if command -v gradle >/dev/null 2>&1; then
  exec gradle -p "$APP_HOME" "$@"
fi
VERSION=8.12
CACHE_DIR="${GRADLE_USER_HOME:-$HOME/.gradle}/wrapper/dists/remote-laptop-gradle-$VERSION"
GRADLE_BIN="$CACHE_DIR/gradle-$VERSION/bin/gradle"
if [ ! -x "$GRADLE_BIN" ]; then
  mkdir -p "$CACHE_DIR"
  ARCHIVE="$CACHE_DIR/gradle-$VERSION-bin.zip"
  echo "Downloading Gradle $VERSION..."
  if command -v curl >/dev/null 2>&1; then
    curl -fL "https://services.gradle.org/distributions/gradle-$VERSION-bin.zip" -o "$ARCHIVE"
  elif command -v wget >/dev/null 2>&1; then
    wget -O "$ARCHIVE" "https://services.gradle.org/distributions/gradle-$VERSION-bin.zip"
  else
    echo "Install Gradle $VERSION or curl/wget to bootstrap the build." >&2
    exit 1
  fi
  unzip -q -o "$ARCHIVE" -d "$CACHE_DIR"
  rm -f "$ARCHIVE"
fi
exec "$GRADLE_BIN" -p "$APP_HOME" "$@"
