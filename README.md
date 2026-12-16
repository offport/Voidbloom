# Voidbloom

An original wave shooter in one HTML file. A garden grew in the dark, and you are the gardener with the gun.

**Play it now in your browser: https://offport.github.io/Voidbloom/**

![Voidbloom in play: a wave of bloom creatures, an 18 chain and the overdrive meter filling](docs/screenshot.png)

## How to run it

There are two ways to play. Both run the same `index.html`; nothing is installed and nothing is downloaded while you play.

### HTML mode (any browser)

- **Online:** open https://offport.github.io/Voidbloom/ and press **START**.
- **Offline:** download this repository (green **Code** button, then **Download ZIP**), unzip it, and double-click `index.html`.

Press `F` for full screen. Chrome and Edge are the best choice, because they can vibrate a controller. Firefox plays the game fully, without vibration.

### Desktop mode (Windows)

Double-click **`Play Voidbloom.cmd`** in the downloaded folder.

It opens the game in its own full-screen window with no address bar or tabs, using Chrome (or Edge if Chrome is not installed). Sound starts from a controller button with no mouse click first, so you can sit on the sofa with a controller and never touch the keyboard. Press `Alt+F4` to close it.

To put it on the desktop or Start menu, right-click `Play Voidbloom.cmd`, choose **Create shortcut**, and set the shortcut's icon to `icon.ico`.

On Linux or macOS, the same thing from a terminal (not tested by the author):

```
# Linux
google-chrome --app="file:///full/path/to/index.html" --start-fullscreen --autoplay-policy=no-user-gesture-required

# macOS
open -na "Google Chrome" --args --app="file:///full/path/to/index.html" --start-fullscreen --autoplay-policy=no-user-gesture-required
```

> Your rank, streak and best score are kept by the browser for each address. Progress made on the web page and progress made in desktop mode are separate.

## Controls

| | Controller | Keyboard and mouse | Touch |
|---|---|---|---|
| Move | Left stick or D-pad | `WASD`, arrows, or the mouse | Drag anywhere |
| Fire | `RT` or `A` | `Space` or left click | Always on |
| Aim shots left and right | Right stick | `Q` and `E` | |
| Focus (slow, tight shots) | `LT` or `LB` | `Shift` | |
| Nova bomb | `X`, `B` or `RB` | `B`, `X` or right click | Second finger, or the NOVA button |
| Auto-fire on or off | `Y` | `T` | |
| Vibration strength | Right-stick click | `H` | |
| Pause | Menu | `P` or `Esc` | `II` button |
| Sound on or off | View | `M` | Note button |
| Full screen, glow | | `F`, `G` | `[ ]` button |

The game is built for a controller first. More detail is in [docs/CONTROLS.md](docs/CONTROLS.md).

## The game in one minute

- Waves come in sets of five: four formations, then a boss, **the Matriarch**. Each set is tougher and has a new sky.
- Three weapons, each with ten power levels: **Pulse** (a fan of fast shots), **Lance** (a beam that pierces), **Seekers** (homing rockets that burst).
- Destroyed creatures drop **shards**. Shards score points and fill **Overdrive**: seven seconds of much faster fire.
- Kill quickly to build a **chain**. The chain multiplies your score up to x8, and from a chain of 8 every kill bursts and hurts its neighbours.
- A **Nova** clears every enemy shot on screen and hurts everything. You start with two.
- You have four ships. Your ship's hit point is the small dot shown while you hold Focus, far smaller than the ship.

Enemies, waves, weapons and scoring are listed in full in [docs/GAMEPLAY.md](docs/GAMEPLAY.md).

## What keeps you playing

Voidbloom uses well-known engagement techniques from game design and behavioural psychology on purpose. They are listed here so you know what the game is doing to you, and so the list is useful to anyone building their own game. Every item below is in the code.

### Rewards you cannot predict

- **Random drops (variable-ratio reward).** A power capsule falls after a random number of kills, between 8 and 13, and what is inside is random too. Rewards on an unpredictable schedule hold attention longer than rewards on a fixed one.
- **Gilded enemies (rare jackpot).** About 1 enemy in 30 arrives glowing gold. It takes three times the damage and pays five times the score, a shower of shards and a certain capsule. Rare, visible prizes make every new wave worth scanning.

### Goals that are always close

