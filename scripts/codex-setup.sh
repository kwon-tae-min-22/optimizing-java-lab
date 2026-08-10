#!/usr/bin/env bash
set -euo pipefail

REPOSITORY_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

for command_name in java curl unzip git; do
  if ! command -v "${command_name}" >/dev/null 2>&1; then
    echo "Required command is missing: ${command_name}" >&2
    exit 1
  fi
done

echo "## Java"
java -version

echo
echo "## Gradle"
bash "${REPOSITORY_ROOT}/scripts/gradle.sh" --version

echo
echo "## Repository verification"
bash "${REPOSITORY_ROOT}/scripts/verify-repository.sh"

echo
echo "Codex environment is ready."
echo "Read AGENTS.md before accepting a task."
