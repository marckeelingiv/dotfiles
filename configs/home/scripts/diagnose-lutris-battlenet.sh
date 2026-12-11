#!/usr/bin/env bash
set -u

OUT="$HOME/lutris-battlenet-diagnosis.txt"

{
  echo "=== Lutris Battle.net / StarCraft II Diagnosis ==="
  echo "Date: $(date)"
  echo "User: $(whoami)"
  echo "Home: $HOME"
  echo

  echo "=== System ==="
  uname -a
  echo

  echo "=== OS Release ==="
  cat /etc/os-release 2>/dev/null || true
  echo

  echo "=== Important Commands ==="
  for cmd in wine wineboot winecfg winetricks lutris vulkaninfo glxinfo lspci pacman; do
    echo "--- $cmd ---"
    command -v "$cmd" || echo "NOT FOUND"
  done
  echo

  echo "=== Package Versions ==="
  pacman -Q wine wine-staging winetricks lutris vulkan-tools vulkan-icd-loader lib32-vulkan-icd-loader nvidia-utils lib32-nvidia-utils vulkan-radeon lib32-vulkan-radeon 2>&1 || true
  echo

  echo "=== Wine Version ==="
  wine --version 2>&1 || true
  echo

  echo "=== Lutris Version ==="
  lutris --version 2>&1 || true
  echo

  echo "=== Vulkan Summary ==="
  vulkaninfo --summary 2>&1 || true
  echo

  echo "=== GPU Hardware ==="
  lspci -nnk | grep -A4 -E 'VGA|3D|Display' 2>&1 || true
  echo

  echo "=== Lutris Runtime UMU ==="
  ls -lah "$HOME/.local/share/lutris/runtime/umu" 2>&1 || true
  echo

  echo "=== Lutris Wine Runners ==="
  find "$HOME/.local/share/lutris/runners/wine" -maxdepth 2 -type f -o -type l 2>/dev/null | sort || true
  echo

  echo "=== Existing Battle.net Prefix Path ==="
  PREFIX="$HOME/Games/battlenet"
  echo "PREFIX=$PREFIX"
  ls -lah "$PREFIX" 2>&1 || true
  echo

  echo "=== Prefix Registry Files ==="
  ls -lah "$PREFIX"/*.reg 2>&1 || true
  echo

  echo "=== Prefix drive_c ==="
  ls -lah "$PREFIX/drive_c" 2>&1 || true
  echo

  echo "=== Battle.net Executable Search ==="
  find "$PREFIX" -iname '*Battle*.exe' -o -iname '*Launcher*.exe' 2>/dev/null | sort || true
  echo

  echo "=== Lutris Game Configs Mentioning battlenet/starcraft ==="
  grep -RilE 'battlenet|battle.net|starcraft|starcraft ii' "$HOME/.config/lutris" "$HOME/.local/share/lutris" 2>/dev/null || true
  echo

  echo "=== Lutris Config Snippets ==="
  for f in $(grep -RilE 'battlenet|battle.net|starcraft|starcraft ii' "$HOME/.config/lutris" "$HOME/.local/share/lutris" 2>/dev/null | head -20); do
    echo "--- FILE: $f ---"
    sed -n '1,220p' "$f" 2>/dev/null || true
    echo
  done
  echo

  echo "=== Recent Lutris Logs ==="
  find "$HOME/.cache/lutris" "$HOME/.local/share/lutris" -type f \( -iname '*.log' -o -iname '*lutris*' \) 2>/dev/null | sort | tail -20 || true
  echo

  echo "=== Test: create a clean Wine prefix manually ==="
  TEST_PREFIX="$HOME/Games/_wine_prefix_test_battlenet"
  rm -rf "$TEST_PREFIX"
  mkdir -p "$TEST_PREFIX"
  echo "Running: WINEPREFIX=$TEST_PREFIX WINEARCH=win64 wineboot -u"
  WINEPREFIX="$TEST_PREFIX" WINEARCH=win64 wineboot -u 2>&1
  WINEBOOT_EXIT=$?
  echo "wineboot exit code: $WINEBOOT_EXIT"
  echo

  echo "=== Test Prefix Contents ==="
  ls -lah "$TEST_PREFIX" 2>&1 || true
  echo

  echo "=== Test Prefix Registry Files ==="
  ls -lah "$TEST_PREFIX"/*.reg 2>&1 || true
  echo

  echo "=== Test Prefix drive_c ==="
  ls -lah "$TEST_PREFIX/drive_c" 2>&1 || true
  echo

  echo "=== Cleanup Test Prefix ==="
  rm -rf "$TEST_PREFIX"
  echo "Removed $TEST_PREFIX"
  echo

  echo "=== Binfmt Status ==="
  systemctl status systemd-binfmt --no-pager 2>&1 || true
  echo

  echo "=== Environment Variables Relevant to Wine/Lutris ==="
  env | sort | grep -Ei 'wine|lutris|vulkan|dxvk|nvidia|mesa|prime|gpu|umu' || true
  echo

  echo "=== Diagnosis Complete ==="
} > "$OUT" 2>&1

echo "Wrote diagnosis to: $OUT"
