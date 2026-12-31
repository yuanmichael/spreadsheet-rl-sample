# The shared verifier image (agent image + grader) with this task's grading inputs baked in at
# /tests (a dedicated verifier image must carry its tests).
FROM ghcr.io/yuanmichael/waverly-rl-verifier:5
COPY . /tests/
RUN chmod +x /tests/test.sh
