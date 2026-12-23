#!/bin/sh
# Puts the public pages (landing page and three-minute page) in one folder, ready to host.
# The applicant form, scripts and mailer are left out on purpose.
# Usage: sh hireflows/build-site.sh OUTPUT_FOLDER
set -eu
here=$(cd "$(dirname "$0")" && pwd)
out=${1:?Give an output folder}
mkdir -p "$out/sit"
sed 's#hireflows/sit/index\.html#/sit/#g' "$here/../hireflows.html" > "$out/index.html"
sed 's#\.\./\.\./hireflows\.html#/#g' "$here/sit/index.html" > "$out/sit/index.html"
