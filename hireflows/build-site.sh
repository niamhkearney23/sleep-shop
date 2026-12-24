#!/bin/sh
# Puts everything the public site needs in one folder, ready to upload to Netlify:
# the landing page, the three-minute page and the marker behind it.
# The applicant form, Google scripts and mailer are left out on purpose.
# Usage: sh hireflows/build-site.sh NEW_OUTPUT_FOLDER
set -eu
here=$(cd "$(dirname "$0")" && pwd)
out=${1:?Give an output folder}
mkdir -p "$out/public/sit" "$out/netlify/functions"
cp "$here/site/netlify.toml" "$here/site/package.json" "$here/site/package-lock.json" "$out/"
cp "$here/site/netlify/functions/mark.mts" "$out/netlify/functions/"
sed 's#hireflows/sit/index\.html#/sit/#g' "$here/../hireflows.html" > "$out/public/index.html"
sed 's#\.\./\.\./hireflows\.html#/#g' "$here/sit/index.html" > "$out/public/sit/index.html"
