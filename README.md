# Xius Spell Upgrade

> Scan action bars for outdated spell ranks and upgrade them in one click.

## Overview

**Xius Spell Upgrade** (shown in-game as **Spell Ranks**) compares your action bars to your spellbook, badges outdated ranks, and lets you upgrade or intentionally keep lower ranks. Visit a trainer, close the window, and review anything still behind without hunting bar slots by hand.

Settings and the review window live with **Xius Core**. Open them with `/xspell`.

## Features

- **Spellbook vs bar audit** — Finds outdated non-passive ranks by rank number, learned level, and spell ID
- **Action bar support** — Works with Blizzard bars plus Dominos, Bartender, and ElvUI
- **Gold rank badges** — Compact `R<rank>` (or `!`) badge on buttons holding an older rank
- **Review workspace** — Searchable Upgrades, Kept Ranks, and Settings tabs
- **One-click & bulk upgrades** — Upgrade individual slots or selected spells; shows slot placement and keybinds
- **Kept ranks** — Mark intentional downranks so they stay quiet
- **Post-trainer auto-open** — After closing a class trainer, opens Upgrades when higher ranks are waiting
- **Combat-safe upgrades** — Queues bar changes until combat ends; does not parse the combat log
- **Optional reminders** — Personal chat warning when you cast an outdated rank; optional same-class group whispers (off by default)

## Slash Commands

Primary command: `/xspell` (aliases: `/xsu`, `/xspellranks`)

| Command | Action |
| :--- | :--- |
| `/xspell` | Toggle the Spell Ranks review window (Upgrades tab) |
| `/xspell kept` | Open the Kept Ranks tab |
| `/xspell settings` | Open Spell Ranks settings |
| `/xspell scan` | Rescan all action bars |
| `/xspell ignore <spellID>` | Mute group whisper reminders for a spell |
| `/xspell allow <spellID>` | Re-enable group whisper reminders for a spell |
| `/xspell clearignore` | Reset the whisper ignore list |
| `/xspell help` | Print all commands |

## Dependencies

Requires **[Xius Core](https://github.com/XiusTV/XiusCore)** (`/xius`).

## Compatibility

Built for **WoW Forever**.

## Author

**Xius** ([Twitch](https://www.twitch.tv/xiustv) | [GitHub](https://github.com/XiusTV))
