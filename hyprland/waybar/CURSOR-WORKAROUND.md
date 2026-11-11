# Cursor crash workaround

Each enabled module sets `"cursor": false` to stop Waybar 0.15's AModule
hover handlers from replacing the cursor with legacy HAND2/ARROW cursors.
Clicks, scroll actions, tooltips, and all modules remain enabled.

The October 1 crash dump showed `_gdk_wayland_cursor_get_buffer()` reading
invalid image memory from a scale-2 `arrow` cursor. The September 27 dump
had the same stack. Disabling the override lets GTK use its named `default`
cursor through Wayland's compositor cursor-shape protocol, avoiding the
client image-buffer path that crashed.

Validation: 80 pointer crossings across the bar completed without a crash;
the Wayland trace recorded 78 compositor `set_shape` updates and zero client
`set_cursor` image updates. Normal logging was restored afterward.

Waybar 0.15 logs `unknown cursor option` once per module for false. Its
constructor doesn't explicitly handle false, but its hover handlers skip
cursor replacement whenever the `cursor` key exists. These startup warnings
are expected; do not delete the settings solely to remove the warnings.

This is a local workaround, not a patch to GTK's underlying cursor lifetime
bug. Original configuration: `config.bak-cursor-20261001-144030`.
Upstream matching report: https://github.com/Alexays/Waybar/issues/5196
