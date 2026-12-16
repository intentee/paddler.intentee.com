#!/usr/bin/env bash
# Build optional inline previews. Links always open the untouched source asset.
set -euo pipefail
cd "$(dirname "$0")/../resources/media"
mkdir -p responsive

preview() {
  local src="$1" width="$2" out="responsive/${1##*/}"
  out="${out%.*}-$width.${src##*.}"
  if [[ "$out" -nt "$src" && "$out" -nt "$script" ]]; then return; fi
  local encoding=(-c:v libaom-av1 -still-picture 1 -cpu-used 5 -crf 18 -pix_fmt yuv444p)
  if [[ "$src" == *.webp ]]; then
    encoding=(-c:v libwebp -quality 92 -compression_level 6)
  fi
  local tmp="responsive/.${out##*/}"
  ffmpeg -nostdin -loglevel error -y -i "$src" -frames:v 1 -filter_threads 1 \
    -vf "scale=$width:-1:flags=lanczos" -threads 2 "${encoding[@]}" "$tmp"
  if (( $(wc -c < "$tmp") < $(wc -c < "$src") )); then
    mv "$tmp" "$out"
  else
    # Delete only generated previews, including stale variants from prior builds.
    rm -f "$tmp" "$out"
  fi
}

variants() {
  local src="$1" intrinsic width
  intrinsic=$(ffprobe -v error -select_streams v:0 -show_entries stream=width -of default=nw=1:nk=1 "$src")
  # A tiled AVIF can expose tile dimensions as separate streams. Keep its original.
  [[ "$intrinsic" =~ ^[0-9]+$ ]] || return 0
  for width in 480 768 1024 1440 1920; do
    if (( width >= intrinsic )); then break; fi
    preview "$src" "$width"
  done
}

script=../../scripts/prepare-images.sh
export script
export -f preview variants
grep -rhoE 'src="resources/media/[^"]+\.avif"' ../../content |
  sed 's|^src="resources/media/||;s|"$||' | sort -u |
  xargs -P 3 -n 1 bash -eu -c 'variants "$1"' _
variants fosdem/selfie.webp
variants fosdem/pin.webp
preview paddler-watercolor.webp 480
