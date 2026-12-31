#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p debs
dpkg-scanpackages debs /dev/null > Packages.new
mv Packages.new Packages
gzip -nc Packages > Packages.gz
bzip2 -c Packages > Packages.bz2
cat > Release <<'END'
Origin: Morgan's Repo
Label: Morgan's Repo
Suite: stable
Codename: ios6
Architectures: iphoneos-arm
Components: main
Description: Morgan's iOS 6 packages
END
for alg in MD5Sum SHA256; do
 echo "$alg:"
 for f in Packages Packages.gz Packages.bz2; do
   if [ "$alg" = MD5Sum ]; then cmd=md5sum; else cmd=sha256sum; fi
   echo " $($cmd "$f" | cut -d' ' -f1) $(wc -c < "$f") $f"
 done
done >> Release
