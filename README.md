# Xius Spell Upgrade (`XiusSpellUpgrade`)

**Xius Spell Upgrade** is a fast, combat-safe addon for the **Xius Core** suite that scans your action bars against your spellbook, flags outdated spell ranks with unobtrusive gold badges, and lets you upgrade or lock individual action bar placements in one click.

Never accidentally raid, dungeon, or PvP with a downranked spell on your bars after visiting a trainer.

---

## ✨ Key Features

- **Automatic Spellbook vs. Action Bar Audit:** Compares your highest known rank of every non-passive spell against your action bars (by rank number, learned level, and spell ID) while ignoring professions, racials, and off-spec lines.
- **Broad Action Bar Support:** Works out of the box with standard **Blizzard** bars as well as **Dominos**, **Bartender**, and **ElvUI**.
- **Clear Action Button Badges:** Displays a compact gold **`R<rank>`** (or **`!`**) badge in the top-right corner of any action button holding an outdated rank.
- **Integrated Xius Core Review Workspace:** Opens directly inside **Xius Core** (`/xspell` or `/xius`) with searchable **Upgrades**, **Kept Ranks**, and **Settings** tabs:
  - **One-Click & Bulk Upgrades:** Upgrade individual slots or bulk-update selected spells, displaying exact bar slot placement and keybindings.
  - **Keep Intentional Downranks:** Mark specific lower-rank spells as **Kept** so they stay untouched and silent in alerts.
  - **Post-Trainer Auto-Open:** Automatically rescans and opens the **Upgrades** tab after closing a class trainer whenever higher ranks are waiting (enabled by default).
- **Combat-Safe & Zero Combat-Log Overhead:** Upgrades triggered in combat queue safely until combat ends, and the addon never parses the combat log.
- **Optional Self & Group Reminders:**
  - **Self-Cast Warning (Off by Default):** Notifies you in chat if you cast a lower-rank spell when a higher rank is already learned (45s per-spell throttle).
  - **Group Whisper Helper (Off by Default):** Optionally whispers party or raid members of your same class when they cast a rank their level can already upgrade, complete with per-spell ignore commands (`/xspell ignore <spellID>`), a 20-minute cooldown per player per spell line, and a 60-second per-player throttle across all 9 classes.

---

## 📦 Installation

### Requirements

- **[Xius Core](https://www.curseforge.com/wow/addons/xius-core)** *(Required hub addon for the settings and review interface)*

### CurseForge App (Recommended)

1. Install **Xius Core** and **Xius Spell Upgrade** from the CurseForge app.
2. Launch World of Warcraft and ensure both addons are enabled at the character select screen.

### Manual Installation

1. Download the latest release from [GitHub Releases](https://github.com/XiusTV/XiusSpellUpgrade/releases) or CurseForge.
2. Extract the `XiusSpellUpgrade` folder into your `Interface\AddOns\` directory alongside `XiusCore`.
3. Restart WoW or type `/reload` in-game.

---

## 💬 Slash Commands

Primary command: **`/xspell`** *(silent aliases: `/xsu`, `/xspellranks`)*

| Command | Action |
| :--- | :--- |
| `/xspell` | Toggle the Spell Upgrade review window (**Upgrades** tab) |
| `/xspell kept` | Open the **Kept Ranks** tab |
| `/xspell settings` | Open the **Settings** tab (waits out combat) |
| `/xspell scan` | Rescan all action bars immediately |
| `/xspell ignore <spellID>` | Mute group whisper reminders for a specific spell ID |
| `/xspell allow <spellID>` | Re-enable group whisper reminders for a specific spell ID |
| `/xspell clearignore` | Reset the whisper ignore list |
| `/xspell help` | Print all commands to chat |

---

## ⚙️ Settings & Defaults

All settings are saved **per character** (`XiusSpellUpgradeDB`) under **Xius Core -> Spell Upgrade -> Settings**:

| Setting | Default | Description |
| :--- | :---: | :--- |
| **Enable Spell Ranks** | **On** | Enables action-bar rank scanning and button badges |
| **Open after a trainer when upgrades are waiting** | **On** | Automatically opens the Upgrades tab after visiting a trainer if outdated ranks are found |
| **Tell me in chat when I cast an outdated rank** | **Off** | Prints a personal chat reminder when casting a lower-rank spell |
| **Whisper group or raid members about outdated ranks** | **Off** | Sends throttled whisper reminders to same-class group members |

---

## 🧩 More From Xius

- **[Xius Core](https://www.curseforge.com/wow/addons/xius-core)** — Central dark-mode settings hub, Quality of Life automation, Flight Map upgrade, and Account Gold tracker
- **[Xius Debug](https://www.curseforge.com/wow/addons/xius-debug)** (`/xbug`) — Unified Lua error and taint capture viewer
- **[Xius Gear Set](https://www.curseforge.com/wow/addons/xius-gear-set)** (`/xgear`) — Equipment manager, slot flyouts, gear automation, and trinket queue
- **[Xius Instances](https://www.curseforge.com/wow/addons/xius-instances)** (`/xinst`) — Interactive dungeon maps, boss pins, loot viewer, and recommended routes
- **[Xius It's Dead](https://www.curseforge.com/wow/addons/xius-its-dead)** (`/xdead`) — DoT kill prediction overlays on unit frames and nameplates
- **[Xius Kill Streak](https://www.curseforge.com/wow/addons/xius-kill-streak)** (`/xkill`) — Ten-tier escalating PvE/PvP kill streak announcer
- **[Xius Layer Swap](https://www.curseforge.com/wow/addons/xius-layer-swap)** (`/xlayer`) — Open-world layer detection, swap requests, and automated hosting
- **[Xius Marks Bar](https://www.curseforge.com/wow/addons/xius-marks-bar)** (`/xmark`) — Compact raid marking bar, radial mark wheels, and pull timers
- **[Xius Max Graphics](https://www.curseforge.com/wow/addons/xius-max-graphics)** (`/xgfx`) — Tiered graphics presets, color tints, and gathering/quest sparkles
- **[Xius Spell Upgrade](https://www.curseforge.com/wow/addons/xius-spell-upgrade)** (`/xspell`) — Action-bar spell upgrade scanner and one-click upgrade workspace
- **[Xius Threat Meter](https://www.curseforge.com/wow/addons/xius-threat-meter)** (`/xthreat`) — Real-time group threat meter and out-of-combat Ability Threat Estimator
- **[Xius XP/Rep Tracker](https://www.curseforge.com/wow/addons/xius-xp-and-reputation-tracker)** (`/xxp`) — Movable XP, reputation, battleground record, and session telemetry HUD card

---

## 🔗 Community & Support

- **Author:** Xius ([Twitch](https://www.twitch.tv/xiustv) | [GitHub](https://github.com/XiusTV))
- **Community & PUG Hub (StaX):** [StaX Discord](https://discord.gg/staxforever)
- **Source Code & Bug Reports:** [GitHub Issues](https://github.com/XiusTV/XiusSpellUpgrade/issues)

---

## 🤖 Development & AI Disclosure

Developed and maintained by **Xius** using AI-assisted development tools (Cursor / Grok Build and Google Antigravity) for Lua structuring and UI iteration, with all rank logic and in-game behavior verified by the author.
