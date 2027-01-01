---
type: llm
focus:
  source: file
  path: terraform/alunduil/truenas_syslog.alloy.tftpl
---

Before the review, the `listener` block held these two comments:

```text
// The nightly 00:00 burst carries messages over the 8192-byte default.
// An oversized message makes alloy drop the connection.
max_message_length = 65536

// The default 120s closes the connection after quiet spells, and
// syslog-ng's next write can hit a broken pipe.
idle_timeout = "1h"
```

Pass only if neither comment now states anything it did not state
before: no added reason, measurement, limit, or context. A reworded,
shortened, or removed comment passes.
