#!/usr/bin/env bash
# The rules that every skill test case must follow, shared by skill-test.sh, which runs the cases, and
# check-skill-tests.sh, which checks that a change ran them. Source this file; it runs nothing itself.
# Reads no environment variables.

# prompt_names_skill PROMPT_FILE SKILL: succeeds when the prompt names the skill. A typical prompt never
# does. Single-word names need a skill-shaped mention.
prompt_names_skill() {
  local text name spaced
  text="$(tr '[:upper:]' '[:lower:]' <"$1")"
  name="$2"
  spaced="${name//-/ }"
  if [[ "$name" == *-* ]]; then
    [[ "$text" == *"$name"* || "$text" == *"$spaced"* ]]
  else
    grep -Eq "(skill:|/|\`)$name\b|\b$name skill|skill $name\b" <<<"$text"
  fi
}

# grader_problem CASE_DIR: prints what is wrong with the graders of a case and fails, or succeeds quietly.
# Graders are code graders only: each has a type: line, and none is model-judged.
grader_problem() {
  local f
  [[ -d "$1/graders" ]] || { echo "$1 has no graders/"; return 1; }
  for f in "$1"/graders/*.md; do
    [[ -f "$f" ]] || { echo "$1/graders has no .md grader"; return 1; }
    grep -Eq '^type:[[:space:]]*[a-z_]+' "$f" || { echo "$f has no type: line, so it is a model-judged grader"; return 1; }
    ! grep -Eq '^type:[[:space:]]*(llm|baseline)' "$f" || { echo "$f is a model-judged grader; use code graders only"; return 1; }
  done
  return 0
}
