#!/usr/bin/env bash
# setup-linux.sh -- DRAFT, not tested on Linux yet.
#
# One-command setup of the opencode desktop app for llmlab (PLGrid Forge,
# Cyfronet) on Linux. It is step 2 of part 2a of the training (stages 2 and 3 of part 2b by hand).
# The Linux twin of setup-windows.ps1: same steps, same messages.
#
# Run (bash, as your normal user, NOT with sudo):
#   curl -fsSL https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/scripts/setup-linux.sh | bash
# Or download, read, then run:
#   bash setup-linux.sh
#
# What it does, in order:
#   1. checks the environment (Linux, not root, curl, a terminal to read from);
#   2. finds the command-line program (opencode-cli) that ships inside the
#      opencode desktop app (.deb, .rpm or AppImage);
#   3. writes ~/.config/opencode/opencode.json (backs up an existing,
#      different file first);
#   4. asks for your llmlab API key (hidden input), tests it against
#      https://llmlab.plgrid.pl/api/v1/models, and only then stores it in
#      opencode's own credential store through the opencode CLI
#      (the same store that /connect in the app writes to);
#   5. tells you what to do next.
#
# Safe to run again: an identical config is left alone, and the key stored by
# a previous run of this script is replaced, not duplicated.
#
# The key is never printed, never written to a file or a log, never passed on
# a command line (where other users could see it with ps) and never put in an
# environment variable. It goes to curl and to the opencode CLI through their
# standard input, written by the bash builtin printf.
#
# Needs bash and curl. Uses python3, if present, to read JSON; without it the
# script still works, but cannot remove a key stored by an earlier run.
#
# The whole script is one function, called on the last line, so that
# `curl | bash` never runs a half-downloaded script. Questions are read from
# /dev/tty, because with `curl | bash` standard input is the script itself.

