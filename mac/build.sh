#!/bin/sh
# Compila l'eseguibile universale (Apple Silicon + Intel)
set -e
cd "$(dirname "$0")"
swiftc -O -target arm64-apple-macos11 resta-verde.swift -o /tmp/rv-arm64
swiftc -O -target x86_64-apple-macos11 resta-verde.swift -o /tmp/rv-x86_64
lipo -create /tmp/rv-arm64 /tmp/rv-x86_64 -output resta-verde
codesign -s - -f resta-verde
rm -f /tmp/rv-arm64 /tmp/rv-x86_64
echo "Fatto: mac/resta-verde"
