#!/usr/bin/env bash
set -euo pipefail

REPOSITORY_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
STRUCTURE_ONLY=false

if [[ "${1:-}" == "--structure-only" ]]; then
  STRUCTURE_ONLY=true
fi

required_files=(
  "AGENTS.md"
  "docs/study-method.md"
  "docs/environment.md"
  "labs/001-autoboxing-allocation/README.md"
  "labs/001-autoboxing-allocation/AGENTS.md"
  "labs/001-autoboxing-allocation/hypothesis.md"
  "labs/001-autoboxing-allocation/results/summary.md"
  "labs/001-autoboxing-allocation/src/main/java/dev/taemin/optimizingjava/lab001/AutoboxingWorkload.java"
  "labs/001-autoboxing-allocation/src/test/java/dev/taemin/optimizingjava/lab001/AutoboxingWorkloadTest.java"
  "labs/001-autoboxing-allocation/src/jmh/java/dev/taemin/optimizingjava/lab001/AutoboxingBenchmark.java"
)

for path in "${required_files[@]}"; do
  if [[ ! -f "${REPOSITORY_ROOT}/${path}" ]]; then
    echo "Missing required file: ${path}" >&2
    exit 1
  fi
done

echo "Repository structure verified."

if [[ "${STRUCTURE_ONLY}" == "true" ]]; then
  exit 0
fi

bash "${REPOSITORY_ROOT}/scripts/gradle.sh" \
  :labs:001-autoboxing-allocation:test \
  :labs:001-autoboxing-allocation:jmhClasses \
  --stacktrace

echo "Correctness tests and JMH compilation verified."
