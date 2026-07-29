#!/usr/bin/env bash
set -euo pipefail

REPOSITORY_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUTPUT="${1:-${REPOSITORY_ROOT}/environment.txt}"

mkdir -p "$(dirname "${OUTPUT}")"

{
  echo "# Benchmark Environment"
  echo
  echo "captured_at=$(date -Iseconds 2>/dev/null || date)"
  echo "timezone=$(date +%Z)"
  echo "repository_root=${REPOSITORY_ROOT}"

  if command -v git >/dev/null 2>&1 && git -C "${REPOSITORY_ROOT}" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "commit_sha=$(git -C "${REPOSITORY_ROOT}" rev-parse HEAD)"
    echo "working_tree_dirty=$([[ -n "$(git -C "${REPOSITORY_ROOT}" status --porcelain)" ]] && echo true || echo false)"
  fi

  echo
  echo "## Java"
  java -version 2>&1 || true
  java -XshowSettings:vm -version 2>&1 || true

  echo
  echo "## Gradle"
  bash "${REPOSITORY_ROOT}/scripts/gradle.sh" --version 2>&1 || true

  echo
  echo "## Operating System"
  uname -a 2>&1 || true

  if command -v lscpu >/dev/null 2>&1; then
    echo
    echo "## CPU"
    lscpu
  elif command -v sysctl >/dev/null 2>&1; then
    echo
    echo "## CPU"
    sysctl -n machdep.cpu.brand_string 2>/dev/null || true
    sysctl -n hw.physicalcpu 2>/dev/null || true
    sysctl -n hw.logicalcpu 2>/dev/null || true
  fi

  if command -v free >/dev/null 2>&1; then
    echo
    echo "## Memory"
    free -h
  elif command -v vm_stat >/dev/null 2>&1; then
    echo
    echo "## Memory"
    vm_stat
  fi
} > "${OUTPUT}"

echo "Environment written to ${OUTPUT}"
