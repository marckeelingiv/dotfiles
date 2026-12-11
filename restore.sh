#!/bin/bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIGS_DIR="$REPO_DIR/configs"

RSYNC_EXCLUDES=(
    --exclude='.git/' --exclude='node_modules/' --exclude='__pycache__/'
    --exclude='.cache/' --exclude='cache/' --exclude='Cache/' --exclude='Crashpad/' --exclude='CachedData/'
    --exclude='CachedConfigurations/' --exclude='CachedExtensionVSIXs/' --exclude='CachedProfilesData/'
    --exclude='Code Cache/' --exclude='GPUCache/' --exclude='DawnGraphiteCache/' --exclude='DawnWebGPUCache/'
    --exclude='blob_storage/' --exclude='logs/' --exclude='log/' --exclude='history/' --exclude='sessions/' --exclude='History/'
    --exclude='workspaceStorage/' --exclude='globalStorage/' --exclude='Local Storage/' --exclude='Session Storage/'
    --exclude='IndexedDB/' --exclude='Cookies*' --exclude='cookie' --exclude='*.cookie' --exclude='Singleton*'
    --exclude='Trust Tokens*' --exclude='Shared Dictionary/' --exclude='SharedStorage*' --exclude='DIPS*' --exclude='WebStorage/'
    --exclude='auth.json' --exclude='credentials*'
    --exclude='*credential*' --exclude='*token*' --exclude='*oauth*' --exclude='*secret*' --exclude='*api_key*' --exclude='*apikey*'
    --exclude='*.pem' --exclude='*.key' --exclude='*.p12' --exclude='*.kdbx' --exclude='*.sqlite*'
    --exclude='*.db*' --exclude='*.log' --exclude='*.tmp' --exclude='*.jsonl' --exclude='.tmp/' --exclude='tmp/'
    --exclude='1Password/' --exclude='Bitwarden/' --exclude='Signal/' --exclude='BraveSoftware/'
    --exclude='chromium/' --exclude='chromium-headless/' --exclude='google-chrome*/'
    --exclude='microsoft-edge*/' --exclude='vivaldi*/' --exclude='zen/' --exclude='Cursor/'
    --exclude='VSCodium/' --exclude='Codex/' --exclude='gh/' --exclude='gcloud/' --exclude='doctl/'
    --exclude='configstore/' --exclude='antigravity*/' --exclude='backups/' --exclude='backup/' --exclude='file-history/'
    --exclude='.android/avd/'
    --exclude='paste-cache/' --exclude='plans/' --exclude='projects/' --exclude='shell-snapshots/' --exclude='shell_snapshots/'
    --exclude='tasks/' --exclude='packages/' --exclude='generated_images/' --exclude='models_cache.json'
    --exclude='tools/' --exclude='*.asar' --exclude='*.lock' --exclude='*.pid' --exclude='*.dmp'
    --exclude='DevToolsActivePort' --exclude='Network Persistent State' --exclude='TransportSecurity'
    --exclude='Dictionaries/' --exclude='event-log-metadata/' --exclude='draftsRecover/'
    --exclude='workspace/' --exclude='app_storage.json' --exclude='machineid' --exclude='id'
    --exclude='installation_id' --exclude='google_accounts.json' --exclude='projects.json'
    --exclude='trust.json' --exclude='session.json' --exclude='.codex-global-state.json'
    --exclude='.codex-global-state.json.bak'
    --exclude='Preferences' --exclude='ambient-suggestions/'
    --exclude='tui-thread-reference-capabilities/' --exclude='state.json'
    --exclude='trustedFolders.json' --exclude='obsidian/[0-9a-f]*.json'
    --exclude='.android/studio/agent/conversations/'
    --exclude='Google/AndroidStudio*/options/recentProjects.xml'
    --exclude='*.sock' --exclude='*.sock.*' --exclude='*.keystore'
    --exclude='*.bak' --exclude='*.bak.*' --exclude='*.log.previous'
    --exclude='orca/' --exclude='rclone/' --exclude='cursor/' --exclude='ai.opencode.desktop/' --exclude='Backups/' --exclude='Local State'
    --exclude='obs-studio/plugin_config/obs-websocket/' --exclude='obs-studio/basic/profiles/*/service.json'
    --exclude='obs-studio/profiler_data/' --exclude='obs-studio/plugin_config/rtmp-services/'
    --exclude='libreoffice/' --exclude='dconf/' --exclude='go/telemetry/' --exclude='browser-harness/telemetry.json'
    --exclude='nextjs-nodejs/' --exclude='prisma-nodejs/' --exclude='heroic/.updaterId' --exclude='heroic/store_cache/'
    --exclude='heroic/areweanticheatyet.json' --exclude='heroic/store/wine-downloader-info.json'
    --exclude='Typora/EJzaytqUWB' --exclude='Typora/history.data' --exclude='Typora/profile.data'
    --exclude='Typora/typora-dictionaries/' --exclude='fcitx5/conf/cached_layouts'
    --exclude='Google/AndroidStudio*/options/googleLoginApplicationSettings.xml'
    --exclude='Google/AndroidStudio*/options/studiobot-user-settings.xml'
    --exclude='Google/AndroidStudio*/options/studiobot-product-variants.xml'
    --exclude='Google/AndroidStudio*/options/aiPluginSettings.xml'
    --exclude='Google/AndroidStudio*/options/actionSummary.xml'
    --exclude='Google/AndroidStudio*/options/features.usage.statistics.xml'
    --exclude='Google/AndroidStudio*/options/usage.statistics.xml'
    --exclude='.android/studio/marketing/properties.json'
)

