#!/bin/bash
# Harbor verifier for an RL spreadsheet task (runs in its own container; the agent's /app arrives
# as an artifact). Recalculates the final workbook, runs our grader unchanged, writes the reward:
#   /logs/verifier/reward.json  {"reward": 1|0 (our pass gates), "score": 0-100, and each component}
#   /logs/verifier/grade/       the grader's report.md, score.json, mapping.json
#   /logs/verifier/recalc.log   the grading recalculation; graded/ the workbook as graded
set -uo pipefail
out=/logs/verifier
mkdir -p "$out"
field() { python3 -c "import json,sys; print(json.load(open('/tests/grade-task.json'))[sys.argv[1]])" "$1"; }
task=$(field task) workbook=$(field workbook)
fail() { echo "VERIFIER: $1" >&2; echo "$1" > "$out/error.txt"; echo '{"reward": 0, "score": 0}' > "$out/reward.json"; exit 0; }

[ -f "/app/$workbook" ] || fail "no workbook at /app/$workbook"
run=/tmp/rl-run/$task/run
rm -rf "$run" && mkdir -p "$run"
cp "/app/$workbook" "$run/"
[ -f /app/answer.json ] && cp /app/answer.json "$run/"
# The agent's final message, for the judge: taken from the agent's own logs (task.toml hands this
# container /logs/agent), never asked of the agent. Which log was used is kept beside the grade.
python3 /tests/reward.py transcript /app/final-message.md /logs/agent "$run/transcript.jsonl" > "$out/final-message-source.txt"

# (c) Recalculate before scoring, with the same engine, switch and seed rule as in the agent's
# container (the seed: the workbook's own last values).
python3 -c "import json; json.dump({'circBreak': json.load(open('/tests/grade-task.json'))['circBreak']}, open('/tmp/rl-recalc.json','w'))"
cp "$run/$workbook" /tmp/rl-seed.xlsx
start=$(date +%s)
if RL_RECALC_CONFIG=/tmp/rl-recalc.json RL_RECALC_STATE=/tmp/rl-recalc-state python3 -m rl_recalc recalc "$run/$workbook" --seed /tmp/rl-seed.xlsx 2> "$out/recalc.err"; then
  echo "recalc ok $(( $(date +%s) - start ))s" > "$out/recalc.log"
else
  echo "recalc FAILED $(( $(date +%s) - start ))s: $(cat "$out/recalc.err")" > "$out/recalc.log"
  echo "VERIFIER: grading the workbook as the agent left it" >&2
fi

# Keep what is graded (the recalculated workbook and the judge's transcript) with the verifier logs.
mkdir -p "$out/graded" && cp -r "$run/." "$out/graded/"

# The grader's model steps: an API key if given, else a Claude Code OAuth token.
for v in ANTHROPIC_API_KEY CLAUDE_CODE_OAUTH_TOKEN ANTHROPIC_BASE_URL RL_GRADER_MODEL; do
  [ -z "${!v:-}" ] && unset $v
done
[ -n "${ANTHROPIC_API_KEY:-}" ] && export RL_GRADER_AUTH=api-key
# No login: stop with an error, not a reward (a grade without the mapper and judge would read as
# the agent failing). Harbor records a verifier error for the trial.
if [ -z "${ANTHROPIC_API_KEY:-}" ] && [ -z "${CLAUDE_CODE_OAUTH_TOKEN:-}" ]; then
  echo "VERIFIER: no ANTHROPIC_API_KEY or CLAUDE_CODE_OAUTH_TOKEN for the grader's model steps (set one on the host)" >&2
  exit 1
fi
cd /opt/rl-grader
UNIVER_ENGINE=rust node node_modules/tsx/dist/cli.mjs server/rl/grader/grade.ts \
  "/tests/rl/tasks/$task" "$run" --no-log > "$out/grade.log" 2>&1 || {
  tail -20 "$out/grade.log" >&2; fail "the grader failed (see grade.log)"; }
cp -r "$run/grade" "$out/grade"
# A model step that failed (login, outage) is the grader's failure, not the agent's: no reward.
if python3 /tests/reward.py grader-failed "$run/grade/score.json"; then
  echo "VERIFIER: the grader's model step failed; see grade/report.md" >&2; exit 1
fi
python3 /tests/reward.py reward "$run/grade/score.json" "$out/reward.json"
cat "$out/reward.json"
