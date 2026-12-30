#!/usr/bin/env bash
set -euo pipefail

# Generate the standard Android host project if this repository does not contain one.
# org + project name intentionally produce applicationId: com.dmor.control
if [[ ! -f android/gradlew || ! -f android/app/src/main/AndroidManifest.xml ]]; then
  flutter create --platforms=android --org com.dmor --project-name dmor_control --android-language kotlin --no-pub .
fi

python3 tool/brand_android.py
