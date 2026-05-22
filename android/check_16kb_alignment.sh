#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ANDROID_DIR="$ROOT_DIR/android"
LOCAL_PROPERTIES="$ANDROID_DIR/local.properties"
APP_GRADLE="$ANDROID_DIR/app/build.gradle"
MERGED_LIB_DIR="$ROOT_DIR/build/app/intermediates/merged_native_libs/release/mergeReleaseNativeLibs/out/lib"

if [[ ! -f "$LOCAL_PROPERTIES" ]]; then
  echo "Missing $LOCAL_PROPERTIES"
  exit 1
fi

if [[ ! -f "$APP_GRADLE" ]]; then
  echo "Missing $APP_GRADLE"
  exit 1
fi

SDK_DIR="$(grep '^sdk.dir=' "$LOCAL_PROPERTIES" | head -n1 | cut -d'=' -f2-)"
NDK_VERSION="$(grep 'ndkVersion' "$APP_GRADLE" | head -n1 | sed -E 's/.*"([^"]+)".*/\1/')"

if [[ -z "${SDK_DIR:-}" || -z "${NDK_VERSION:-}" ]]; then
  echo "Unable to resolve sdk.dir or ndkVersion."
  exit 1
fi

READ_ELF="$SDK_DIR/ndk/$NDK_VERSION/toolchains/llvm/prebuilt/darwin-x86_64/bin/llvm-readelf"
if [[ ! -x "$READ_ELF" ]]; then
  echo "llvm-readelf not found at: $READ_ELF"
  exit 1
fi

if [[ ! -d "$MERGED_LIB_DIR" ]]; then
  echo "Native libs not found. Build a release bundle first:"
  echo "  flutter build appbundle --release"
  exit 1
fi

echo "Checking ELF LOAD alignment for 16KB page-size compatibility..."
echo "Using NDK: $NDK_VERSION"
echo

FAIL=0
while IFS= read -r so; do
  min_hex="$("$READ_ELF" -l "$so" | perl -ne 'if(/ LOAD .* (0x[0-9A-Fa-f]+)\s*$/){$v=hex($1);$m=(!defined($m)||$v<$m)?$v:$m} END{if(defined $m){printf "0x%x",$m}else{print "0x0"}}')"
  min_dec=$((min_hex))
  result="OK"
  if [[ "$min_dec" -lt 16384 ]]; then
    result="FAIL"
    FAIL=1
  fi
  printf "%s | min_LOAD_align=%s | %s\n" "$so" "$min_hex" "$result"
done < <(find "$MERGED_LIB_DIR" -type f -name "*.so" | sort)

echo
if [[ "$FAIL" -eq 1 ]]; then
  echo "FAILED: One or more .so files have LOAD alignment smaller than 16KB."
  exit 2
fi

echo "PASSED: All release native libs are aligned for 16KB pages."