HOME_CONFIG_DIRS=(.agents .claude .codex .gemini .pi)

restore_snapshot() {
    local src="$1"
    local dest="$2"
    local extra_excludes=()

    case "$dest" in
        "$HOME/.claude") extra_excludes+=(--exclude='plugins/' --exclude='stats-cache.json' --exclude='mcp-needs-auth-cache.json' --exclude='.last-cleanup') ;;
        "$HOME/.codex") extra_excludes+=(
            --exclude='plugins/'
            --exclude='version.json' --exclude='.personality_migration' --exclude='.sandbox_migration'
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
        ) ;;
        "$HOME/.config") extra_excludes+=(
            --exclude='lightdash/'
            --exclude='Google/AndroidStudio*/options/other.xml'
            --exclude='Google/AndroidStudio*/options/trusted-paths.xml'
            --exclude='Google/AndroidStudio*/ssl/'
            --exclude='Antigravity/Local State'
            --exclude='Antigravity/bin/'
            --exclude='browser-harness/runtime/'
            --exclude='browser-harness/version-cache.json'
            --exclude='herdr/session-snapshots/'
            --exclude='herdr/release-notes.json'
            --exclude='fcitx/dbus/'
            --exclude='ibus/bus/'
            --exclude='opencode/service.json'
            --exclude='opencode/skill-backups/'
            --exclude='stripe/'
        ) ;;
        "$HOME/.gemini") extra_excludes+=(--exclude='config/config.json' --exclude='config/mcp_config.json') ;;
        "$HOME/.pi") extra_excludes+=(--exclude='agent/pi-subagents/last-seen-version.json' --exclude='agent/models-store.json') ;;
    esac

    mkdir -p "$dest"
    # Do not delete destination-only files, including credentials and app state.
    rsync -a "${RSYNC_EXCLUDES[@]}" "${extra_excludes[@]}" "$src/" "$dest/"
}

if [ ! -d "$CONFIGS_DIR" ]; then
    echo "Error: $CONFIGS_DIR not found. Are you running from the repo root?"
    exit 1
fi

echo "Restoring portable configuration from $CONFIGS_DIR"
echo "---"

if [ -d "$CONFIGS_DIR/.config" ]; then
    restore_snapshot "$CONFIGS_DIR/.config" "$HOME/.config"
    echo "  restored .config"
fi

for dir in "${HOME_CONFIG_DIRS[@]}"; do
    src="$CONFIGS_DIR/home/$dir"
    if [ -d "$src" ]; then
        restore_snapshot "$src" "$HOME/$dir"
        echo "  restored $dir"
    fi
done

for rc in .zshrc .bashrc .profile .XCompose; do
    src="$CONFIGS_DIR/home/$rc"
    if [ -f "$src" ]; then
        cp "$src" "$HOME/$rc"
        echo "  restored $rc"
    fi
done

SYSTEM_UDEV_SRC="$CONFIGS_DIR/system/udev/rules.d"
SYSTEM_UDEV_DEST="/etc/udev/rules.d"

