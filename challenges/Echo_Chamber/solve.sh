#!/usr/bin/env bash
set -euo pipefail

# Each request/reply pair repeats one image byte. Stream the export to avoid a large intermediate file.
tshark -r echo_chamber.pcap -T json |
    jq --stream -r 'select(length == 2 and .[0][-1] == "data.data") | .[1][:2]' |
    awk 'NR % 2 == 0' |
    xxd -r -p > file.png

tesseract -l eng file.png stdout | grep flag
