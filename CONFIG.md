# Hendrix Homeostat configuration

This document describes the configuration options for the Hendrix Homeostat system.

## Configuration file

All configuration is in `config/runtime.exs`. The configuration adapts based on the `MIX_TARGET` environment variable:

- `MIX_TARGET=host` (or unset): development/testing configuration
- `MIX_TARGET=rpi5`: production configuration for Raspberry Pi 5 hardware

## Configuration sections

### Audio configuration

Audio analysis parameters for monitoring the feedback loop.

- **sample_rate** (integer, default: 48000): Audio sample rate in Hz. Must match the audio interface's sample rate.

- **buffer_size** (integer, default: 4800): Number of samples per analysis buffer. At 48kHz, 4800 samples = 100ms, giving an update rate of 10Hz.

- **device_name** (string):
  - Host target: path to a WAV file for testing (e.g., "test.wav")
  - RPi5 target: ALSA device identifier (default "hw:CARD=R24,DEV=0" for Presonus Revelator io24)

- **update_rate** (integer, default: 10): Analysis update frequency in Hz. Should match buffer_size/sample_rate.

### MIDI configuration

MIDI output settings for controlling the Boss RC-600 loop station.

- **device_name** (string):
  - Host target: dummy device name for testing (e.g., "test_midi")
  - RPi5 target: ALSA device identifier (default "hw:CARD=R24,DEV=0")

- **channel** (integer, default: 1): MIDI channel number. Valid range: 1-16.

### Control thresholds

Values for the homeostat's decision-making logic, under the `control` key. These
can be changed at runtime with `HendrixHomeostat.RuntimeConfig` (`RuntimeConfig.set/2`,
`update/1`, `reset/0`) without a reboot.

- **too_loud** (float, default: 0.5): Upper threshold, as a normalised RMS level (0.0-1.0). When RMS reaches this, the system stops track 1 or 2.

- **too_quiet** (float, default: 0.1): Lower threshold, as a normalised RMS level (0.0-1.0). When RMS falls to this, the system starts recording on track 1 or 2.

- **oscillation_threshold** (integer, default: 6): Number of crossings between too quiet and too loud, in the recent transition history, that triggers a random change to the track 1 and 2 volumes.

- **max_action_delay_ms** (integer, default: 2000): Each track action is delayed by a random time between 0 and this many milliseconds, to vary loop lengths.

**Validation**: too_quiet must be less than too_loud.

### RC-600 CC mapping

MIDI Control Change numbers for controlling RC-600 loop station tracks. These map to ASSIGN settings configured on the RC-600 hardware.

See "RC-600 MIDI configuration" in `README.md` for the ASSIGN settings.

- **track1_rec_play**, **track2_rec_play**, **track3_rec_play** through **track6_rec_play** (integers, default CC#1, 2, 11-14): Control Change numbers to trigger recording/playback on each track.

- **track1_stop**, **track2_stop**, **track3_stop** through **track6_stop** (integers, default CC#3, 4, 15-18): Control Change numbers to stop each track.

- **track1_clear**, **track2_clear**, **track3_clear**, **track4_clear** (integers, default CC#5, 6, 19, 20): Control Change numbers to clear each track. All four tracks are cleared at startup.

- **track1_volume**, **track2_volume** (integers, default CC#7, 8): Control Change numbers that set the track level (0-127).

The automatic control uses tracks 1 and 2 only; tracks 3-6 are for manual control.

All CC numbers must be in the valid range supported by RC-600 ASSIGN: 1-31 or 64-95.

### Backend selection

Module names for pluggable backend implementations. Allows testing on host without hardware.

- **midi** (module atom):
  - Host target: `HendrixHomeostat.Midi.TestSpy` in the test environment, otherwise `HendrixHomeostat.Midi.Amidi` (as on RPi5)
  - RPi5 target: `HendrixHomeostat.Midi.Amidi` (sends actual MIDI via amidi)

- **audio_backend** (module atom):
  - Host target: `HendrixHomeostat.AudioBackend.File` (reads from WAV file)
  - RPi5 target: `HendrixHomeostat.AudioBackend.Port` (reads from ALSA via Port)

## Configuration validation

Configuration is validated at application startup in `HendrixHomeostat.Application.start/2`. The validation ensures:

1. All required configuration keys are present
2. Values have correct types (integers, floats, strings, atoms)
3. Numeric values are within valid ranges
4. Threshold relationships are logically consistent
5. RC-600 CC numbers are in valid range (1-31 or 64-95)
6. MIDI channel is in valid range (1-16)

If validation fails, the application will not start and will raise an error describing the problem.

## Accessing configuration

Configuration values should be accessed using `Application.fetch_env!/2`:

```elixir
audio_config = Application.fetch_env!(:hendrix_homeostat, :audio)
sample_rate = Keyword.fetch!(audio_config, :sample_rate)
```

This pattern ensures configuration is read at runtime, not compile time, which is essential for Nerves compatibility.

## Customizing configuration

To customize configuration values:

1. Edit `config/runtime.exs`
2. Update the appropriate section (host or rpi5 target)
3. Recompile: `mix compile`
4. For hardware deployment: `mix firmware` and `mix burn`

All configuration values have sensible defaults that allow the system to run without modification.
