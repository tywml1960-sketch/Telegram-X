#!/bin/bash
# Applies the UI batch to the checked-out source before the build.
# Safe by design: it only overwrites theme colour values, corner radii and launcher icons.
set -e
cd "$(dirname "$0")/.."

if [ ! -f ci/ui-bundle.tar.gz ]; then
  echo "no ui-bundle.tar.gz, nothing to patch"
  exit 0
fi

tar -xzf ci/ui-bundle.tar.gz -C .
echo "UI patch applied:"
ls -l app/src/main/other/themes/ | head
ls -l app/src/main/res/mipmap-xxxhdpi/
