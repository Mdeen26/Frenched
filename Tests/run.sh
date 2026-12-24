#!/bin/sh
# Compiles the course content and logic with the checks, then runs them.
set -e
cd "$(dirname "$0")/.."
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT
swiftc -o "$out/checks" Frenched.swiftpm/Model/*.swift Frenched.swiftpm/Content/*.swift Tests/main.swift
"$out/checks"
