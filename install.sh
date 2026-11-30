#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target_host="codex"
config_dir=""
skill_dir=""
guidance_name=""
with_specialists=false
specialists_source=""

# Explicit destinations also allow verification without touching live configuration.
while [[ $# -gt 0 ]]; do
  case "$1" in
    -h|--help)
      echo "Usage: ./install.sh [--target codex|antigravity|--antigravity] [--with-specialists]"
      echo "  --config-dir DIR --skill-dir DIR --guidance-name FILE: explicit core destinations"
      echo "  --skill-dir sets the dev-flow path; UI skills are installed alongside it."
      echo "  --specialists-source DIR: use a Git checkout at the locked upstream commit"
      exit 0
      ;;
    --with-specialists)
      with_specialists=true
      shift
      ;;
    --antigravity)
      target_host="antigravity"
      shift
      ;;
    --target)
      if [[ $# -lt 2 || -z "$2" || "$2" == --* ]]; then
        echo "Missing value for $1" >&2
        exit 1
      fi
      case "$2" in
        codex|antigravity) target_host="$2" ;;
        *) echo "Unsupported target: $2 (expected codex or antigravity)" >&2; exit 1 ;;
      esac
      shift 2
      ;;
    --config-dir|--skill-dir|--guidance-name|--specialists-source)
      if [[ $# -lt 2 || -z "$2" || "$2" == --* ]]; then
        echo "Missing destination for $1" >&2
        exit 1
      fi
      case "$1" in
        --config-dir) config_dir="$2" ;;
        --skill-dir) skill_dir="$2" ;;
        --guidance-name) guidance_name="$2" ;;
        --specialists-source) specialists_source="$2" ;;
      esac
      shift 2
      ;;
    *) echo "Unknown option: $1" >&2; exit 1 ;;
  esac
done

if [[ -n "$specialists_source" && "$with_specialists" != true ]]; then
  echo "--specialists-source requires --with-specialists" >&2
  exit 1
fi
if ! command -v python3 >/dev/null 2>&1; then
  echo "Python 3.9+ is required for installation verification." >&2
  exit 1
fi
if ! python3 -c 'import sys; sys.exit(sys.version_info < (3, 9))'; then
  echo "Python 3.9+ is required." >&2
  exit 1
fi

if [[ "$target_host" == "antigravity" ]]; then
  config_dir="${config_dir:-${GEMINI_CONFIG_DIR:-$HOME/.gemini/config}}"
  skill_dir="${skill_dir:-$config_dir/skills/dev-flow}"
  guidance_name="${guidance_name:-GEMINI.md}"
  host_label="Google Antigravity"
else
  config_dir="${config_dir:-${CODEX_HOME:-$HOME/.codex}}"
  skill_dir="${skill_dir:-$HOME/.agents/skills/dev-flow}"
  guidance_name="${guidance_name:-AGENTS.md}"
  host_label="Codex"
fi

