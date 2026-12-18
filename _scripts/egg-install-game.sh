#!/bin/bash
# ------------------------------------------------
# Non-Steam Game Install Script Template (Pelican / Pterodactyl)
# Supports: GitHub Releases (latest or tag) OR direct archive/binary URL
# License: All Rights Reserved
# Author: gOOvER (https://dsc.gg/goover)
# Donate: https://donate.goover.dev
# ------------------------------------------------

set -euo pipefail

# ----------------------------
# Environment Setup
# ----------------------------
export HOME="/mnt/server"
export DEBIAN_FRONTEND=noninteractive
export LANG=C.UTF-8
export LANGUAGE=C.UTF-8
export LC_ALL=C.UTF-8

# Strictly operate inside $HOME (/mnt/server) — /mnt/install is mounted read-only!
mkdir -p "$HOME"
chown -R root:root "$HOME" 2>/dev/null || true
cd "$HOME"

# ----------------------------
# Game Specific Configuration
# ----------------------------
GAME_NAME="My Non-Steam Game"

# Option A: GitHub Releases (set GITHUB_REPO="owner/repo" and ASSET_REGEX)
GITHUB_REPO="${GITHUB_REPO:-}"
RELEASE_VERSION="${RELEASE_VERSION:-latest}"
ASSET_REGEX="${ASSET_REGEX:-linux.*(x86_64|amd64).*\.(tar\.gz|zip)$}"

# Option B: Direct download URL (overrides GitHub Releases if set)
DIRECT_DOWNLOAD_URL="${DIRECT_DOWNLOAD_URL:-}"
EXPECTED_SHA256="${EXPECTED_SHA256:-}"

# Binary relative to $HOME to mark executable & verify after extraction
SERVER_BINARY="${SERVER_BINARY:-server}"

# Optional default config download (only if file does not exist yet)
CONFIG_INIT="${CONFIG_INIT:-0}"
CONFIG_FILE_NAME="${CONFIG_FILE_NAME:-config.json}"
CONFIG_DIR="${CONFIG_DIR:-$HOME}"
CONFIG_URL="${CONFIG_URL:-}"

# ----------------------------
# Logging & Colors (safe tput fallback for headless Pelican containers)
# ----------------------------
SAFE_NAME="${GAME_NAME// /_}_install.log"
INSTALL_LOG="$HOME/$SAFE_NAME"
: > "$INSTALL_LOG"

RED=$(tput setaf 1 2>/dev/null || echo "")
GREEN=$(tput setaf 2 2>/dev/null || echo "")
YELLOW=$(tput setaf 3 2>/dev/null || echo "")
BLUE=$(tput setaf 4 2>/dev/null || echo "")
CYAN=$(tput setaf 6 2>/dev/null || echo "")
WHITE=$(tput setaf 7 2>/dev/null || echo "")
BOLD=$(tput bold 2>/dev/null || echo "")
NC=$(tput sgr0 2>/dev/null || echo "")

print_step()  { echo "${BLUE}│${NC}  ${CYAN}→${NC} $*";  echo "$(date '+%Y-%m-%d %H:%M:%S') [STEP] $*"  >> "$INSTALL_LOG"; }
print_ok()    { echo "${BLUE}│${NC}  ${GREEN}✓${NC} $*"; echo "$(date '+%Y-%m-%d %H:%M:%S') [OK] $*"    >> "$INSTALL_LOG"; }
print_warn()  { echo "${BLUE}│${NC}  ${YELLOW}⚠${NC} $*"; echo "$(date '+%Y-%m-%d %H:%M:%S') [WARN] $*" >> "$INSTALL_LOG"; }
print_error() { echo "${BLUE}│${NC}  ${RED}✗${NC} $*" >&2; echo "$(date '+%Y-%m-%d %H:%M:%S') [ERROR] $*" >> "$INSTALL_LOG"; }

cleanup() {
    local exit_code=$?
    rm -f /tmp/game_release_archive /tmp/github_release.json 2>/dev/null || true
    exit "$exit_code"
}
trap cleanup EXIT

download_with_retry() {
    local url="$1" dest="$2" retries="${3:-3}" desc="${4:-file}"
    local attempt
    for attempt in $(seq 1 "$retries"); do
        if curl -fsSL --connect-timeout 15 --max-time 300 --retry 2 "$url" -o "$dest" >> "$INSTALL_LOG" 2>&1 && [[ -s "$dest" ]]; then
            return 0
        fi
        print_warn "Download attempt ${attempt}/${retries} failed for ${desc}..."
        [[ "$attempt" -lt "$retries" ]] && sleep 4
    done
    return 1
}

