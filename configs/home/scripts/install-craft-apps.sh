#!/usr/bin/env bash

# Official x86_64 Arch packages and SHA-256 sums from storytold's GitHub releases.
set -u
set -o pipefail

if (( EUID == 0 )); then
  printf 'Run this as your regular user. The installer uses sudo when needed.\n' >&2
  exit 1
fi

if [[ $(uname -m) != x86_64 ]] || ! command -v pacman >/dev/null; then
  printf 'This installer requires x86_64 Omarchy or Arch Linux.\n' >&2
  exit 1
fi

install_app() (
  local slug=$1 version=$2 digest=$3
  local filename="$slug-$version-linux-x86_64.pkg.tar.zst"
  local workdir

  workdir=$(mktemp -d) || return 1
  trap 'rm -rf -- "$workdir"' EXIT
  cd -- "$workdir" || return 1

  curl --fail --location --silent --show-error --retry 2 --output "$filename" \
    "https://github.com/storytold/$slug/releases/download/v$version/$filename" || return 1
  printf '%s  %s\n' "$digest" "$filename" | sha256sum --check --status || {
    printf 'SHA-256 verification failed for %s.\n' "$filename" >&2
    return 1
  }

  sudo pacman -U --needed -- "$workdir/$filename" || return 1
  pacman -Q -- "ai.storyteller.$slug" >/dev/null 2>&1
)

installed=()
present=()
skipped=()
failed=()

printf 'ArtCraft installer: 17 apps from getartcraft.com/apps.\n'
printf 'Only apps you select will be downloaded. Pacman will show each transaction for confirmation.\n\n'

# Read the catalog on fd 3 so prompts and pacman can use the terminal on stdin.
while IFS='|' read -r name slug version digest <&3; do
  if pacman -Q -- "ai.storyteller.$slug" >/dev/null 2>&1; then
    printf '%s is already installed.\n' "$name"
    present+=("$name")
    continue
  fi

  while true; do
    printf 'Install %s %s? [y/N] ' "$name" "$version"
    if ! IFS= read -r answer; then
      printf '\nInput ended; stopping the installer.\n' >&2
      exit 1
    fi

    case ${answer,,} in
      y|yes)
        printf 'Downloading %s...\n' "$name"
        if install_app "$slug" "$version" "$digest"; then
          installed+=("$name")
        else
          printf '%s was not installed.\n' "$name" >&2
          failed+=("$name")
        fi
        break
        ;;
      n|no|'')
        skipped+=("$name")
        break
        ;;
      *) printf 'Please enter y or n.\n' ;;
    esac
  done
done 3<<'APPS'
PhotoCraft|photocraft|0.23.1|6f55b05a7880a6db38374ac7985730304bcc9b499dae0f18f9d2dbd6bbb8d201
VectorCraft|vectorcraft|0.24.1|8fe8af94743dce6d6129947e860341bcb76356178149b6de8b1ef30792d5c6fe
FilmCraft|filmcraft|0.20.1|bbdee1fe9e8671094e4e548d3920a808b7c7411a802d743b19158753d951d722
LightCraft|lightcraft|0.21.1|84c8ac2a29611665f7e4b1078b7b1503b0564225f4ab1285448963aa92f4fec0
PdfCraft|pdfcraft|0.22.0|865a70e73cbcc8d36b199ac466a625400ff58bba95e88879e3ed28f5e4e4c428
EffectCraft|effectcraft|0.25.1|3ad504e2ed230c50a6eaa1058026bf7805405c54bb001aead23ad3d1123278ba
AniCraft|anicraft|0.2.1|c81be3b2182b9e747feeeceeca878604600db2b6fb741bfa117029ecb9fc4aaf
DesignCraft|designcraft|0.21.1|4be739a87993ec20054e63677175f29538f8f5d537ef98bde4ddc2bdd253e1dd
FigCraft|figcraft|0.18.1|d2b37692cd25f883dac9eb363ae319dd9de350f8e4640e7c219348d0f8eca2cf
TextureCraft|texturecraft|0.6.1|e67d2c661d1e6c7c82a2a59ee9a9757bf62db998749ccd3f40a5423d895feb61
MaterialCraft|materialcraft|0.4.1|e5f68f45a6d3acb5fd7cbf91c749e350aa7264eec3601cd0cabec8c866f44f97
SoundCraft|soundcraft|0.20.1|fa629b37c70c03ed89e5e20617a049de725fc28cbb50a7f4cbcd4c3c26a3727d
WordCraft|wordcraft|0.19.1|6af586975f52a6621ac4e0a96bd2e335629c152f21a535af311a829b56261ba9
DeckCraft|deckcraft|0.19.1|081072ab8ba83c0eef63980b692f99b545d44581933c53934ec2a53d5cbe9d77
CADCraft|cadcraft|0.20.1|856959a0bbd6f589a68a6c4a17d8f7dde2984f2f443b363519fb388da10ab0ea
GridCraft|gridcraft|0.19.1|ab8f44806b81e79ead6d408bf8f9f63bb896330380ec30a71b70359edcf66d44
Craft Anything|craft-anything|0.6.1|a23b8cb648a8ba4dfb3334299f034f5889968e79fa010f2213a298d7474b02a9
APPS

printf '\nInstalled: %d | Already installed: %d | Skipped: %d | Unsuccessful: %d\n' \
  "${#installed[@]}" "${#present[@]}" "${#skipped[@]}" "${#failed[@]}"
if ((${#failed[@]})); then
  printf '  %s\n' "${failed[@]}" >&2
  exit 1
fi
