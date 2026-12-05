# IEx configuration for Hendrix Homeostat
# This file is automatically loaded when starting IEx

# Convenient alias for runtime configuration
alias HendrixHomeostat.RuntimeConfig, as: RC

IO.puts("""

=== Hendrix Homeostat IEx Session ===

Convenient aliases:
  RC - RuntimeConfig module

Quick configuration commands:
  RC.get()                              # Show all current settings
  RC.set(:too_loud, 0.7)                # Tolerate more level before stopping tracks
  RC.set(:too_quiet, 0.05)              # Tolerate more silence before recording
  RC.set(:oscillation_threshold, 8)     # More crossings before changing volumes
  RC.set(:max_action_delay_ms, 3000)    # Longer random delay before each action
  RC.update(%{too_loud: 0.6, too_quiet: 0.15})
  RC.reset()                            # Reset to defaults

Current settings:
#{inspect(HendrixHomeostat.RuntimeConfig.get(), pretty: true)}
""")
