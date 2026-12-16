# Technical notes

## One file

The whole game is `index.html`: markup, styles and about 1,150 lines of plain JavaScript in one script block. There is no build step, no framework, no library and no asset file. To change the game, edit the file and reload.

It uses three browser features: Canvas 2D for drawing, Web Audio for sound, and the Gamepad API for controllers.

## Graphics

- **Everything is drawn in code.** At start-up each creature, the ship and each kind of shot is drawn once onto a small off-screen canvas at three times its size (`buildSprites`), and those are stamped onto the screen each frame.
- **Glow** is a soft round sprite, tinted once per colour and cached, drawn with additive blending.
- **Bloom**: each frame the finished picture is copied to a quarter-size canvas, blurred, and added back on top.
- **The sky** (gradient, nebula clouds, a planet, 300 fixed stars) is painted once per tier onto off-screen canvases. A second nebula layer scrolls, and 150 moving stars are drawn on top.

## Screen size

The game world is always 720 units tall. Its width follows the shape of the window, from 400 units (a phone held upright) to 1,560 (an ultra-wide monitor), and formations adapt to the width. Drawing resolution is capped at 1,440 lines so 4K screens do not pay for pixels that cannot be seen.

## Timing

The simulation runs in fixed steps of 1/120 second, however fast the screen refreshes, so the game plays the same on a 60 Hz TV and a 144 Hz monitor. Hit-stop and slow motion are done by holding back or slowing those steps.

## Performance

- Particles are capped at 900, enemy shots at about 90, pickups at 170.
- If frames run slow for a while, the bloom pass switches itself off and says so. `G` switches it back on.

## Sound

There are no audio files. Each effect is one or two oscillators or a burst of filtered noise with a short envelope. Music is a 16-step bass and arpeggio pattern scheduled a fraction of a second ahead; it speeds up during the boss. Repeated effects are rate-limited so heavy fire does not turn into noise.

Browsers do not allow sound before the first click, key or button press. Desktop mode starts Chrome with a switch that lifts this, so a controller button is enough.

## Vibration

Each effect is an envelope (weak motor, strong motor, right trigger, left trigger, duration, delay). All active envelopes are added together every frame and sent to the controller about 25 times a second, so a shot, a hit and the beam can be felt at once instead of cutting each other off.

## Saved data

Everything is kept in the browser's local storage for the address the game was opened from. Nothing is sent anywhere.

| Key | Holds |
|---|---|
| `vb_best` | Best score |
| `vb_meta` | Rank, XP, streak, last day played, run count, today's missions |
| `vb_mute` | Sound on or off |
| `vb_hx` | Vibration strength |

Clearing the site's data resets all of it. The web page and a local copy have different addresses, so they do not share progress.

## Desktop mode

`Play Voidbloom.cmd` looks for Chrome, then Edge, and starts it with:

| Switch | Why |
|---|---|
| `--app=<file address>` | A window with no address bar or tabs |
| `--start-fullscreen` | Full screen from the first frame |
| `--autoplay-policy=no-user-gesture-required` | Sound without a click first |
| `--user-data-dir=%LOCALAPPDATA%\Voidbloom\browser` | Its own browser profile, so the switches apply even when your normal browser is already open |

Because of the last switch, desktop mode keeps its saved data in that folder, apart from your everyday browser.

## Test hook

The page exposes `window.__vb` for automated tests. It can read the state, score, wave and object counts, start a run (`newGame()`), jump to a wave (`goWave(n)`), advance the simulation (`step(dt)`), drop a capsule, and trigger a hit or a Nova. It is used to run every wave and weapon in a headless browser.

## Browser support

| Browser | Plays | Controller | Vibration |
|---|---|---|---|
| Chrome, Edge | Yes | Yes | Yes |
| Firefox | Yes | Yes | No |

The game was developed and tested in Chrome and Firefox on Windows. It uses only standard browser features, so other modern browsers should run it; they have not been tested.