if [ -d "$SYSTEM_UDEV_SRC" ] && [ "$(ls -A "$SYSTEM_UDEV_SRC")" ]; then
    echo "Restoring system udev rules to $SYSTEM_UDEV_DEST (requires sudo)..."
    sudo mkdir -p "$SYSTEM_UDEV_DEST"
    sudo rsync -a "$SYSTEM_UDEV_SRC/" "$SYSTEM_UDEV_DEST/"
    sudo udevadm control --reload-rules
    sudo udevadm trigger
    echo "  restored system/udev/rules.d"
fi


# Restore selected files excluded from the general snapshots.
if [ -f "$CONFIGS_DIR/home/.ssh/config" ]; then
    mkdir -p "$HOME/.ssh"
    chmod 700 "$HOME/.ssh"
    cp "$CONFIGS_DIR/home/.ssh/config" "$HOME/.ssh/config"
    chmod 600 "$HOME/.ssh/config"
fi
if [ -f "$CONFIGS_DIR/.config/gh/config.yml" ]; then
    mkdir -p "$HOME/.config/gh"
    cp "$CONFIGS_DIR/.config/gh/config.yml" "$HOME/.config/gh/config.yml"
fi
for dir in applications bin; do
    if [ "$dir" = applications ]; then
        src="$CONFIGS_DIR/local/share/applications"
        dest="$HOME/.local/share/applications"
    else
        src="$CONFIGS_DIR/local/bin"
        dest="$HOME/.local/bin"
    fi
    if [ -d "$src" ]; then
        mkdir -p "$dest"
        rsync -a "$src/" "$dest/"
    fi
done
if [ -d "$CONFIGS_DIR/home/scripts" ]; then
    rsync -a "$CONFIGS_DIR/home/scripts/" "$HOME/"
fi
if [ -d "$CONFIGS_DIR/packages" ]; then
    echo "Saved package lists: $CONFIGS_DIR/packages/{pacman-native.txt,pacman-aur.txt,uv-tools.txt}"
fi

if [ -d "$CONFIGS_DIR/orca/bots" ]; then
    mkdir -p "$HOME/.orca/bots"
    rsync -a "$CONFIGS_DIR/orca/bots/" "$HOME/.orca/bots/"
fi
for file in orca-profile-index.json bot-look-around.json; do
    if [ -f "$CONFIGS_DIR/orca/config/$file" ]; then
        mkdir -p "$HOME/.config/orca"
        cp "$CONFIGS_DIR/orca/config/$file" "$HOME/.config/orca/$file"
    fi
done
if [ -d "$CONFIGS_DIR/orca/config/bot-memory-history" ]; then
    mkdir -p "$HOME/.config/orca/bot-memory-history"
    rsync -a "$CONFIGS_DIR/orca/config/bot-memory-history/" "$HOME/.config/orca/bot-memory-history/"
fi
if [ -d "$CONFIGS_DIR/orca/db" ]; then
    if pgrep -f '[o]rca' >/dev/null; then
        echo "Warning: Orca is running; skipping database restore. Close Orca and re-run restore.sh." >&2
    else
        for file in profile-state.db bot-items.sqlite bot-work.sqlite; do
            src="$CONFIGS_DIR/orca/db/$file"
            if [ -f "$src" ]; then
                if [ "$file" = profile-state.db ]; then
                    dest="$HOME/.config/orca/profiles/local-default/$file"
                else
                    dest="$HOME/.config/orca/$file"
                fi
                mkdir -p "$(dirname "$dest")"
                rm -f "$dest-wal" "$dest-shm"
                cp "$src" "$dest"
            fi
        done
    fi
fi

for dir in modprobe.d sysctl.d; do
    src="$CONFIGS_DIR/system/$dir"
    if [ -d "$src" ]; then
        echo "Restoring system $dir (requires sudo)..."
        sudo mkdir -p "/etc/$dir"
        sudo rsync -a "$src/" "/etc/$dir/"
    fi
done
if [ -f "$CONFIGS_DIR/system/systemd/ollama.service" ]; then
    sudo mkdir -p /etc/systemd/system
    sudo cp "$CONFIGS_DIR/system/systemd/ollama.service" /etc/systemd/system/ollama.service
    echo "Restored ollama.service; run sudo systemctl daemon-reload."
fi

echo "---"
echo "Done. Re-authenticate services whose credentials were intentionally excluded."
