#!/usr/bin/env bash
# Shared helpers for scaffolders. Source it; do not execute it.
# Provides: ROOT, YEAR, DAY, DAY_PAD, TITLE, created, skipped,
#           aoc_parse_args, aoc_fetch_title, aoc_download_input, aoc_update_readme_title

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [[ -f .env ]]; then set -a; source .env; set +a; fi

AOC_UA="github.com/Delni/advent-of-code"

created() { echo "  + $1"; }
skipped() { echo "  = $1 (exists)"; }

# <script name> <year> <day>
aoc_parse_args() {
  local script="$1"
  YEAR="${2:-}"
  DAY="${3:-}"
  if [[ ! "$YEAR" =~ ^[0-9]{4}$ ]] || [[ ! "$DAY" =~ ^[0-9]{1,2}$ ]] || (( 10#$DAY < 1 || 10#$DAY > 25 )); then
    echo "Usage: $script <year> <day>" >&2
    exit 1
  fi
  DAY=$((10#$DAY))
  DAY_PAD=$(printf '%02d' "$DAY")
}

# <path suffix>; needs AOC_SESSION
aoc_fetch() {
  curl -fsS -H "Cookie: session=${AOC_SESSION}" -H "User-Agent: $AOC_UA" \
    "https://adventofcode.com/$YEAR/day/$DAY$1"
}

# Sets TITLE from <h2>--- Day 1: Secret Entrance ---</h2>, or "TBD"
aoc_fetch_title() {
  TITLE="TBD"
  if [[ -z "${AOC_SESSION:-}" ]]; then
    echo "  ! AOC_SESSION not set: title stays TBD, input not downloaded"
    return 0
  fi
  local page t
  if page=$(aoc_fetch ""); then
    t=$(printf '%s' "$page" | perl -MHTML::Entities -0ne 'print decode_entities($1) if /<h2>--- Day \d+: (.*?) ---<\/h2>/')
    if [[ -n "$t" ]]; then TITLE="$t"; fi
  else
    echo "  ! could not fetch puzzle page (day not unlocked or bad cookie)"
  fi
}

# <output path>
aoc_download_input() {
  local out="$1"
  if [[ -f "$out" ]]; then
    skipped "$out"
  elif [[ -n "${AOC_SESSION:-}" ]]; then
    mkdir -p "$(dirname "$out")"
    if aoc_fetch "/input" > "$out.tmp"; then
      mv "$out.tmp" "$out"
      created "$out ($(wc -c < "$out" | tr -d ' ') bytes)"
    else
      rm -f "$out.tmp"
      echo "  ! could not download input"
    fi
  fi
}

# <lang>; badge markdown for a language
aoc_badge() {
  case "$1" in
    kotlin) echo '![Kotlin](https://img.shields.io/badge/-Kotlin-%237F52FF?style=flat&logo=kotlin&logoColor=fff)' ;;
    dart)   echo '![Dart](https://img.shields.io/badge/-Dart-%230175C2?style=flat&logo=dart)' ;;
    *)      echo "![$1](https://img.shields.io/badge/-$1-lightgrey?style=flat)" ;;
  esac
}

# <lang> [intro text]: creates <year>/README.MD if missing, otherwise makes sure
# the language badge is on its title line. The optional intro goes before the day list.
aoc_ensure_year_readme() {
  local lang="$1" intro="${2:-}" readme="$YEAR/README.MD" badge days d
  badge="$(aoc_badge "$lang")"
  if [[ ! -f "$readme" ]]; then
    days=25
    if (( YEAR >= 2025 )); then days=12; fi
    {
      echo "# 🎄 Advent of code $YEAR $badge"
      echo
      if [[ -n "$intro" ]]; then printf '%s\n\n' "$intro"; fi
      echo "---"
      echo
      for ((d = 1; d <= days; d++)); do
        echo "  - [ ] Day $d: [TBD](https://adventofcode.com/$YEAR/day/$d)"
      done
    } > "$readme"
    created "$readme"
  elif ! head -1 "$readme" | grep -qF "${badge%%\?*}"; then
    AOC_BADGE="$badge" perl -pi -e 'if ($. == 1) { s/\s*$/ $ENV{AOC_BADGE}\n/ }' "$readme"
    echo "  ~ $readme badge added ($lang)"
  fi
}

# <lang>: adds the year to the root README, or the language badge to an existing year
aoc_ensure_root_readme() {
  local lang="$1" readme="README.MD" badge i header="|" sep="|" cells="|"
  badge="$(aoc_badge "$lang")"
  if ! grep -q "^## $YEAR " "$readme"; then
    for i in $(seq -w 1 25); do header+=" $i |"; sep+=" :-: |"; cells+="  |"; done
    AOC_SECTION="## $YEAR [$badge](./$YEAR)

$header
$sep
$cells
" perl -0pi -e 's/^(## \d{4} )/$ENV{AOC_SECTION}\n$1/m' "$readme"
    echo "  ~ $readme section $YEAR added"
  elif ! grep "^## $YEAR " "$readme" | grep -qF "${badge%%\?*}"; then
    AOC_BADGE="$badge" perl -pi -e 'if (/^## '"$YEAR"' /) { s/\]\(\.\/'"$YEAR"'\)/ $ENV{AOC_BADGE}](.\/'"$YEAR"')/ }' "$readme"
    echo "  ~ $readme badge added to $YEAR ($lang)"
  fi
}

# <lang> [intro text]
aoc_update_readmes() {
  aoc_ensure_year_readme "$@"
  aoc_ensure_root_readme "$1"
  aoc_update_readme_title
}

aoc_update_readme_title() {
  local readme="$YEAR/README.MD"
  if [[ "$TITLE" != "TBD" && -f "$readme" ]]; then
    AOC_TITLE="$TITLE" perl -pi -e 's/(Day '"$DAY"': \[)TBD(\])/$1$ENV{AOC_TITLE}$2/' "$readme"
    echo "  ~ $readme title updated"
  fi
}
