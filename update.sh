#!/bin/sh
set -e

curl --fail -o apps/xdcget-lock.json https://apps.testrun.org/xdcget-lock.json
NUM_URLS=$(grep --count '"url":' apps/xdcget-lock.json)
git add apps/xdcget-lock.json
sed --in-place --regexp-extended 's/(^\s*"url": "https:\/\/github.com\/.*?\/releases\/)download\/.+?\/(.*.xdc",$)/\1latest\/download\/\2/' apps/xdcget-lock.json
sed --in-place --regexp-extended 's/(^\s*"url": "https:\/\/codeberg.org\/.*?\/releases\/download\/).+?\/(.*.xdc",$)/\1latest\/\2/' apps/xdcget-lock.json
NUM_CHANGED_LINES=$(git diff | grep --count '^+    "url":')
if [ "$NUM_URLS" != "$NUM_CHANGED_LINES" ]; then
    echo "Error: changed not all URLs, or changed more than just URLs"
    exit 1
fi
