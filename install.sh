#!/bin/sh
# Installs Palacio: takes a release binary, checks it and runs `palacio install` with your options.
#
#   curl -fsSL https://palacioagents.work/install.sh | sh
#
# With none of the variables below it downloads the latest release and checks it against
# the release's SHA256SUMS.
#
#   PALACIO_BINARY        a binary already on this computer
#   PALACIO_DOWNLOAD_URL  or where to download it over HTTPS
#   PALACIO_SHA256        its SHA-256; required with PALACIO_DOWNLOAD_URL
#
# Example: PALACIO_BINARY=./palacio sh install.sh
set -eu

releases=https://github.com/palacioagents/palacio/releases/latest/download

fail() {
    printf '%s\n' "$*" >&2
    exit 1
}

download() { # url, file
    if command -v curl >/dev/null 2>&1; then
        curl --fail --silent --show-error --location --proto '=https' --tlsv1.2 \
            --output "$2" "$1" || fail "The download failed."
    elif command -v wget >/dev/null 2>&1; then
        wget --https-only --quiet --output-document="$2" "$1" || fail "The download failed."
    else
        fail "Install curl or wget, then run this again."
    fi
}

# Everything runs from main, so a download cut off halfway runs nothing.
main() {
    case "$(uname -s)" in
    Linux) system=linux ;;
    Darwin) system=macos ;;
    *) fail "This script installs Palacio on Linux and macOS. For Windows, see the releases page." ;;
    esac
    case "$(uname -m)" in
    x86_64 | amd64) arch=x86_64 ;;
    aarch64 | arm64) arch=aarch64 ;;
    *) fail "Palacio runs on x86_64 or arm64." ;;
    esac
    expected_sum="${PALACIO_SHA256:-}"

    work=$(mktemp -d "${TMPDIR:-/tmp}/palacio-install.XXXXXX")
    trap 'rm -rf "$work"' EXIT
    trap 'exit 130' INT TERM
    program="$work/palacio"

    if [ -n "${PALACIO_BINARY:-}" ]; then
        cp "$PALACIO_BINARY" "$program" || fail "Cannot read $PALACIO_BINARY."
    elif [ -n "${PALACIO_DOWNLOAD_URL:-}" ]; then
        [ -n "${PALACIO_SHA256:-}" ] || fail "Set PALACIO_SHA256 to the checksum of the download."
        case "$PALACIO_DOWNLOAD_URL" in
        https://*) ;;
        *) fail "PALACIO_DOWNLOAD_URL must start with https://." ;;
        esac
        download "$PALACIO_DOWNLOAD_URL" "$program"
    else
        name="palacio-$system-$arch"
        printf 'Downloading %s\n' "$name"
        download "$releases/$name" "$program"
        download "$releases/SHA256SUMS" "$work/SHA256SUMS"
        if [ -z "$expected_sum" ]; then
            expected_sum=$(awk -v name="$name" '$2 == name || $2 == "./" name { print $1 }' "$work/SHA256SUMS")
            [ -n "$expected_sum" ] || fail "The release lists no checksum for $name. Nothing was installed."
        fi
    fi

    if [ -n "$expected_sum" ]; then
        if command -v sha256sum >/dev/null 2>&1; then
            actual=$(sha256sum "$program")
        elif command -v shasum >/dev/null 2>&1; then
            actual=$(shasum -a 256 "$program")
        else
            fail "Neither sha256sum nor shasum is here, so the file cannot be checked."
        fi
        expected=$(printf '%s' "$expected_sum" | tr 'A-F' 'a-f')
        [ "${actual%% *}" = "$expected" ] || fail "The checksum does not match. Nothing was installed."
    fi

    chmod 755 "$program"
    # With `curl … | sh` the input is this script; questions need the terminal itself.
    if [ ! -t 0 ] && (: </dev/tty) 2>/dev/null; then
        "$program" install "$@" </dev/tty
    else
        "$program" install "$@"
    fi
}

main "$@"
