#!/usr/bin/env bash

workspace="$(pwd)"
# Clone the detector tool to a temporary directory.
tmp_detector_dir="$(mktemp -d)"
git clone https://github.com/gensecaihq/Shai-Hulud-2.0-Detector.git "${tmp_detector_dir}"
cd "${tmp_detector_dir}" || exit

# Run the detector tool.
INPUT_SCAN_NODE_MODULES=true node dist/index.js \
  --fail-on-critical=true \
  --working-directory="${workspace}" \
  --output-format sarif

