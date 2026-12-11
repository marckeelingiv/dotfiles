#!/bin/bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIGS_DIR="${CONFIGS_DIR:-$REPO_DIR/configs}"

# These paths contain authentication, caches, conversation history, databases,
# and generated dependencies rather than portable configuration.
RSYNC_EXCLUDES=(
    --exclude='.git/'
    --exclude='node_modules/'
    --exclude='__pycache__/'
    --exclude='.cache/'
    --exclude='cache/'
    --exclude='Cache/'
    --exclude='Crashpad/'
    --exclude='CachedData/'
    --exclude='CachedConfigurations/'
    --exclude='CachedExtensionVSIXs/'
    --exclude='CachedProfilesData/'
    --exclude='Code Cache/'
    --exclude='GPUCache/'
    --exclude='DawnGraphiteCache/'
    --exclude='DawnWebGPUCache/'
    --exclude='blob_storage/'
    --exclude='logs/'
    --exclude='log/'
    --exclude='history/'
    --exclude='sessions/'
    --exclude='History/'
    --exclude='workspaceStorage/'
    --exclude='globalStorage/'
    --exclude='Local Storage/'
    --exclude='Session Storage/'
    --exclude='IndexedDB/'
    --exclude='Cookies*'
    --exclude='cookie'
    --exclude='*.cookie'
    --exclude='Singleton*'
    --exclude='Trust Tokens*'
    --exclude='Shared Dictionary/'
    --exclude='SharedStorage*'
    --exclude='DIPS*'
    --exclude='WebStorage/'
    --exclude='auth.json'
    --exclude='credentials*'
    --exclude='*credential*'
    --exclude='*token*'
    --exclude='*oauth*'
    --exclude='*secret*'
    --exclude='*api_key*'
    --exclude='*apikey*'
    --exclude='*.pem'
    --exclude='*.key'
    --exclude='*.p12'
    --exclude='*.kdbx'
    --exclude='*.sqlite*'
    --exclude='*.db*'
    --exclude='*.log'
    --exclude='*.tmp'
    --exclude='*.jsonl'
    --exclude='.tmp/'
    --exclude='tmp/'
    --exclude='1Password/'
    --exclude='Bitwarden/'
    --exclude='Signal/'
    --exclude='BraveSoftware/'
    --exclude='chromium/'
    --exclude='chromium-headless/'
    --exclude='google-chrome*/'
    --exclude='microsoft-edge*/'
    --exclude='vivaldi*/'
    --exclude='zen/'
    --exclude='Cursor/'
    --exclude='cursor/'
    --exclude='ai.opencode.desktop/'
    --exclude='VSCodium/'
    --exclude='Codex/'
    --exclude='gh/'
    --exclude='gcloud/'
    --exclude='doctl/'
    --exclude='orca/'
    --exclude='rclone/'
    --exclude='configstore/'
    --exclude='.android/avd/'
    --exclude='antigravity*/'
    --exclude='backups/'
    --exclude='Backups/'
    --exclude='backup/'
    --exclude='file-history/'
    --exclude='paste-cache/'
    --exclude='plans/'
    --exclude='projects/'
    --exclude='shell-snapshots/'
    --exclude='shell_snapshots/'
    --exclude='tasks/'
    --exclude='packages/'
    --exclude='generated_images/'
    --exclude='models_cache.json'
    --exclude='tools/'
    --exclude='*.asar'
    --exclude='*.lock'
    --exclude='*.pid'
    --exclude='*.dmp'
    --exclude='DevToolsActivePort'
    --exclude='Network Persistent State'
    --exclude='TransportSecurity'
    --exclude='Dictionaries/'
    --exclude='event-log-metadata/'
    --exclude='draftsRecover/'
    --exclude='workspace/'
    --exclude='app_storage.json'
    --exclude='machineid'
    --exclude='id'
    --exclude='installation_id'
    --exclude='google_accounts.json'
    --exclude='projects.json'
    --exclude='trust.json'
    --exclude='session.json'
    --exclude='.codex-global-state.json'
    --exclude='.codex-global-state.json.bak'
    --exclude='Preferences'
    --exclude='ambient-suggestions/'
    --exclude='tui-thread-reference-capabilities/'
    --exclude='state.json'
    --exclude='trustedFolders.json'
    --exclude='obsidian/[0-9a-f]*.json'
    --exclude='.android/studio/agent/conversations/'
    --exclude='Google/AndroidStudio*/options/recentProjects.xml'
    --exclude='*.sock'
    --exclude='*.sock.*'
    --exclude='*.keystore'
    --exclude='*.bak'
    --exclude='*.bak.*'
    --exclude='*.log.previous'
    --exclude='Local State'
)

HOME_CONFIG_DIRS=(
    .agents
    .claude
    .codex
    .gemini
    .pi
)

