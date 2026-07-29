#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
lib_dir="${STS2_LIB:-$repo_dir/lib}"

required_dlls=(
  sts2.dll
  SmartFormat.dll
  SmartFormat.ZString.dll
  Sentry.dll
  Steamworks.NET.dll
  MonoMod.Backports.dll
  MonoMod.ILHelpers.dll
  0Harmony.dll
  System.IO.Hashing.dll
)

missing=0
for dll in "${required_dlls[@]}"; do
  if [[ ! -s "$lib_dir/$dll" ]]; then
    printf 'missing: %s\n' "$lib_dir/$dll" >&2
    missing=1
  fi
done

if (( missing != 0 )); then
  exit 1
fi

printf 'lib_dir=%s\n' "$lib_dir"
if [[ -s "$lib_dir/sts2.dll.original" ]]; then
  printf 'original_sts2_sha256='
  sha256sum "$lib_dir/sts2.dll.original" | cut -d' ' -f1
fi
printf 'runtime_sts2_sha256='
sha256sum "$lib_dir/sts2.dll" | cut -d' ' -f1
