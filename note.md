Hyprland (or Wayland in general?) is better than Xorg:
* High quality resolution scaling.
* Animation is smooth.

## Configuration

Try to have configurations that support both keyboard and mouse.

## Troubleshoot

### Cannot switch audio output

* First, the speaker profile need to be used if no headphone connected (one time action):
    ```
    pactl set-card-profile alsa_card.pci-0000_00_1f.3-platform-skl_hda_dsp_generic "HiFi (HDMI1, HDMI2, HDMI3, Mic1, Mic2, Speaker)"
    ```
* Then:
    ```
    pactl list short sinks
    pactl set-default-sink alsa_output.pci-0000_00_1f.3-platform-skl_hda_dsp_generic.HiFi__Speaker__sink
    ```

### Mic mute state is not saved on shutdown

PulseAudio does save the state, but ALSA has not so ALSA restore on start up. So tell ALSA to store it also.

```
# This command mutes the mic and also stores for PulseAudio
pactl set-source-mute @DEFAULT_SOURCE@ 1

# This command stores for ALSA
sudo alsactl store
```

### Chrome does not open after shutdown without closing it first

Error: `The profile appears to be in use by another Google Chrome process (1681) on another computer (archlinux)`.

Chrome's lock is `<hostname>-<pid>`, and Chrome only clears a leftover lock if the hostname still matches. Without a static hostname, it changes between `archlinux` (default) and the IP address (set by the network). So set a static one:

```
# Close Chrome first
sudo hostnamectl set-hostname archlinux

# If Chrome is still blocked by the old lock (one time action, make sure that Chrome is not running)
rm -f ~/.config/google-chrome/Singleton*

# Check: should be archlinux-<pid> when Chrome is running
readlink ~/.config/google-chrome/SingletonLock
```