sync_snapshot() {
    local src="$1"
    local dest="$2"
    local extra_excludes=()

    case "$src" in
        "$HOME/.claude") extra_excludes+=(
            --exclude='plugins/'
            --exclude='stats-cache.json'
            --exclude='mcp-needs-auth-cache.json'
            --exclude='.last-cleanup'
        ) ;;
        "$HOME/.codex") extra_excludes+=(
            --exclude='plugins/'
            --exclude='app-server-control/'
            --exclude='app-server-daemon/'
            --exclude='dictation-history/'
            --exclude='ipc/'
            --exclude='node_repl/'
            --exclude='project-chatgpt-pairing/'
            --exclude='project-chatgpt-provisioning/'
            --exclude='project-metadata-locks/'
            --exclude='rollout-migrations/'
            --exclude='sqlite/'
            --exclude='thread-writer-locks/'
            --exclude='vendor_imports/'
            --exclude='visualizations/'
            --exclude='realtime-voice-continuity.json'
            --exclude='version.json'
            --exclude='.personality_migration'
            --exclude='.sandbox_migration'
        ) ;;
        "$HOME/.config") extra_excludes+=(
            --exclude='lightdash/'
            --exclude='Google/AndroidStudio*/options/other.xml'
            --exclude='Google/AndroidStudio*/options/trusted-paths.xml'
            --exclude='Google/AndroidStudio*/options/googleLoginApplicationSettings.xml'
            --exclude='Google/AndroidStudio*/options/studiobot-user-settings.xml'
            --exclude='Google/AndroidStudio*/options/studiobot-product-variants.xml'
            --exclude='Google/AndroidStudio*/options/aiPluginSettings.xml'
            --exclude='Google/AndroidStudio*/options/actionSummary.xml'
            --exclude='Google/AndroidStudio*/options/features.usage.statistics.xml'
            --exclude='Google/AndroidStudio*/options/usage.statistics.xml'
            --exclude='Google/AndroidStudio*/ssl/'
            --exclude='.android/studio/marketing/properties.json'
            --exclude='Antigravity/bin/'
            --exclude='browser-harness/runtime/'
            --exclude='browser-harness/version-cache.json'
            --exclude='browser-harness/telemetry.json'
            --exclude='herdr/session-snapshots/'
            --exclude='herdr/release-notes.json'
            --exclude='fcitx/dbus/'
            --exclude='fcitx5/conf/cached_layouts'
            --exclude='ibus/bus/'
            --exclude='opencode/service.json'
            --exclude='opencode/skill-backups/'
            --exclude='stripe/'
            --exclude='obs-studio/plugin_config/obs-websocket/'
            --exclude='obs-studio/basic/profiles/*/service.json'
            --exclude='obs-studio/profiler_data/'
            --exclude='obs-studio/plugin_config/rtmp-services/'
            --exclude='libreoffice/'
            --exclude='dconf/'
            --exclude='go/telemetry/'
            --exclude='nextjs-nodejs/'
            --exclude='prisma-nodejs/'
            --exclude='heroic/.updaterId'
            --exclude='heroic/store_cache/'
            --exclude='heroic/areweanticheatyet.json'
            --exclude='heroic/store/wine-downloader-info.json'
            --exclude='Typora/EJzaytqUWB'
            --exclude='Typora/history.data'
            --exclude='Typora/profile.data'
            --exclude='Typora/typora-dictionaries/'
        ) ;;
        "$HOME/.gemini") extra_excludes+=(
            --exclude='config/config.json'
            --exclude='config/mcp_config.json'
        ) ;;
        "$HOME/.pi") extra_excludes+=(
            --exclude='agent/pi-subagents/last-seen-version.json'
            --exclude='agent/models-store.json'
        ) ;;
    esac

    mkdir -p "$dest"
    rsync -a --delete --delete-excluded "${RSYNC_EXCLUDES[@]}" "${extra_excludes[@]}" "$src/" "$dest/"
}

sync_dir() {
    local src="$1"
    local dest="$2"
    local label="$3"
    shift 3

    if [ -d "$src" ] && [ -r "$src" ]; then
        mkdir -p "$dest"
        rsync -a --delete "$@" "$src/" "$dest/"
        echo "  synced  $label"
    else
        echo "  skipped $label (not found)"
    fi
}

copy_file() {
    local src="$1"
    local dest="$2"
    local label="$3"

    if [ -f "$src" ] && [ -r "$src" ]; then
        mkdir -p "$(dirname "$dest")"
        cp --dereference "$src" "$dest"
        echo "  synced  $label"
    else
        echo "  skipped $label (not found)"
    fi
}

backup_sqlite() {
    local src="$1"
    local dest="$2"
    local label="$3"

    if ! command -v sqlite3 >/dev/null 2>&1; then
        echo "  skipped $label (sqlite3 not installed)"
        return 0
    fi
    if [ ! -f "$src" ]; then
        echo "  skipped $label (not found)"
        return 0
    fi

    mkdir -p "$(dirname "$dest")"
    local tmp_dest
    tmp_dest="$(mktemp "${dest}.tmp.XXXXXX")"
    if sqlite3 "$src" ".backup '$tmp_dest'"; then
        mv "$tmp_dest" "$dest"
        echo "  synced  $label"
    else
        rm -f "$tmp_dest"
        echo "  failed  $label" >&2
        return 1
    fi
}

