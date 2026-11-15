#!/usr/bin/env bash
set -euo pipefail

repository_root="$(cd "$(dirname "$0")/../.." && pwd)"
artifacts="$(mktemp -d)"
trap 'rm -rf "$artifacts"' EXIT

"${SWIFTC:-swiftc}" \
  "$repository_root/trackasia_gl/ios/trackasia_gl/Sources/trackasia_gl/NavigationInstructionFormatter.swift" \
  "$repository_root/test/native_navigation_formatter/main.swift" \
  -o "$artifacts/swift-formatter-test"
"$artifacts/swift-formatter-test"

"${KOTLINC:-kotlinc}" \
  "$repository_root/trackasia_gl/android/src/main/java/com/trackasia/trackasiagl/NavigationInstructionFormatter.kt" \
  "$repository_root/test/native_navigation_formatter/FormatterTest.kt" \
  -include-runtime -d "$artifacts/kotlin-formatter-test.jar"
"${JAVA:-java}" -jar "$artifacts/kotlin-formatter-test.jar"