# ----------------------------
# Header
# ----------------------------
clear 2>/dev/null || true
echo ""
echo "${BLUE}╔════════════════════════════════════════════════════════════════╗${NC}"
printf "${BLUE}║${NC}%23s${YELLOW}${BOLD}%s${NC}%24s${BLUE}║${NC}\n" "" "GAME INSTALLATION" ""
game_len=${#GAME_NAME}
pad_l=$(( (64 - game_len) / 2 ))
pad_r=$(( 64 - game_len - pad_l ))
printf "${BLUE}║${NC}%*s${WHITE}%s${NC}%*s${BLUE}║${NC}\n" "$pad_l" "" "$GAME_NAME" "$pad_r" ""
echo "${BLUE}╚════════════════════════════════════════════════════════════════╝${NC}"
echo ""

# ----------------------------
# Pre-flight Checks
# ----------------------------
echo "${BLUE}┌─ ${CYAN}${BOLD}Pre-flight Checks${NC}"
for dep in curl tar; do
    if ! command -v "$dep" >/dev/null 2>&1; then
        print_error "Missing required dependency: $dep"
        echo "${BLUE}└─${NC}"
        exit 1
    fi
done
print_ok "Dependencies verified (curl, tar)"
echo "${BLUE}└─${NC}"
echo ""

# ----------------------------
# Resolve Download URL
# ----------------------------
echo "${BLUE}┌─ ${CYAN}${BOLD}Downloading ${GAME_NAME}${NC}"
DOWNLOAD_URL="$DIRECT_DOWNLOAD_URL"

if [[ -z "$DOWNLOAD_URL" && -n "$GITHUB_REPO" ]]; then
    print_step "Resolving GitHub release (${GITHUB_REPO} @ ${RELEASE_VERSION})..."
    if [[ "$RELEASE_VERSION" == "latest" ]]; then
        API_URL="https://api.github.com/repos/${GITHUB_REPO}/releases/latest"
    else
        API_URL="https://api.github.com/repos/${GITHUB_REPO}/releases/tags/${RELEASE_VERSION}"
    fi

    if ! download_with_retry "$API_URL" /tmp/github_release.json 3 "GitHub release metadata"; then
        print_error "Failed to fetch release metadata from ${API_URL}"
        echo "${BLUE}└─${NC}"
        exit 1
    fi

    DOWNLOAD_URL=$(grep -oE '"browser_download_url":[[:space:]]*"[^"]+"' /tmp/github_release.json \
        | sed -E 's/.*"([^"]+)"$/\1/' \
        | grep -E "$ASSET_REGEX" \
        | head -n 1 || true)

    if [[ -z "$DOWNLOAD_URL" ]]; then
        print_error "No release asset matched regex: ${ASSET_REGEX}"
        echo "${BLUE}└─${NC}"
        exit 1
    fi
    print_ok "Resolved asset: ${DOWNLOAD_URL}"
fi

if [[ -z "$DOWNLOAD_URL" ]]; then
    print_error "Set either DIRECT_DOWNLOAD_URL or GITHUB_REPO"
    echo "${BLUE}└─${NC}"
    exit 1
fi

print_step "Downloading archive..."
if download_with_retry "$DOWNLOAD_URL" /tmp/game_release_archive 3 "$GAME_NAME"; then
    print_ok "Download complete"
else
    print_error "Failed to download ${DOWNLOAD_URL}"
    echo "${BLUE}└─${NC}"
    exit 1
fi

if [[ -n "$EXPECTED_SHA256" ]] && command -v sha256sum >/dev/null 2>&1; then
    print_step "Verifying SHA-256 checksum..."
    ACTUAL_SHA256=$(sha256sum /tmp/game_release_archive | awk '{print $1}')
    if [[ "${ACTUAL_SHA256,,}" != "${EXPECTED_SHA256,,}" ]]; then
        print_error "Checksum mismatch! Expected ${EXPECTED_SHA256}, got ${ACTUAL_SHA256}"
        echo "${BLUE}└─${NC}"
        exit 1
    fi
    print_ok "SHA-256 verified"
fi

print_step "Extracting to ${HOME}..."
case "$DOWNLOAD_URL" in
    *.tar.gz|*.tgz) tar -xzf /tmp/game_release_archive -C "$HOME" >> "$INSTALL_LOG" 2>&1 ;;
    *.tar.xz)       tar -xJf /tmp/game_release_archive -C "$HOME" >> "$INSTALL_LOG" 2>&1 ;;
    *.zip)          unzip -o /tmp/game_release_archive -d "$HOME" >> "$INSTALL_LOG" 2>&1 ;;
    *)              cp -f /tmp/game_release_archive "$HOME/$SERVER_BINARY" ;;
esac
print_ok "Extraction complete"
echo "${BLUE}└─${NC}"
echo ""

# ----------------------------
# Binary Permissions & Config Setup
# ----------------------------
echo "${BLUE}┌─ ${CYAN}${BOLD}Configuration & Verification${NC}"
if [[ -f "$HOME/$SERVER_BINARY" ]]; then
    chmod +x "$HOME/$SERVER_BINARY"
    print_ok "Marked executable: ${SERVER_BINARY}"
else
    print_warn "Expected binary not found at ${HOME}/${SERVER_BINARY}"
fi

if [[ "$CONFIG_INIT" == "1" && -n "$CONFIG_URL" ]]; then
    mkdir -p "$CONFIG_DIR"
    if [[ -f "$CONFIG_DIR/$CONFIG_FILE_NAME" ]]; then
        print_ok "Existing ${CONFIG_FILE_NAME} preserved"
    else
        print_step "Downloading default ${CONFIG_FILE_NAME}..."
        download_with_retry "$CONFIG_URL" "$CONFIG_DIR/$CONFIG_FILE_NAME" 3 "default config" \
            && print_ok "Default ${CONFIG_FILE_NAME} installed" \
            || print_warn "Could not download default config"
    fi
fi
echo "${BLUE}└─${NC}"
echo ""

# ----------------------------
# Done
# ----------------------------
echo "${BLUE}╔════════════════════════════════════════════════════════════════╗${NC}"
printf "${BLUE}║${NC}%21s${GREEN}${BOLD}%s${NC}%21s${BLUE}║${NC}\n" "" "INSTALLATION COMPLETED" ""
echo "${BLUE}╠════════════════════════════════════════════════════════════════╣${NC}"
printf "${BLUE}║${NC}  ${GREEN}[OK]${NC} %-57s${BLUE}║${NC}\n" "${GAME_NAME} successfully installed"
printf "${BLUE}║${NC}  Support: %-53s${BLUE}║${NC}\n" "https://dsc.gg/goover"
echo "${BLUE}╚════════════════════════════════════════════════════════════════╝${NC}"
echo ""
exit 0
