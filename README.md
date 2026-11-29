# StickyFix

A tiny macOS menu bar app that restarts the Sticky Keys overlay.

After connecting or disconnecting a projector or external display, the Sticky Keys
on-screen overlay can stop drawing even though Sticky Keys still works. Toggling
Sticky Keys doesn't bring it back; restarting `universalaccessd` does. StickyFix puts
that one action in the menu bar: **Restart Sticky Keys** runs `killall universalaccessd`
(it relaunches automatically).

## Build & install

```sh
./build.sh
```

Compiles `main.swift`, bundles `icon.png`, ad-hoc signs, installs to `~/Applications/StickyFix.app` and launches it.

## Icon

`icon.png` (200×180, i.e. 10× the 20×18 pt menu bar size, black on transparent) is used as a
template image, so it can be hand-edited. `swift render_icon.swift` regenerates it from SF Symbols
(shift + small `arrow.clockwise`, with an outline-following gap) and also writes the separate
`layers/` PNGs — note this overwrites any hand edits to `icon.png`.
