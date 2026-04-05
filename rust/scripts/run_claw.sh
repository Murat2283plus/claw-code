#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
export PATH="$HOME/.rustup/toolchains/stable-aarch64-apple-darwin/bin:$PATH"

if [ ! -x ./target/debug/claw ]; then
  cargo build --workspace
fi

exec ./target/debug/claw "$@"
