# The shared agent image plus this task's workbook and data files; no network needed to build.
FROM ghcr.io/yuanmichael/waverly-rl-agent:5
COPY files/ /app/
COPY rl-recalc.json /etc/rl-recalc/config.json
# The files arrive with Excel's calculated values: mark them calculated, so opening one untouched
# costs nothing. Writable by any user the agent runs as.
RUN python3 -m rl_recalc register /app/*.xlsx && chmod -R a+rwX /app /var/lib/rl-recalc
WORKDIR /app
