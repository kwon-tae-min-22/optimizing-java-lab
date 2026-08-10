#!/usr/bin/env bash
set -euo pipefail

GRADLE_VERSION="9.6.1"
GRADLE_SHA256="9c0f7faeeb306cb14e4279a3e084ca6b596894089a0638e68a07c945a32c9e14"
REPOSITORY_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ -n "${GRADLE_BIN:-}" ]]; then
  exec "${GRADLE_BIN}" -p "${REPOSITORY_ROOT}" "$@"
fi

CACHE_ROOT="${GRADLE_USER_HOME:-${HOME}/.gradle}/optimizing-java-lab"
DISTRIBUTION_DIR="${CACHE_ROOT}/gradle-${GRADLE_VERSION}"
ARCHIVE="${CACHE_ROOT}/gradle-${GRADLE_VERSION}-bin.zip"
DOWNLOAD_URL="https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip"

verify_checksum() {
  if command -v sha256sum >/dev/null 2>&1; then
    echo "${GRADLE_SHA256}  ${ARCHIVE}" | sha256sum --check --status
  elif command -v shasum >/dev/null 2>&1; then
    [[ "$(shasum -a 256 "${ARCHIVE}" | awk '{print $1}')" == "${GRADLE_SHA256}" ]]
  else
    echo "Neither sha256sum nor shasum is available." >&2
    exit 1
  fi
}

if [[ ! -x "${DISTRIBUTION_DIR}/bin/gradle" ]]; then
  command -v curl >/dev/null 2>&1 || {
    echo "curl is required to download Gradle." >&2
    exit 1
  }

  command -v unzip >/dev/null 2>&1 || {
    echo "unzip is required to install Gradle." >&2
    exit 1
  }

  mkdir -p "${CACHE_ROOT}"

  if [[ ! -f "${ARCHIVE}" ]] || ! verify_checksum; then
    rm -f "${ARCHIVE}"
    curl --fail --location --retry 3 --output "${ARCHIVE}" "${DOWNLOAD_URL}"
  fi

  if ! verify_checksum; then
    echo "Gradle archive checksum verification failed." >&2
    rm -f "${ARCHIVE}"
    exit 1
  fi

  rm -rf "${DISTRIBUTION_DIR}"
  unzip -q "${ARCHIVE}" -d "${CACHE_ROOT}"
fi

exec "${DISTRIBUTION_DIR}/bin/gradle" -p "${REPOSITORY_ROOT}" --no-daemon "$@"
