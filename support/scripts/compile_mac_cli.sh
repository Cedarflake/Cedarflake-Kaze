#!/bin/sh
set -eu

VERSION=$(sed -n 's/^version = "\([^"]*\)"$/\1/p' cli/Cargo.toml)
test -n "$VERSION"
rustup target add aarch64-apple-darwin x86_64-apple-darwin

for target in aarch64-apple-darwin x86_64-apple-darwin; do
  case "$target" in
    aarch64-*) arch=arm-64 ;;
    x86_64-*) arch=x86-64 ;;
  esac
  cargo build --release --locked --package kaze-cli --target "$target"
  tar -czf "Cedarflake-Kaze-CLI-$VERSION-macos-$arch.tar.gz" \
    LICENSE -C "target/$target/release" kaze-cli
done
