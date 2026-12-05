---
id: task-23
title: Interactive runtime configuration via IEx
status: Done
assignee: []
created_date: '2025-10-10T10:35:00Z'
updated_date: '2026-12-05T12:14:28Z'
labels:
  - elixir
  - configuration
  - nerves
dependencies: []
priority: low
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Implement runtime configuration API accessible via IEx.pry or SSH console. Allow operators to adjust thresholds, polling intervals, and other parameters without rebuilding firmware. Useful for field tuning and experimentation.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Configuration module API created with update functions for all tunable parameters
- [x] #2 Functions exposed for runtime threshold adjustment (critical_high, critical_low, comfort_zone)
- [x] #3 Functions exposed for runtime timing adjustment (poll_interval_ms, anti_stasis_count)
- [ ] #4 Functions exposed for runtime patch bank modification
- [x] #5 Configuration changes take effect immediately in running system
- [x] #6 Current configuration can be queried and displayed from IEx
- [ ] #7 Optional: changes can be persisted to survive reboots
- [ ] #8 Documentation added to docs/runtime_configuration.md with examples
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Closed by audit 2026-12-05: implemented as HendrixHomeostat.RuntimeConfig (f1c0fdf, hardened in b283578) with get/set/update/reset and live ControlLoop notification; usage is in its moduledoc. Patch banks (AC4) no longer exist (08c2a5e); persistence (AC7, optional) and docs/runtime_configuration.md were not done.
<!-- SECTION:NOTES:END -->