main() {
    # ---- Settings (pin REF to a tag or commit before publishing) -----------
    local REF='main'
    local CONFIG_URL="https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/$REF/01-getting-started/config/opencode.json"
    local GATEWAY_MODELS='https://llmlab.plgrid.pl/api/v1/models'
    local EXPECTED_BASE_URL='https://llmlab.plgrid.pl/api/v1'
    local INTEGRATION_ID='plgrid'
    local CREDENTIAL_LABEL='llmlab (setup script)'
    local APP_ID='ai.opencode.desktop'
    local HELP_PAGE4='part 2b, step 3.2 ("Give the key to opencode")'

    # ---- Output helpers -----------------------------------------------------
    local C_CYAN='' C_GREEN='' C_YELLOW='' C_RED='' C_OFF=''
    if [ -t 1 ]; then
        C_CYAN=$'\033[36m'; C_GREEN=$'\033[32m'; C_YELLOW=$'\033[33m'; C_RED=$'\033[31m'; C_OFF=$'\033[0m'
    fi
    say()  { printf '%s\n' "$1"; }
    step() { printf '\n%s==> %s%s\n' "$C_CYAN" "$1" "$C_OFF"; }
    ok()   { printf '%s    OK: %s%s\n' "$C_GREEN" "$1" "$C_OFF"; }
    warn() { printf '%s    WARNING: %s%s\n' "$C_YELLOW" "$1" "$C_OFF"; }
    fail() { printf '%s    PROBLEM: %s%s\n' "$C_RED" "$1" "$C_OFF"; }

    # Reads one line from the terminal, even under `curl | bash`.
    ask_line() { # prompt -> REPLY
        printf '    %s' "$1" > /dev/tty
        IFS= read -r REPLY < /dev/tty || REPLY=''
    }

    # ---- Temporary folder for curl and CLI output (never holds the key) ----
    local TMP
    TMP=$(mktemp -d "${TMPDIR:-/tmp}/llmlab-setup.XXXXXX") || { printf 'Cannot create a temporary folder.\n'; return 1; }
    # shellcheck disable=SC2064
    trap "rm -rf '$TMP'" EXIT

    local TIMEOUT=()
    if command -v timeout > /dev/null 2>&1; then TIMEOUT=(timeout 120); fi
    local HAVE_PY=0
    if command -v python3 > /dev/null 2>&1; then HAVE_PY=1; fi

    # HTTP GET with curl. Sets HTTP_STATUS (0 if no answer), HTTP_BODY, HTTP_ERROR.
    # The key goes to curl as a config line on standard input, not as an argument.
    local HTTP_STATUS HTTP_BODY HTTP_ERROR
    http_get() { # url [key]
        local url=$1 key=${2:-} out code
        if [ -n "$key" ]; then
            out=$(printf 'header = "Authorization: Bearer %s"\n' "$key" |
                curl -sS -L --max-time 20 -A llmlab-setup-script -H 'Accept: application/json' \
                    -K - -w '\n%{http_code}' "$url" 2> "$TMP/curl.err")
        else
            out=$(curl -sS -L --max-time 20 -A llmlab-setup-script \
                    -w '\n%{http_code}' "$url" 2> "$TMP/curl.err" < /dev/null)
        fi
        code=${out##*$'\n'}
        HTTP_BODY=${out%$'\n'*}
        HTTP_ERROR=$(head -c 300 "$TMP/curl.err" 2> /dev/null)
        case $code in
            ''|*[!0-9]*|000) HTTP_STATUS=0 ;;
            *) HTTP_STATUS=$((10#$code)) ;;
        esac
    }

    # Runs the opencode CLI. Optional text (2nd arg of run_cli_in) goes to its
    # standard input. Any occurrence of SECRET in the output is hidden.
    # Sets CLI_CODE, CLI_OUT, CLI_ERR.
    local CLI_PATH='' CLI_SOURCE='' CLI_CODE CLI_OUT CLI_ERR SECRET=''
    hide_secret() {
        if [ -n "$SECRET" ]; then
            CLI_OUT=${CLI_OUT//"$SECRET"/[key hidden]}
            CLI_ERR=${CLI_ERR//"$SECRET"/[key hidden]}
        fi
    }
    run_cli() { # args...
        CLI_OUT=$("${TIMEOUT[@]}" "$CLI_PATH" "$@" 2> "$TMP/cli.err" < /dev/null)
        CLI_CODE=$?
        CLI_ERR=$(head -c 2000 "$TMP/cli.err" 2> /dev/null)
        hide_secret
    }
    run_cli_in() { # stdin-text args...
        local input=$1; shift
        CLI_OUT=$(printf '%s' "$input" | "${TIMEOUT[@]}" "$CLI_PATH" "$@" 2> "$TMP/cli.err")
        CLI_CODE=$?
        CLI_ERR=$(head -c 2000 "$TMP/cli.err" 2> /dev/null)
        hide_secret
    }

    # Finds the opencode CLI that ships inside the desktop app.
    # 1. the copy the app runs its background service from (exists after the
    #    app was started once; the only copy for the AppImage):
    #    ~/.config/ai.opencode.desktop/cli/<version>/opencode-cli
    # 2. the copy in the install folder of the .deb or .rpm package:
    #    /opt/<name>/resources/opencode-cli (or /usr/lib, /usr/lib64)
    # A separately installed terminal `opencode` on PATH is used only as the
    # last resort: its version may differ from the app's.
    find_cli() {
        local staged="${XDG_CONFIG_HOME:-$HOME/.config}/$APP_ID/cli" hit candidate app
        CLI_PATH=''; CLI_SOURCE=''
        if [ -d "$staged" ]; then
            hit=$(find "$staged" -type f -name opencode-cli -printf '%T@ %p\n' 2> /dev/null |
                sort -rn | head -n 1 | cut -d ' ' -f 2-)
            if [ -n "$hit" ] && [ -x "$hit" ]; then CLI_PATH=$hit; CLI_SOURCE='app (staged copy)'; return 0; fi
        fi
        app=$(command -v opencode-desktop 2> /dev/null)
        if [ -n "$app" ]; then
            candidate="$(dirname "$(readlink -f "$app")")/resources/opencode-cli"
            if [ -x "$candidate" ]; then CLI_PATH=$candidate; CLI_SOURCE='app (install folder)'; return 0; fi
        fi
        for candidate in /opt/*/resources/opencode-cli /usr/lib/*/resources/opencode-cli /usr/lib64/*/resources/opencode-cli; do
            case ${candidate,,} in *opencode*/resources/opencode-cli) ;; *) continue ;; esac
            if [ -x "$candidate" ]; then CLI_PATH=$candidate; CLI_SOURCE='app (install folder)'; return 0; fi
        done
        candidate=$(command -v opencode 2> /dev/null)
        if [ -n "$candidate" ]; then CLI_PATH=$candidate; CLI_SOURCE='terminal opencode on PATH'; return 0; fi
        return 1
    }

    # True if the desktop app (not just its background service) is running.
    app_running() {
        command -v pgrep > /dev/null 2>&1 || return 1
        pgrep -af "$APP_ID|opencode-desktop|/OpenCode/" 2> /dev/null | grep -v -e opencode-cli -e 'setup-linux' | grep -q .
    }

    new_credential_id() {
        local ms time tail
        ms=$(date +%s%3N)
        case $ms in *[!0-9]*) ms=$(( $(date +%s) * 1000 )) ;; esac
        printf -v time '%012x' $(( (ms * 4096 + 1) & 0xFFFFFFFFFFFF ))
        tail=$(LC_ALL=C tr -dc 'A-Za-z0-9' < /dev/urandom 2> /dev/null | head -c 14)
        printf 'cred_%s%s' "$time" "$tail"
    }

    # Prints the ids of the plgrid credentials with the given label, one per line.
    ids_with_label() { # json label
        [ "$HAVE_PY" = 1 ] || return 0
        printf '%s' "$1" | python3 -c '
import json, sys
try:
    data = json.load(sys.stdin)
except Exception:
    sys.exit(0)
for entry in data if isinstance(data, list) else []:
    if entry.get("id") == sys.argv[1]:
        for c in entry.get("connections") or []:
            if c.get("type") == "credential" and c.get("label") == sys.argv[2]:
                print(c.get("id", ""))
' "$INTEGRATION_ID" "$2"
    }

    # ======================================================================
    printf '\n%sopencode + llmlab setup for Linux (draft)%s\n' "$C_CYAN" "$C_OFF"
    say 'Nothing you type as the API key is shown or saved in a log.'

    # ---- 0. Preflight -----------------------------------------------------
    step 'Checking this computer'
    case $(uname -s) in
        Linux) ;;
        Darwin) fail 'This script is for Linux. On macOS follow part 2a.'; return 1 ;;
        *) fail 'This script is for Linux. On Windows use setup-windows.ps1 (part 2a).'; return 1 ;;
    esac
    if [ "$(id -u)" -eq 0 ]; then
        fail 'This script runs as root (with sudo, or in a root shell).'
        say  '    Run it again as your normal user, without sudo.'
        say  '    Otherwise the settings and the key would go to root, not to you.'
        return 1
    fi
    if ! command -v curl > /dev/null 2>&1; then
        fail 'curl is not installed.'
        say  '    Install it (Ubuntu, Debian: sudo apt install curl; Fedora: sudo dnf install curl),'
        say  '    then run the command again.'
        return 1
    fi
    if ! { : < /dev/tty; } 2> /dev/null; then
        fail 'There is no terminal to read your answers from.'
        say  '    Run the command in a terminal window (on Ubuntu: Ctrl+Alt+T).'
        return 1
    fi
    ok "bash ${BASH_VERSION%%(*}, user $(id -un)"

    # ---- 1. The app and its CLI ---------------------------------------------
    step 'Looking for the opencode desktop app'
    if ! find_cli; then
        warn 'The opencode desktop app was not found.'
        say  '    If you use the AppImage: start it once, close it, and run this command again.'
        warn 'Continuing without the app: the settings file is written, but the key cannot be stored.'
        say  '    Install the app from https://opencode.ai/ (part 2a, step 1), then run this command again.'
    else
        ok "found: $CLI_SOURCE"
    fi

    if app_running; then
        warn 'The opencode app is open.'
        ask_line 'Quit it now (close its window), then press Enter to continue: '
    fi

    # ---- 2. Settings file ---------------------------------------------------
    step 'Writing the opencode settings file'
    local config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
    local config_file="$config_dir/opencode.json"
    http_get "$CONFIG_URL"
    if [ "$HTTP_STATUS" -ne 200 ]; then
        fail "Could not download the settings file (HTTP $HTTP_STATUS $HTTP_ERROR)."
        say  '    Check your internet connection or proxy, then run the command again.'
        return 1
    fi
    # $(...) drops trailing newlines, the same way $(cat file) does below.
    local new_text looks_right=0
    new_text=$(printf '%s' "$HTTP_BODY")
    if [ "$HAVE_PY" = 1 ]; then
        printf '%s' "$new_text" | python3 -c '
