#!/bin/sh
# Prove scripts/lint.sh still bites: each mutation must make it fail.
set -eu
export LC_ALL=C

ROOT=$(CDPATH= cd -- "${1:-$(dirname -- "$0")/..}" && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT HUP INT TERM

sh "$ROOT/scripts/lint.sh" "$ROOT" >/dev/null

skill=$(find "$ROOT/skills" -mindepth 1 -maxdepth 1 -type d -exec basename {} \; | sort | head -n 1)
other=$(find "$ROOT/skills" -mindepth 1 -maxdepth 1 -type d -exec basename {} \; | sort | sed -n 2p)

for case in \
  'missing-skill:README catalog does not match' \
  'extra-file:holds something other than SKILL.md' \
  'nested-file:nested payload' \
  'symlink:holds something other than SKILL.md' \
  'yaml-colon:invalid frontmatter' \
  'long-description:invalid frontmatter' \
  'bad-invocation:invalid frontmatter' \
  'unknown-key:unknown frontmatter key' \
  'angle-bracket:invalid frontmatter' \
  'missing-yaml:needs agents/openai.yaml' \
  'bad-yaml:needs agents/openai.yaml' \
  'model-invoked:must set disable-model-invocation' \
  'no-use-only:Use only when the user' \
  'agents-extra:nested payload' \
  'blocked-role:must allow model invocation' \
  'self-name:names its own skill' \
  'sibling-name:names sibling skill' \
  'missing-handoff:needs exact delivery-coder' \
  'extra-handoff-reference:needs exact delivery-lead' \
  'wrong-handoff:needs exact delivery-worker' \
  'reworded-handoff:pass' \
  'method-name:names a thinker or method' \
  'broken-link:broken link'; do
  mutation=${case%%:*}
  expected=${case#*:}
  fixture="$TMP/$mutation"
  mkdir -p "$fixture/evals"  # AGENTS.md links to the evaluation directory.
  cp -R "$ROOT/README.md" "$ROOT/AGENTS.md" "$ROOT/skills" "$ROOT/scripts" "$fixture/"
  [ -d "$ROOT/docs" ] && cp -R "$ROOT/docs" "$fixture/"
  chmod -R u+w "$fixture"
  file="$fixture/skills/$skill/SKILL.md"

  case "$mutation" in
    missing-skill) rm -r "$fixture/skills/$skill" ;;
    extra-file) printf 'x\n' > "$fixture/skills/$skill/notes.md" ;;
    nested-file) mkdir "$fixture/skills/$skill/references" && printf 'x\n' > "$fixture/skills/$skill/references/x.md" ;;
    symlink) ln -s SKILL.md "$fixture/skills/$skill/alias.md" ;;
    yaml-colon) sed 's/^description: .*/description: Broken: YAML/' "$file" > "$file.tmp" && mv "$file.tmp" "$file" ;;
    long-description) long=$(printf '%1025s' '' | tr ' ' x) && sed "s/^description: .*/description: $long/" "$file" > "$file.tmp" && mv "$file.tmp" "$file" ;;
    bad-invocation) sed 's/^name: .*/&\
disable-model-invocation: yes/' "$file" > "$file.tmp" && mv "$file.tmp" "$file" ;;
    unknown-key) sed 's/^name: .*/&\
license: MIT/' "$file" > "$file.tmp" && mv "$file.tmp" "$file" ;;
    angle-bracket) sed 's/^description: .*/& Use for <tags>./' "$file" > "$file.tmp" && mv "$file.tmp" "$file" ;;
    missing-yaml) rm "$fixture/skills/$skill/agents/openai.yaml" ;;
    bad-yaml) printf 'policy:\n  allow_implicit_invocation: true\n' > "$fixture/skills/$skill/agents/openai.yaml" ;;
    model-invoked) grep -vx 'disable-model-invocation: true' "$file" > "$file.tmp" && mv "$file.tmp" "$file" ;;
    no-use-only) sed 's/Use only when the user/Use when the user/' "$file" > "$file.tmp" && mv "$file.tmp" "$file" ;;
    agents-extra) printf 'x\n' > "$fixture/skills/$skill/agents/notes.md" ;;
    blocked-role) f="$fixture/skills/delivery-coder/SKILL.md"
      sed '/^name: /a\
disable-model-invocation: true
' "$f" > "$f.tmp" && mv "$f.tmp" "$f" ;;
    self-name) sed "s/^description: .*/description: Use only when the user asks for $skill./" "$file" > "$file.tmp" && mv "$file.tmp" "$file" ;;
    sibling-name) printf '\nThen run %s.\n' "$other" >> "$file" ;;
    missing-handoff) f="$fixture/skills/delivery-worker/SKILL.md"
      sed '/^>/d' "$f" > "$f.tmp" && mv "$f.tmp" "$f" ;;
    extra-handoff-reference) echo 'Ask delivery-lead again.' >> "$fixture/skills/delivery-manager/SKILL.md" ;;
    wrong-handoff) f="$fixture/skills/delivery-lead/SKILL.md"
      sed '/^>/s/delivery-worker/delivery-coder/g' "$f" > "$f.tmp" && mv "$f.tmp" "$f" ;;
    reworded-handoff) f="$fixture/skills/delivery-manager/SKILL.md"
      sed '/^>/s/.*delivery-lead.*/> Load and follow delivery-lead before you begin. Report if unavailable./' "$f" > "$f.tmp" && mv "$f.tmp" "$f" ;;
    method-name) printf '\nRun a Premortem first.\n' >> "$file" ;;
    broken-link) printf '\n[gone](./missing.md)\n' >> "$fixture/README.md" ;;
  esac

  if output=$(sh "$fixture/scripts/lint.sh" "$fixture" 2>&1); then
    [ "$expected" = pass ] && continue
    echo "test-lint: mutation survived: $mutation" >&2
    exit 1
  fi
  if [ "$expected" = pass ]; then
    echo "test-lint: valid fixture rejected: $mutation: $output" >&2
    exit 1
  fi
  case "$output" in
    *"$expected"*) ;;
    *)
      echo "test-lint: $mutation failed for the wrong reason: $output" >&2
      exit 1
      ;;
  esac
done

echo "test-lint: OK (22 mutations killed, reworded handoff passed)"
