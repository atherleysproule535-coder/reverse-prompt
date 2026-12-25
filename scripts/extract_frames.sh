#!/usr/bin/env bash
# extract_frames.sh - probe a video and extract evenly spaced frames for prompt reverse-engineering
# Usage: extract_frames.sh <video> [frame_count] [output_dir]
set -euo pipefail

VIDEO="${1:?Usage: extract_frames.sh <video> [frame_count] [output_dir]}"
COUNT="${2:-8}"
OUTDIR="${3:-$(mktemp -d /tmp/reverse-prompt-frames.XXXXXX)}"

command -v ffprobe >/dev/null || { echo "ffprobe not found; install ffmpeg first" >&2; exit 1; }
command -v ffmpeg  >/dev/null || { echo "ffmpeg not found; install ffmpeg first" >&2; exit 1; }
[ -f "$VIDEO" ] || { echo "Video not found: $VIDEO" >&2; exit 1; }

mkdir -p "$OUTDIR"

echo "== Video info =="
ffprobe -v error -select_streams v:0 \
  -show_entries stream=width,height,r_frame_rate,codec_name \
  -show_entries format=duration \
  -of default=noprint_wrappers=1 "$VIDEO"

DURATION=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$VIDEO")
echo "duration_seconds=$DURATION"
echo "output_dir=$OUTDIR"
echo "== Frames =="

# Extract COUNT frames evenly across the duration (skip exact first/last instant)
for i in $(seq 1 "$COUNT"); do
  TS=$(awk -v d="$DURATION" -v i="$i" -v n="$COUNT" 'BEGIN{printf "%.3f", d*i/(n+1)}')
  OUT="$OUTDIR/frame_$(printf '%02d' "$i")_${TS}s.png"
  ffmpeg -v error -ss "$TS" -i "$VIDEO" -frames:v 1 -y "$OUT"
  echo "$OUT"
done