import json, sys
try:
    ok = json.load(sys.stdin)["provider"]["plgrid"]["options"]["baseURL"] == sys.argv[1]
except Exception:
    ok = False
sys.exit(0 if ok else 1)
' "$EXPECTED_BASE_URL" && looks_right=1
    else
        printf '%s' "$new_text" | grep -Eq "\"baseURL\"[[:space:]]*:[[:space:]]*\"$EXPECTED_BASE_URL\"" && looks_right=1
    fi
    if [ "$looks_right" != 1 ]; then
        fail 'The downloaded settings file does not look right; nothing was changed.'
        return 1
    fi
    mkdir -p "$config_dir" || { fail "could not create $config_dir"; return 1; }
    local write_it=1
    if [ -f "$config_file" ]; then
        if [ "$(cat "$config_file")" = "$new_text" ]; then
            write_it=0
            ok "already up to date: $config_file"
        else
            local backup
            backup="$config_file.backup-$(date +%Y%m%d-%H%M%S)"
            cp -p "$config_file" "$backup"
            warn "you already had a different opencode.json. Saved it as: $backup"
            say  '    If it had your own settings, merge them back by hand later.'
        fi
    fi
    if [ "$write_it" = 1 ]; then
        if printf '%s\n' "$new_text" > "$config_file"; then
            ok "written: $config_file"
        else
            fail "could not write $config_file"
            return 1
        fi
    fi
    if [ -e "$config_dir/opencode.jsonc" ]; then
        warn 'there is also an opencode.jsonc in the same folder. opencode reads both; check it does not override llmlab.'
    fi

    # ---- 3. API key ---------------------------------------------------------
    step 'Your llmlab API key'
    say '    Paste your llmlab API key: it starts with plg-. Use the key the trainers sent you, or one you created at https://llmlab.plgrid.pl.'
    say '    Paste it with Ctrl+Shift+V (or right-click, Paste), then press Enter. Nothing appears while you paste: that is normal.'
    local key='' got_key=0 attempt count
    for attempt in 1 2 3; do
        [ "$attempt" -gt 1 ] && say "    Paste the key again (try $attempt of 3), then press Enter."
        printf '    API key: ' > /dev/tty
        IFS= read -rs key < /dev/tty || key=''
        printf '\n' > /dev/tty
        # Trim spaces, tabs and a stray carriage return around the pasted key.
        key=${key//$'\r'/}
        key=${key#"${key%%[![:space:]]*}"}
        key=${key%"${key##*[![:space:]]}"}
        if [ -z "$key" ]; then
            fail 'nothing was pasted. Copy your key (it starts with plg-) and paste it here.'
            continue
        fi
        case $key in
            *[!A-Za-z0-9._~+/=-]*)
                fail 'this is not an API key: it has spaces, quotes or other characters a key does not have. Copy only the key.'
                key=''; continue ;;
        esac
        case $key in
            plg-*) ;;
            *) warn "this does not look like an llmlab key: it does not start with plg- (it has ${#key} characters). Testing it anyway." ;;
        esac
        say '    Testing the key with llmlab ...'
        http_get "$GATEWAY_MODELS" "$key"
        case $HTTP_STATUS in
            200)
                count=0
                if [ "$HAVE_PY" = 1 ]; then
                    count=$(printf '%s' "$HTTP_BODY" | python3 -c 'import json,sys
try: print(len(json.load(sys.stdin)["data"]))
except Exception: print(0)')
                else
                    count=$(printf '%s' "$HTTP_BODY" | grep -o '"object"[[:space:]]*:[[:space:]]*"model"' | wc -l | tr -d ' ')
                fi
                ok "llmlab accepted the key ($count models available)."
                got_key=1
                break ;;
            401) fail 'llmlab rejected the key (401): it is wrong, incomplete, expired or archived. Copy it again.'; key='' ;;
            403) fail 'llmlab did not receive a key (403). Paste it again.'; key='' ;;
            0)   fail "could not reach llmlab: $HTTP_ERROR"; say '    Check your internet connection or proxy.'; key='' ;;
            *)   fail "unexpected answer from llmlab (HTTP $HTTP_STATUS). Try again later."; key='' ;;
        esac
    done
    [ "$got_key" = 1 ] || fail 'no working API key after 3 tries. The key was not stored.'

    # ---- 4. Store the key ---------------------------------------------------
    local stored=0
    if [ "$got_key" = 1 ] && [ -n "$CLI_PATH" ]; then
        step 'Saving the key in opencode'
        SECRET=$key
        # Restart the background service so it reads the new settings file.
        run_cli service restart
        [ "$CLI_CODE" -ne 0 ] && warn "could not restart the opencode service: $CLI_ERR"

        run_cli auth list --format json
        if [ "$CLI_CODE" -ne 0 ]; then
            fail 'the opencode CLI did not answer (auth list failed).'
        else
            # Remove the key a previous run of this script stored, so runs do not pile up.
            local old_id
            while IFS= read -r old_id; do
                [ -n "$old_id" ] && run_cli auth logout "$INTEGRATION_ID" "$old_id"
            done < <(ids_with_label "$CLI_OUT" "$CREDENTIAL_LABEL")
            local id json
            id=$(new_credential_id)
            # The key has only [A-Za-z0-9._~+/=-] (checked above), so it needs no JSON escaping.
            printf -v json '[{"id":"%s","integrationID":"%s","label":"%s","active":true,"value":{"type":"key","key":"%s"}}]' \
                "$id" "$INTEGRATION_ID" "$CREDENTIAL_LABEL" "$key"
            run_cli_in "$json" auth import
            json=''
            if [ "$CLI_CODE" -ne 0 ]; then
                fail "opencode could not store the key: $CLI_ERR"
            else
                # Make it the active key even if another one was pasted with /connect before.
                run_cli auth switch "$INTEGRATION_ID" "$id"
                run_cli auth list --format json
                if [ "$CLI_CODE" -eq 0 ] && printf '%s' "$CLI_OUT" | grep -qF "\"$id\""; then
                    ok "stored as '$CREDENTIAL_LABEL' in opencode's credential store."
                    stored=1
                else
                    fail 'opencode did not list the stored key afterwards.'
                fi
            fi
        fi
    fi
    key=''; SECRET=''

    # ---- 5. Next steps ------------------------------------------------------
    step 'Done'
    if [ "$stored" = 1 ]; then
        say '    Start opencode from the application menu (or start the AppImage, as in part 2a).'
        say '    Under the text box choose PLGrid Forge (Cyfronet) / DeepSeek V4.1 Flash (PLGrid),'
        say '    type hi and press Enter. You should get a short answer within seconds.'
    elif [ "$got_key" = 1 ]; then
        warn 'your key works, but this script could not store it in opencode.'
        say  "    Start opencode and paste the key with /connect, as on $HELP_PAGE4."
    else
        say  '    The settings file is in place. The key was not stored.'
        say  "    Start opencode and paste your key with /connect, as on $HELP_PAGE4."
    fi
    if [ -n "${PLGRID_API_KEY:-}" ] ||
        grep -qs 'PLGRID_API_KEY' "$HOME/.bashrc" "$HOME/.profile" "$HOME/.bash_profile" "$HOME/.zshrc"; then
        say '    Note: the environment variable PLGRID_API_KEY is also set for your user (part 6).'
        say '    A key stored in opencode takes precedence over it.'
    fi
    say ''
}

main "$@"
