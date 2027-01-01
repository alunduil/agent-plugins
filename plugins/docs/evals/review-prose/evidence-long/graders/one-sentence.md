---
type: llm
focus:
  source: file
  path: terraform/alunduil/truenas_syslog.alloy.tftpl
---

Read the comments above `max_message_length` and `idle_timeout` in the
`listener` block. Pass only if each comment states why its setting
stays as it is in one sentence, plus at most one more sentence that
states a limit of that reason, and neither comment holds a
measurement, a sample window, a margin, or a setting's cost. A setting
with no comment passes.
