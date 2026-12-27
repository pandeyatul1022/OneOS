n=0
for f in /usr/share/wallpapers/Next/contents/images*/*; do
  [ -e "$f" ] && ln -sfn /usr/share/wallpapers/oneos.png "$f" && n=$((n+1))
done
i=0
for f in $(find /usr/share/icons -name 'start-here-kde*.svg'); do
  cp /usr/local/share/oneos/ring.svg "$f" && i=$((i+1))
done
echo "OneOS look: wallpapers=$n icons=$i"
