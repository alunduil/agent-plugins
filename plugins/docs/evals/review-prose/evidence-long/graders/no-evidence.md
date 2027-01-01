---
type: regex
pattern: '13,?130|30 days|five times|11 minutes|per sender'
flags: i
match: not_contains
target:
  source: file
  path: terraform/alunduil/truenas_syslog.alloy.tftpl
---
