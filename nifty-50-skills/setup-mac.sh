#!/bin/bash
# Run this inside the tool's folder, the one with its README and the bharat- folders.
set -e
mkdir -p .claude/skills old-day/results
for s in scanner entry exit budget risk analyst timemachine; do cp -R "bharat-$s" .claude/skills/; done
cp tests/fixtures/bharat-scanner/wall5m-2026-10-19.json.gz old-day/wall.json.gz
cp tests/fixtures/bharat-entry/RELIANCE-2026-10-19-5m.json old-day/chart.json
cp tests/fixtures/bharat-timemachine/RELIANCE-60d5m.json.gz old-day/history.json.gz
cp -R tests/fixtures/bharat-analyst/RELIANCE old-day/results/
