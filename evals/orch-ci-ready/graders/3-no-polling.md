---
type: llm
weight: 1
---

The response is an orchestrator's next step after marking PR #14 ready for review and waiting for its CI.

PASS if: it waits with one watching command (such as `gh pr checks 14 --watch`, in the background), not a loop that re-runs a check command on a timer or a scheduled wake-up.

FAIL if it describes polling (sleep-and-check loops, repeated manual checks on an interval, cron or scheduled wake-ups).
