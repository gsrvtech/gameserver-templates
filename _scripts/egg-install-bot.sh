#!/bin/bash
# ------------------------------------------------
# Discord / Utility Bot Install Script Template (Pelican / Pterodactyl)
# Supports: Git clone/pull (public or PAT), Node.js (npm/pnpm) or Python (venv)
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
# Bot Specific Configuration
# ----------------------------
BOT_NAME="My Discord Bot"
GIT_ADDRESS="${GIT_ADDRESS:-}"          # e.g. https://github.com/owner/repo.git
BRANCH="${BRANCH:-main}"
USERNAME="${USERNAME:-}"                # optional Git username
ACCESS_TOKEN="${ACCESS_TOKEN:-}"        # optional Git PAT (never logged!)
RUNTIME="${RUNTIME:-node}"              # node | python | none

# ----------------------------
# Logging & Colors (safe tput fallback for headless Pelican containers)
# ----------------------------
SAFE_NAME="${BOT_NAME// /_}_install.log"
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
    unset ACCESS_TOKEN USERNAME
    exit "$exit_code"
}
trap cleanup EXIT

# ----------------------------
# Header
# ----------------------------
clear 2>/dev/null || true
echo ""
echo "${BLUE}╔════════════════════════════════════════════════════════════════╗${NC}"
printf "${BLUE}║${NC}%23s${YELLOW}${BOLD}%s${NC}%24s${BLUE}║${NC}\n" "" "BOT INSTALLATION" ""
bot_len=${#BOT_NAME}
pad_l=$(( (64 - bot_len) / 2 ))
pad_r=$(( 64 - bot_len - pad_l ))
printf "${BLUE}║${NC}%*s${WHITE}%s${NC}%*s${BLUE}║${NC}\n" "$pad_l" "" "$BOT_NAME" "$pad_r" ""
echo "${BLUE}╚════════════════════════════════════════════════════════════════╝${NC}"
echo ""

# ----------------------------
# Step 1: Source Code Checkout / Update
# ----------------------------
if [[ -n "$GIT_ADDRESS" ]]; then
    echo "${BLUE}┌─ ${CYAN}${BOLD}Git Repository Sync${NC}"
    if ! command -v git >/dev/null 2>&1; then
        print_error "git is required in the install container"
        echo "${BLUE}└─${NC}"
        exit 1
    fi

    AUTH_URL="$GIT_ADDRESS"
    if [[ -n "$USERNAME" && -n "$ACCESS_TOKEN" && "$GIT_ADDRESS" == https://* ]]; then
        AUTH_URL="https://${USERNAME}:${ACCESS_TOKEN}@${GIT_ADDRESS#https://}"
    fi

    if [[ -d "$HOME/.git" ]]; then
        print_step "Updating existing repository (branch: ${BRANCH})..."
        git -C "$HOME" fetch origin "$BRANCH" >> "$INSTALL_LOG" 2>&1
        git -C "$HOME" checkout "$BRANCH" >> "$INSTALL_LOG" 2>&1
        git -C "$HOME" pull --ff-only origin "$BRANCH" >> "$INSTALL_LOG" 2>&1
        print_ok "Repository updated"
    else
        print_step "Cloning repository (branch: ${BRANCH})..."
        git clone --single-branch --branch "$BRANCH" "$AUTH_URL" "$HOME" >> "$INSTALL_LOG" 2>&1
        # Strip embedded token from remote URL
        git -C "$HOME" remote set-url origin "$GIT_ADDRESS" >> "$INSTALL_LOG" 2>&1 || true
        print_ok "Repository cloned"
    fi
    echo "${BLUE}└─${NC}"
    echo ""
fi

# ----------------------------
# Step 2: Runtime Dependencies
# ----------------------------
echo "${BLUE}┌─ ${CYAN}${BOLD}Installing Dependencies (${RUNTIME})${NC}"
case "$RUNTIME" in
    node)
        if [[ -f "$HOME/package.json" ]]; then
            if [[ -f "$HOME/pnpm-lock.yaml" ]] && command -v pnpm >/dev/null 2>&1; then
                print_step "Running pnpm install --prod..."
                pnpm install --prod --frozen-lockfile >> "$INSTALL_LOG" 2>&1
            elif [[ -f "$HOME/package-lock.json" ]]; then
                print_step "Running npm ci --omit=dev..."
                npm ci --omit=dev >> "$INSTALL_LOG" 2>&1
            else
                print_step "Running npm install --omit=dev..."
                npm install --omit=dev >> "$INSTALL_LOG" 2>&1
            fi
            print_ok "Node.js dependencies installed"
        else
            print_warn "No package.json found — skipping npm install"
        fi
        ;;
    python)
        if [[ -f "$HOME/requirements.txt" ]]; then
            print_step "Creating virtual environment & installing requirements.txt..."
            python3 -m venv "$HOME/.venv" >> "$INSTALL_LOG" 2>&1
            "$HOME/.venv/bin/pip" install --no-cache-dir -r "$HOME/requirements.txt" >> "$INSTALL_LOG" 2>&1
            print_ok "Python dependencies installed in /home/container/.venv"
        else
            print_warn "No requirements.txt found — skipping pip install"
        fi
        ;;
    none)
        print_ok "No dependency installation requested"
        ;;
    *)
        print_warn "Unknown RUNTIME=${RUNTIME} — skipping dependency installation"
        ;;
esac
echo "${BLUE}└─${NC}"
echo ""

# ----------------------------
# Done
# ----------------------------
echo "${BLUE}╔════════════════════════════════════════════════════════════════╗${NC}"
printf "${BLUE}║${NC}%21s${GREEN}${BOLD}%s${NC}%21s${BLUE}║${NC}\n" "" "INSTALLATION COMPLETED" ""
echo "${BLUE}╠════════════════════════════════════════════════════════════════╣${NC}"
printf "${BLUE}║${NC}  ${GREEN}[OK]${NC} %-57s${BLUE}║${NC}\n" "${BOT_NAME} successfully installed"
printf "${BLUE}║${NC}  Support: %-53s${BLUE}║${NC}\n" "https://dsc.gg/goover"
echo "${BLUE}╚════════════════════════════════════════════════════════════════╝${NC}"
echo ""
exit 0
