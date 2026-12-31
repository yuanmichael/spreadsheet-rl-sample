Report: https://www.getwaverly.ai/blog/spreadsheet-rl-tasks

10 tasks from the dataset, each with its three graded runs. 17 of 30 runs pass (57%); across all 219 tasks, 281 of 657 runs pass (43%).

## What is here

- **One folder per task**: `instruction.md` (the brief), `task.toml`, `environment/` (the template workbook and
  any data files, on a shared image with Python, openpyxl and LibreOffice), `tests/` (the grader's inputs and
  the answer key, run in a separate container) and `solution/`: the workbook of the best passing run.
- **`_jobs/past-runs/`**: the 30 runs as Harbor trials: the agent's trajectory, its final workbook, the
  reward and `verifier/grade/grade.md`, the full grade.

## Running a task

```
harbor run -p . -i <task folder> -a claude-code -m anthropic/claude-opus-5-5
```

Workbooks are recalculated automatically whenever the agent saves or opens one, so it reads current values
without Excel. The reward is 1 when every pass gate holds, else 0; the score out of 100 and its components
are reported beside it. The grader uses a LLM for two steps (finding each figure's cell, and a LLM judge component), so the verifier needs `ANTHROPIC_API_KEY` or `CLAUDE_CODE_OAUTH_TOKEN` set where harbor runs.
