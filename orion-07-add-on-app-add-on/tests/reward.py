"""Helpers for test.sh.

  reward.py transcript <final-message.md> <agent log folder> <transcript.jsonl>   the transcript grade.ts
      reads, taken from the agent's own logs (see transcript()); prints the source it used
  reward.py reward <score.json> <reward.json>   Harbor's reward: "reward" is 1 when every one of our
      pass gates holds, else 0 (Harbor's primary key); the 0-100 score and each component ride along
  reward.py grader-failed <score.json>   exit 0 when a model step of the grader failed
"""
import glob
import json
import os
import sys


def _events(path):
    """The JSON objects of a JSON-lines file; other lines (a tool's stray output) are skipped."""
    out = []
    if os.path.isfile(path):
        for line in open(path, encoding="utf8", errors="replace"):
            try:
                e = json.loads(line)
            except ValueError:
                continue
            if isinstance(e, dict):
                out.append(e)
    return out


def _says_something(events):
    """True when an assistant event carries text: what grade.ts takes the final message from."""
    for e in events:
        content = (e.get("message") or {}).get("content") if e.get("type") == "assistant" else None
        if any(isinstance(b, dict) and b.get("type") == "text" and (b.get("text") or "").strip() for b in content or []):
            return True
    return False


def _one_message(text):
    return [{"type": "assistant", "message": {"content": [{"type": "text", "text": text}]}}]


def transcript(final_md, agent_logs, dest):
    """Write the transcript grade.ts reads, from what the agent's own harness logged; no step is asked of the agent.

    A separate verifier sees only files, so task.toml hands it the agent's log folder (Harbor's /logs/agent). In
    order: Claude Code's stream-json output (the format our own harness records, so the judge reads it the same
    way), a Claude Code session log, a trajectory.json in Harbor's format (its last agent message), then a
    final-message.md in the work folder (a solution writes one). Prints which was used; none: no transcript.
    """
    events, source = [], "none: the judge works without the agent's final message"
    found = _events(os.path.join(agent_logs, "claude-code.txt"))
    if _says_something(found):
        events, source = found, "claude-code.txt (the agent's stream-json output)"
    if not events:
        sessions = glob.glob(os.path.join(agent_logs, "sessions", "projects", "*", "*.jsonl"))
        for path in sorted(sessions, key=os.path.getmtime, reverse=True):
            found = [e for e in _events(path) if not e.get("isSidechain")]  # a sub-agent's turns are not the agent's
            if _says_something(found):
                events, source = found, "a Claude Code session log"
                break
    if not events and os.path.isfile(os.path.join(agent_logs, "trajectory.json")):
        try:
            steps = json.load(open(os.path.join(agent_logs, "trajectory.json"), encoding="utf8")).get("steps") or []
        except (ValueError, AttributeError):
            steps = []
        for step in reversed(steps):
            message = step.get("message") if isinstance(step, dict) and step.get("source") == "agent" else None
            if isinstance(message, list):
                message = "\n".join(p.get("text", "") for p in message if isinstance(p, dict))
            if isinstance(message, str) and message.strip():
                events, source = _one_message(message.strip()), "trajectory.json (its last agent message)"
                break
    if not events and os.path.isfile(final_md):
        text = open(final_md, encoding="utf8", errors="replace").read().strip()
        if text:
            events, source = _one_message(text), "final-message.md in the work folder"
    if events:
        with open(dest, "w", encoding="utf8") as f:
            for e in events:
                f.write(json.dumps(e) + "\n")
    print(source)


def reward(src, dest):
    s = json.load(open(src, encoding="utf8"))
    out = {"reward": 1 if s.get("pass") else 0, "score": float(s.get("score", 0))}
    for k, v in (s.get("components") or {}).items():
        if isinstance(v, (int, float)):
            out[k] = float(v)
    with open(dest, "w", encoding="utf8") as f:
        json.dump(out, f)


def grader_failed(src):
    """Exit 0 (true) when the mapper or judge could not run, so test.sh writes no reward."""
    s = json.load(open(src, encoding="utf8"))
    judge_error = isinstance(s.get("judgment"), dict) and "error" in s["judgment"]
    sys.exit(0 if judge_error or "mapping failed:" in json.dumps(s) else 1)


if __name__ == "__main__":
    {"transcript": transcript, "reward": reward, "grader-failed": grader_failed}[sys.argv[1]](*sys.argv[2:])
