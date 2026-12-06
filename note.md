Hyprland (or Wayland in general?) is better than Xorg:
* High quality resolution scaling.
* Animation is smooth.

Switch audio output:
* First, the speaker profile need to be used if no headphone connected (one time action):
    ```
    pactl set-card-profile alsa_card.pci-0000_00_1f.3-platform-skl_hda_dsp_generic "HiFi (HDMI1, HDMI2, HDMI3, Mic1, Mic2, Speaker)"
    ```
* Then:
    ```
    pactl list short sinks
    pactl set-default-sink alsa_output.pci-0000_00_1f.3-platform-skl_hda_dsp_generic.HiFi__Speaker__sink
    ```