case "$guidance_name" in
  */*|..|.)
    echo "Guidance name must be a filename, not a path: $guidance_name" >&2
    exit 1
    ;;
esac

skills_parent="$(dirname "$skill_dir")"
core_names=(dev-flow product-ui-ux frontend-design)
core_dirs=("$skill_dir" "$skills_parent/product-ui-ux" "$skills_parent/frontend-design")
case "$(basename "$skill_dir")" in
  .|..|/|product-ui-ux|frontend-design)
    echo "The dev-flow destination must be distinct from companion UI skills: $skill_dir" >&2
    exit 1
    ;;
esac

for required in config/AGENTS.md scripts/doctor.py scripts/specialists.py config/specialists.lock.json; do
  if [[ ! -f "$repo_dir/$required" ]]; then
    echo "Missing $required" >&2
    exit 1
  fi
done

backup_skills=false
for index in "${!core_names[@]}"; do
  name="${core_names[$index]}"
  source_dir="$repo_dir/skills/$name"
  destination="${core_dirs[$index]}"
  if [[ ! -f "$source_dir/SKILL.md" ]]; then
    echo "Missing $source_dir/SKILL.md" >&2
    exit 1
  fi
  if [[ -L "$destination" || ( -e "$destination" && ! -d "$destination" ) ]]; then
    echo "Skill destination must be a regular directory: $destination" >&2
    exit 1
  fi
  replace_skill[$index]=true
  if [[ -d "$destination" ]]; then
    skill_link="$(find "$destination" -type l -print -quit)"
    if [[ -z "$skill_link" ]] && diff -qr -x .DS_Store "$source_dir" "$destination" >/dev/null; then
      replace_skill[$index]=false
    else
      backup_skills=true
    fi
  fi
done

mkdir -p "$config_dir" "$skills_parent"

guidance_path="$config_dir/$guidance_name"
legacy_rule="$config_dir/rules/AGENTS.md"
archive_legacy=false
expected_guidance="$guidance_path"
if [[ ! -e "$guidance_path" && ! -L "$guidance_path" ]]; then
  expected_guidance="$repo_dir/config/AGENTS.md"
fi
if [[ "$target_host" == "antigravity" && -f "$legacy_rule" && ! -L "$legacy_rule" ]] && cmp -s "$legacy_rule" "$expected_guidance"; then
  archive_legacy=true
fi

backup_dir=""
if [[ "$archive_legacy" == true || "$backup_skills" == true ]]; then
  mkdir -p "$config_dir/backups"
  backup_dir="$(mktemp -d "$config_dir/backups/dev-flow-$(date +%Y%m%d-%H%M%S)-XXXXXX")"
  if [[ -f "$guidance_path" ]]; then
    cp "$guidance_path" "$backup_dir/$guidance_name"
  fi
fi

# Never overwrite machine-specific guidance. A differing template is a proposal.
if [[ ! -e "$guidance_path" && ! -L "$guidance_path" ]]; then
  install -m 0644 "$repo_dir/config/AGENTS.md" "$guidance_path"
  echo "Installed global guidance: $guidance_path"
elif cmp -s "$repo_dir/config/AGENTS.md" "$guidance_path"; then
  echo "Global guidance already matches the template."
else
  proposal="$(mktemp "$config_dir/${guidance_name}.proposed-XXXXXX")"
  install -m 0644 "$repo_dir/config/AGENTS.md" "$proposal"
  echo "Preserved existing global guidance. Review and merge: $proposal"
fi

if [[ "$archive_legacy" == true ]]; then
  mv "$legacy_rule" "$backup_dir/antigravity-rules-AGENTS.md"
  echo "Archived duplicate Antigravity rule: $backup_dir/antigravity-rules-AGENTS.md"
fi

for index in "${!core_names[@]}"; do
  name="${core_names[$index]}"
  destination="${core_dirs[$index]}"
  if [[ "${replace_skill[$index]}" == false ]]; then
    echo "Skill already matches: $destination"
    continue
  fi

  stage="$(mktemp -d "$skills_parent/.$name-stage-XXXXXX")"
  trap 'rm -rf "$stage"' EXIT
  cp -R "$repo_dir/skills/$name/." "$stage/"
  if [[ -d "$destination" ]]; then
    mv "$destination" "$backup_dir/$name"
  fi
  if ! mv "$stage" "$destination"; then
    if [[ -n "$backup_dir" && -d "$backup_dir/$name" ]]; then
      mv "$backup_dir/$name" "$destination"
    fi
    exit 1
  fi
  trap - EXIT
  test -f "$destination/SKILL.md"
  echo "Installed $name: $destination"
done

if [[ -n "$backup_dir" ]]; then
  echo "Existing configuration backed up to: $backup_dir"
fi

if [[ "$with_specialists" == true ]]; then
  specialist_args=(--target "$target_host" --config-dir "$config_dir")
  if [[ -n "$specialists_source" ]]; then
    specialist_args+=(--source-dir "$specialists_source")
  fi
  python3 "$repo_dir/scripts/specialists.py" "${specialist_args[@]}"
fi
echo "Verify with: python3 \"$repo_dir/scripts/doctor.py\" --target $target_host --config-dir \"$config_dir\" --skill-dir \"$skill_dir\""
echo "Restart $host_label and open a new chat to load the configuration."
