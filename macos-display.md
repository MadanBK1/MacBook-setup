# macOS display settings

- System Settings → Appearance → Light.
- Accessibility → Display: enable Increase contrast and Reduce transparency.
- Adjust Display contrast gradually if needed.
- Displays: use Default Retina scaling, or Larger Text for readability.
- Optional: disable True Tone and Night Shift for neutral whites.

## Optional font smoothing experiment

Record the current value:
```sh
defaults -currentHost read -g AppleFontSmoothing
```
Test heavier rendering:
```sh
defaults -currentHost write -g AppleFontSmoothing -int 3
```
Log out and back in. Compare with 0 or 1. Newer macOS versions or applications may ignore this preference. Heavier text is not necessarily sharper.

Restore the previous value if one existed; otherwise:
```sh
defaults -currentHost delete -g AppleFontSmoothing
```

macOS has no supported universal pure-black or bold font override for every application.