echo "Backing up portable configuration to $CONFIGS_DIR"
echo "---"

sync_snapshot "$HOME/.config" "$CONFIGS_DIR/.config"
echo "  synced  .config"

# Copy only gh/config.yml after generic .config sync (which excludes gh/ to protect hosts.yml).
copy_file "$HOME/.config/gh/config.yml" "$CONFIGS_DIR/.config/gh/config.yml" ".config/gh/config.yml"

for dir in "${HOME_CONFIG_DIRS[@]}"; do
    src="$HOME/$dir"
    dest="$CONFIGS_DIR/home/$dir"
    if [ -d "$src" ]; then
        sync_snapshot "$src" "$dest"
        echo "  synced  $dir"
    else
        echo "  skipped $dir (not found)"
    fi
done

mkdir -p "$CONFIGS_DIR/home"
# Never copy ~/.bash_profile (contains hardcoded tokens).
for rc in .zshrc .bashrc .profile .XCompose; do
    copy_file "$HOME/$rc" "$CONFIGS_DIR/home/$rc" "$rc"
done

copy_file "$HOME/.ssh/config" "$CONFIGS_DIR/home/.ssh/config" ".ssh/config"

for script in install-craft-apps.sh organize-music.sh diagnose-lutris-battlenet.sh wipe-battlenet.sh; do
    copy_file "$HOME/$script" "$CONFIGS_DIR/home/scripts/$script" "home/scripts/$script"
done

for bin in mimetype playwright-cli; do
    copy_file "$HOME/.local/bin/$bin" "$CONFIGS_DIR/local/bin/$bin" "local/bin/$bin"
done

apps_src="$HOME/.local/share/applications"
if [ -d "$apps_src" ]; then
    apps_excludes=(
        --exclude='mimeinfo.cache'
        --exclude='wine-*'
    )
    while IFS= read -r -d '' hidden_file; do
        apps_excludes+=(--exclude="/${hidden_file#"$apps_src/"}")
    done < <(grep -rlFZ --include='*.desktop' 'Hidden=true' "$apps_src" 2>/dev/null || true)
    sync_dir "$apps_src" "$CONFIGS_DIR/local/share/applications" "local/share/applications" --delete-excluded "${apps_excludes[@]}"
else
    echo "  skipped local/share/applications (not found)"
fi

# Targeted Orca backup (bots, safe settings, memory history, and consistent SQLite snapshots).
sync_dir "$HOME/.orca/bots" "$CONFIGS_DIR/orca/bots" "orca/bots"
copy_file "$HOME/.config/orca/orca-profile-index.json" "$CONFIGS_DIR/orca/config/orca-profile-index.json" "orca/config/orca-profile-index.json"
copy_file "$HOME/.config/orca/bot-look-around.json" "$CONFIGS_DIR/orca/config/bot-look-around.json" "orca/config/bot-look-around.json"
sync_dir "$HOME/.config/orca/bot-memory-history" "$CONFIGS_DIR/orca/config/bot-memory-history" "orca/config/bot-memory-history"

backup_sqlite "$HOME/.config/orca/profiles/local-default/profile-state.db" "$CONFIGS_DIR/orca/db/profile-state.db" "orca/db/profile-state.db"
backup_sqlite "$HOME/.config/orca/bot-items.sqlite" "$CONFIGS_DIR/orca/db/bot-items.sqlite" "orca/db/bot-items.sqlite"
backup_sqlite "$HOME/.config/orca/bot-work.sqlite" "$CONFIGS_DIR/orca/db/bot-work.sqlite" "orca/db/bot-work.sqlite"

# Package manifests.
mkdir -p "$CONFIGS_DIR/packages"
if command -v pacman >/dev/null 2>&1; then
    pacman -Qqen > "$CONFIGS_DIR/packages/pacman-native.txt"
    echo "  synced  packages/pacman-native.txt"
    pacman -Qqem > "$CONFIGS_DIR/packages/pacman-aur.txt" || true
    echo "  synced  packages/pacman-aur.txt"
else
    echo "  skipped packages/pacman-*.txt (pacman not found)"
fi
if command -v uv >/dev/null 2>&1; then
    uv tool list > "$CONFIGS_DIR/packages/uv-tools.txt"
    echo "  synced  packages/uv-tools.txt"
else
    echo "  skipped packages/uv-tools.txt (uv not found)"
fi

# System /etc configurations (non-fatal if missing).
for sys_entry in \
    "/etc/udev/rules.d:system/udev/rules.d" \
    "/etc/modprobe.d:system/modprobe.d" \
    "/etc/sysctl.d:system/sysctl.d"
do
    sys_src="${sys_entry%%:*}"
    sys_label="${sys_entry#*:}"
    sync_dir "$sys_src" "$CONFIGS_DIR/$sys_label" "$sys_label" --copy-links
done
copy_file "/etc/systemd/system/ollama.service" "$CONFIGS_DIR/system/systemd/ollama.service" "system/systemd/ollama.service"

echo "---"
echo "Done. Review git diff before committing:"
echo "  cd $REPO_DIR && git diff --stat"
