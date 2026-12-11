#!/usr/bin/env bash
set -euo pipefail

source_dir="/home/marc/Music"
backup_parent="/home/marc"

case "${1:-}" in
    "")      apply=false ;;
    --apply) apply=true ;;
    *) printf 'Usage: %s [--apply]\n' "$0" >&2; exit 1 ;;
esac

# Each line is: existing name | new relative path.
# Frozen and Star Wars are provisionally classified as stories.
moves=(
    '101 dalmations.wav|01 Stories/101 Dalmatians/101 dalmations.wav'
    'Cars.wav|01 Stories/Cars/Cars.wav'
    'Coco.wav|01 Stories/Coco/Coco.wav'
    'Duck Tails.wav|01 Stories/Duck Tails/Duck Tails.wav'
    'Frozen|01 Stories/Frozen'
    'Inside Out.wav|01 Stories/Inside Out/Inside Out.wav'
    'Lion Guard (Power of the Roar).wav|01 Stories/Lion Guard/Lion Guard (Power of the Roar).wav'
    "Mickey's Christmas Carol.wav|01 Stories/Mickey's Christmas Carol/Mickey's Christmas Carol.wav"
    'Moana.wav|01 Stories/Moana/Moana.wav'
    'Monsters Inc.wav|01 Stories/Monsters Inc/Monsters Inc.wav'
    'Nemo|01 Stories/Nemo'
    'Pocahontas.wav|01 Stories/Pocahontas/Pocahontas.wav'
    'Princess Stories.wav|01 Stories/Princess Stories/Princess Stories.wav'
    'Sleeping Beauty.wav|01 Stories/Sleeping Beauty/Sleeping Beauty.wav'
    'Star Wars|01 Stories/Star Wars'
    'Toy Story|01 Stories/Toy Story'
    'A New Day|02 Music/A New Day'
    'Barenaked Ladies|02 Music/Barenaked Ladies'
    'Celine Dion, etc|02 Music/Celine Dion, etc'
    'ColdPlay|02 Music/ColdPlay'
    'GooGoo Dolls|02 Music/GooGoo Dolls'
    'Mika1|02 Music/Mika1'
    'Mika2|02 Music/Mika2'
    'My Romantic Favorites - David Glen Hatch|02 Music/My Romantic Favorites - David Glen Hatch'
    'Piano|02 Music/Piano'
    'Rainforest Music|02 Music/Rainforest Music'
    'The Sun and The Moon|02 Music/The Sun and The Moon'
    'Train|02 Music/Train'
    'Disney Music|03 Kids Music/Disney Music'
    'Fathers Lullaby|03 Kids Music/Fathers Lullaby'
    'Get Ready For School|03 Kids Music/Get Ready For School'
)

[[ -d "$source_dir" ]] || {
    printf 'Missing source directory: %s\n' "$source_dir" >&2
    exit 1
}

# Check the entire plan before creating a backup or moving anything.
for entry in "${moves[@]}"; do
    old="${entry%%|*}"
    new="${entry#*|}"

    if [[ ! -e "$source_dir/$old" ]]; then
        printf 'Missing source: %s\n' "$source_dir/$old" >&2
        exit 1
    fi

    if [[ -e "$source_dir/$new" || -L "$source_dir/$new" ]]; then
        printf 'Destination already exists: %s\n' "$source_dir/$new" >&2
        exit 1
    fi

    printf '%s\n  -> %s\n' "$old" "$new"
done

if [[ "$apply" == false ]]; then
    printf '\nPreview only. Run with --apply to back up and organize.\n'
    exit 0
fi

printf '\nKeep music files unchanged while this script runs.\n'
read -r -p 'Create backup and apply these moves? Type YES: ' answer
[[ "$answer" == YES ]] || exit 0

# Unique backup directory outside the source tree.
backup_dir="$(mktemp -d \
    "$backup_parent/Music-backup-$(date +%Y%m%d-%H%M%S)-XXXXXX")"

printf '\nBacking up to: %s\n' "$backup_dir"
cp -a -- "$source_dir" "$backup_dir/Music"

# Compare names and file contents. Any error stops before the moves.
printf 'Verifying backup (this reads the whole collection twice)...\n'
diff -r -- "$source_dir" "$backup_dir/Music"

printf 'Backup verified. Organizing...\n'
for entry in "${moves[@]}"; do
    old="${entry%%|*}"
    new="${entry#*|}"

    mkdir -p -- "$(dirname -- "$source_dir/$new")"
    # GNU mv: refuse overwrites and treat destination as an exact path.
    mv -T --no-clobber -- "$source_dir/$old" "$source_dir/$new"

    if [[ -e "$source_dir/$old" || -L "$source_dir/$old" ]]; then
        printf 'Move did not complete: %s\n' "$old" >&2
        exit 1
    fi
done

printf '\nOrganization complete.\nBackup retained at: %s\n' "$backup_dir"
