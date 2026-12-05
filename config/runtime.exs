import Config

# At runtime, MIX_TARGET isn't set. We need to detect if we're on real hardware.
# On Nerves devices, Mix.target/0 returns the actual target.
# During development/test on host, it returns :host.
target =
  if Code.ensure_loaded?(Mix) and function_exported?(Mix, :target, 0) do
    Mix.target()
  else
    # Fallback: check if we're in a Nerves runtime environment
    if Code.ensure_loaded?(Nerves.Runtime) do
      :rpi5
    else
      :host
    end
  end

config :hendrix_homeostat,
  target: target

env = config_env()

if target == :host do
  config :hendrix_homeostat,
    midi_enabled: false,
    audio_enabled: false,
    audio: [
      sample_rate: 48000,
      buffer_size: 4800,
      device_name: "test/fixtures/test.wav",
      update_rate: 10
    ],
    midi: [
      device_name: "test_midi",
      channel: 1
    ],
    control: [
      too_loud: 0.5,
      too_quiet: 0.1,
      oscillation_threshold: 6,
      max_action_delay_ms: 2000
    ],
    rc600_cc_map: [
      track1_rec_play: 1,
      track2_rec_play: 2,
      track1_stop: 3,
      track2_stop: 4,
      track1_clear: 5,
      track2_clear: 6,
      track1_volume: 7,
      track2_volume: 8,
      # Optional manual control tracks (not used by automatic control)
      track3_rec_play: 11,
      track4_rec_play: 12,
      track5_rec_play: 13,
      track6_rec_play: 14,
      track3_stop: 15,
      track4_stop: 16,
      track5_stop: 17,
      track6_stop: 18,
      track3_clear: 19,
      track4_clear: 20
    ],
    backends: [
      midi:
        if(env == :test, do: HendrixHomeostat.Midi.TestSpy, else: HendrixHomeostat.Midi.Amidi),
      audio_backend: HendrixHomeostat.AudioBackend.File
    ]
else
  config :hendrix_homeostat,
    midi_enabled: true,
    audio_enabled: true,
    audio: [
      sample_rate: 48000,
      buffer_size: 4800,
      device_name: "hw:CARD=R24,DEV=0",
      update_rate: 10,
      format: "S32_LE",
      channels: 6
    ],
    midi: [
      device_name: "hw:CARD=R24,DEV=0",
      channel: 1
    ],
    control: [
      too_loud: 0.5,
      too_quiet: 0.1,
      oscillation_threshold: 6,
      max_action_delay_ms: 2000
    ],
    rc600_cc_map: [
      track1_rec_play: 1,
      track2_rec_play: 2,
      track1_stop: 3,
      track2_stop: 4,
      track1_clear: 5,
      track2_clear: 6,
      track1_volume: 7,
      track2_volume: 8,
      # Optional manual control tracks (not used by automatic control)
      track3_rec_play: 11,
      track4_rec_play: 12,
      track5_rec_play: 13,
      track6_rec_play: 14,
      track3_stop: 15,
      track4_stop: 16,
      track5_stop: 17,
      track6_stop: 18,
      track3_clear: 19,
      track4_clear: 20
    ],
    backends: [
      midi: HendrixHomeostat.Midi.Amidi,
      audio_backend: HendrixHomeostat.AudioBackend.Port
    ],
    tailscale_auth_key: System.get_env("TAILSCALE_AUTH_KEY"),
    tailscale_hostname: "jimi"

  # The web UI has no logins, so no session has to outlive a reboot: a key made
  # at boot keeps one out of the repo and out of the firmware image.
  config :hendrix_homeostat, HendrixHomeostatWeb.Endpoint,
    secret_key_base: Base.encode64(:crypto.strong_rand_bytes(48))
end
