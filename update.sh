#!/bin/sh
# Download the newest version of the data.
set -e
cd "$(dirname "$0")/data"
for f in csv json; do
  curl -fsS "https://thecitingcompany.com/data/files/startup-funding.$f" -o "startup-funding.$f.new"
  mv "startup-funding.$f.new" "startup-funding.$f"
done
