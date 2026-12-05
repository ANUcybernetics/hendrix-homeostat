---
id: task-15
title: Hardware testing on Pi 5 with real audio and MIDI
status: Done
assignee: []
created_date: '2025-10-10T10:34:00Z'
updated_date: '2026-12-05T12:14:27Z'
labels:
  - testing
  - hardware
  - nerves
dependencies:
  - task-1
  - task-11
  - task-4
  - task-13
priority: high
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Perform comprehensive hardware testing on Raspberry Pi 5 with Presonus Revelator io24 (audio) and BOSS RC-600 (MIDI). Verify USB device recognition, audio capture, MIDI output, and full system operation. Document any hardware-specific issues or tuning requirements.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Pi 5 boots successfully with custom Nerves system firmware
- [x] #2 lsusb shows Presonus Revelator io24 and RC-600 recognized
- [x] #3 arecord -l and aplay -l show correct audio device
- [x] #4 amidi -l shows RC-600 MIDI port
- [x] #5 AudioMonitor successfully captures audio from guitar input
- [x] #6 MidiController successfully sends commands to RC-600
- [ ] #7 ControlLoop operates continuously without crashes
- [x] #8 Full feedback loop verified: audio in, metric calculation, MIDI command out, RC-600 responds
- [ ] #9 Document any latency, stability, or performance issues observed
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Closed by audit 2026-12-05: hardware bring-up happened on jimi in Oct-Nov 2025 (S32_LE capture dbe6c8a, Amidi backend 87d341b, stable ALSA names de841a7, RC-600 clear fix 798c7ea, threshold retune 5f988e0). Not recorded: a long-run stability check (AC7) and a write-up of latency/stability issues (AC9).
<!-- SECTION:NOTES:END -->
