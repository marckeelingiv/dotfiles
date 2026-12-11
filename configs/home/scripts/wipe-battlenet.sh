#!/usr/bin/env bash
set -euo pipefail

LUTRIS_GAMES_DIR="$HOME/.local/share/lutris/games"
LUTRIS_DB="$HOME/.local/share/lutris/pga.db"
LUTRIS_CACHE="$HOME/.cache/lutris"
GAMES_DIR="$HOME/Games"

echo "=== Step 1: Closing Lutris and killing all wine/Battle.net processes ==="
lutris --quit 2>/dev/null || true
sleep 1
pkill -f "lutris" 2>/dev/null || true
pkill -f "umu-run" 2>/dev/null || true
pkill -f "umu-shim" 2>/dev/null || true
pkill -f "umu.exe" 2>/dev/null || true
pkill -f "wineserver" 2>/dev/null || true
pkill -f "winedevice.exe" 2>/dev/null || true
pkill -f "Battle.net" 2>/dev/null || true
pkill -f "Agent.exe" 2>/dev/null || true
pkill -f "xalia.exe" 2>/dev/null || true
pkill -f "pressure-vessel" 2>/dev/null || true
sleep 2
pkill -9 -f "wine" 2>/dev/null || true
pkill -9 -f "pressure-vessel" 2>/dev/null || true
sleep 1
echo "Done."

echo "=== Step 2: Removing wine prefix and all Battle.net/SC2 game files ==="
rm -rf "$GAMES_DIR"
echo "  Removed: $GAMES_DIR"
echo "Done."

echo "=== Step 3: Removing Lutris game configs ==="
rm -f "$LUTRIS_GAMES_DIR"/battlenet-standard-*.yml
rm -f "$LUTRIS_GAMES_DIR"/starcraft-ii-battlenet-*.yml
echo "  Removed: game config yml files"
echo "Done."

echo "=== Step 4: Removing games from Lutris database ==="
sqlite3 "$LUTRIS_DB" "DELETE FROM games WHERE slug IN ('battlenet', 'starcraft-ii');" 2>/dev/null || true
echo "  Removed: database entries"
echo "Done."

echo "=== Step 5: Clearing Lutris caches ==="
rm -rf "$LUTRIS_CACHE"
echo "  Removed: $LUTRIS_CACHE"
echo "Done."

echo "=== Step 6: Removing old fix scripts ==="
rm -f "$HOME/fix-battlenet.sh"
echo "  Removed: ~/fix-battlenet.sh"
echo "Done."

echo ""
echo "================================================================"
echo "  Everything is wiped clean. To reinstall:"
echo ""
echo "  1. Open Lutris"
echo "  2. Click the + (Add Game) button"
echo "  3. Search 'Battle.net' and install using the Lutris"
echo "     community installer"
echo "  4. Use wine-ge-8-26-x86_64 as the runner (NOT GE-Proton)"
echo "  5. After Battle.net is installed and working, install"
echo "     StarCraft II from within the Battle.net launcher"
echo ""
echo "  Tip: In Lutris, set the Wine version BEFORE installing:"
echo "  Configure -> Runner options -> Wine version -> wine-ge-8-26-x86_64"
echo "================================================================"
