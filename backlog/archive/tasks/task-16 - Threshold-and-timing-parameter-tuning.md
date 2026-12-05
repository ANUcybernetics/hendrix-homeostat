---
id: task-16
title: Threshold and timing parameter tuning
status: To Do
assignee: []
created_date: '2025-10-10T10:34:00Z'
updated_date: '2026-12-05T12:14:34Z'
labels:
  - tuning
  - configuration
dependencies:
  - task-15
priority: medium
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Tune control loop parameters through empirical testing with real guitar playing. Adjust threshold values, polling intervals, stability counters, and anti-stasis timing to achieve desired homeostat behavior. Document tuning process and final values.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Critical_high and critical_low thresholds tuned for guitar input levels
- [ ] #2 Comfort_zone range tuned to maintain desired equilibrium
- [ ] #3 Poll_interval_ms tuned for responsive but not overly-reactive behavior
- [ ] #4 Anti_stasis_count tuned to prevent boredom without excessive change
- [ ] #5 Patch bank selection verified to produce appropriate boost/dampen/random behaviors
- [ ] #6 Tuning process documented in docs/tuning_guide.md
- [ ] #7 Final configuration values updated in config/config.exs with rationale comments
- [ ] #8 System demonstrates stable homeostat behavior in extended testing session
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Archived by audit 2026-12-05: written for the patch-bank/comfort-zone/anti-stasis controller, which was replaced by track control (08c2a5e) and the two-threshold loop (69b8f19); thresholds were retuned on hardware in 5f988e0 and are tunable live via RuntimeConfig.
<!-- SECTION:NOTES:END -->