- **Chain and multiplier (goal gradient, loss aversion).** A draining bar gives you 2.6 seconds to make the next kill. You speed up because the next multiplier is near, and you take risks because losing a long chain hurts more than gaining one pleased.
- **Rising notes.** Each kill in a chain plays the next note up a scale, so a good run sounds like it is climbing and a dropped chain sounds like a loss.
- **Callouts at milestones.** Chains of 10, 20, 35, 50, 75 and 100 are named on screen (SHARP up to VOIDBREAKER) with a bonus. They are spaced further apart each time so the next one always feels reachable.
- **The Overdrive meter.** A bar that fills as you collect makes "nearly full" feel like unfinished business.
- **Boss dots.** Five dots under the wave number show how close the Matriarch is. People try harder the closer a goal looks.
- **Three stars per wave.** Clear it, clear it untouched, clear it with a chain of 12 or more. Small, clear sub-goals give a verdict every 30 seconds instead of once per run, and three stars pay a capsule.

### Risk that pays

- **Grazing.** Letting an enemy shot pass close to your ship pays points and Overdrive. It rewards the exact behaviour that makes the game tense.
- **Power is lost when you are hit.** Each hit removes one weapon level. A threat to something you already own motivates more than the chance to gain the same thing.

### Feedback you can feel

- **Juice.** Kills freeze the game for a few hundredths of a second, shake the screen, flash, and throw sparks and rings. Big events slow time. This makes small actions feel powerful, which is the core of why shooting feels good.
- **Vibration as a second channel.** Every shot, hit, pickup and warning has its own rumble pattern, including the triggers on controllers that support it.
- **Magnet pickup.** Shards fly to you from a distance, so collecting feels generous instead of fiddly.
- **Quiet aim help on a controller.** Pulse shots bend very slightly toward a nearby enemy. You feel more accurate than you are.

### Reasons to start another run

- **The near miss.** The game-over screen tells you how close you came: "The Matriarch had 12% of her health left", "Only 3,400 points short of your best", "The Matriarch was one wave away". A near miss feels like almost winning, not like losing, and is the strongest single push to press Play Again.
- **Instant restart.** One button from game over to the first shot. No menus stand between the urge and the next run.
- **Rank that never resets (long-term progress).** Every run pays XP toward ten ranks, Seedling to Voidgardener, each with a permanent perk. A bad run still moves you forward.
- **A head start on the bar (endowed progress).** A new player's XP bar is already more than a quarter full. People finish what looks already begun.
- **The next perk is always named.** The menu says how much XP is left and what it buys, so the next reward is specific.

### Reasons to come back tomorrow

- **Daily streak.** Each day in a row adds 10% XP, up to 50%. The menu says what tomorrow is worth, and warns when today's play is needed to keep the streak.
- **Three daily missions.** Small tasks that change every day and pay XP. They give a short session a purpose and a natural end.

### Keeping frustration low

- **A hidden hand after bad runs.** If two runs in a row end before wave 4, the next run quietly starts with an extra ship and a stronger weapon. Players who feel stuck leave, so the game bends before they do.
- **A hit is softened.** Being hit clears every enemy shot and makes you untouchable for a moment, so one mistake does not become three.
- **Second Wind.** At the top rank, the first lethal hit of a run becomes a free Nova.

### What it does not do

No accounts, no adverts, no purchases, no timers that lock you out, no notifications, and no data leaves your device. Everything is kept in your browser's local storage. To reset your rank, streak and best score, clear the site's data in your browser.

## Documentation

| | |
|---|---|
| [docs/GAMEPLAY.md](docs/GAMEPLAY.md) | Waves, enemies, the boss, weapons, pickups, scoring, ranks and perks |
| [docs/CONTROLS.md](docs/CONTROLS.md) | Every input, vibration, and what to do when a controller is not picked up |
| [docs/TECHNICAL.md](docs/TECHNICAL.md) | How the single file is built, performance, saved data, and the test hook |

## What is in the repository

| File | Purpose |
|---|---|
| `index.html` | The whole game: code, graphics and sound. No other file is needed to play. |
| `Play Voidbloom.cmd` | Desktop mode launcher for Windows |
| `icon.ico` | Icon for a desktop shortcut |
| `docs/` | Documentation and the screenshot |

## Credits and licence

Voidbloom is an original game: its name, creatures, art, sound and music are its own. All graphics are drawn in code and all sound is synthesised in code; there are no image or audio files.

Copyright (c) 2026 offport. All rights reserved. You are welcome to play it and to read the source.
