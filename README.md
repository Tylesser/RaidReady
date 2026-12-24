# Tylesser - Raid Ready

A World of Warcraft addon for **WoW Forever**'s raids: The Barrow Deeps (10 players), Hyjal Summit (20) and
Onyxia's Lair (40). One window shows **every character's lockouts** and how far each is in **Onyxia's attunement**,
your **damage or healing per boss** against last week, and your own **boss notes**, which show when the fight starts.
It is also a module of [Tylesser - Codex](https://tylesser.com/codex/) (Codex's Raids page).

## Features

- **Lockouts for all your characters**: bosses down this week in each raid ("4/13"), with the reset time. Hover a
  raid to see which bosses are down. Other characters show as of their last login.
- **Dungeon lockouts**: which dungeons each character is locked to, how many bosses are down and when they open again,
  for Hardcore (it opens in February 2027 with dungeon lockouts of at least 24 hours below level 60). The list comes from
  the game's own saved instances. Should the game list none for a Hardcore character, the dungeons you entered in the last
  24 hours show instead, marked as not confirmed.
- **Onyxia's attunement**: the step of the Drakefire Amulet chain each character is at, for Alliance and Horde. For
  the character you play, the next quest and where to get it, with **Track** when it is in your quest log.
- **A line at the raid's door**: when you come in, whether you are saved there this week and how many bosses are
  down, and in Onyxia's Lair your fire resistance.
- **Your numbers per boss**: after each kill, one chat line with your damage (or healing) per second from the game's
  own damage meter, compared with last week or your best. The window keeps six weeks, with kills and wipes. When
  Blizzard tuned a raid between the two weeks (Barrow Deeps, Hyjal Summit and Onyxia's Lair in December 2026), the line and the window
  say so: a jump may be the nerf, not your play.
- **Boss notes**: write a note for a boss or a whole raid. A boss's note shows in a small box when the fight starts and
  goes away after it; a raid's note shows when you come in. The raid leader and assistants can **send their notes** to
  everyone in the group with Raid Ready or Codex. Nothing is ever sent without your click.
- **Raid check** (for the leader): **Ask the group** (or a ready check) fills a table with everyone's Onyxia
  attunement, what they are saved to, their most worn gear piece, fire resistance, flask and food. It comes from
  group members running Raid Ready or Codex (the game doesn't give an addon these for other players); the others
  show "no addon". Each player can switch sharing off.
- **Bags per raid**: the items you want to carry into each raid and how many (Onyxia's Lair starts with Greater Fire
  Protection Potions); at the raid's door one line names what you are short of.
- **Loot wish list**: browse every boss's loot in the three raids and click what you want, or Alt-click any item. Its
  tooltip says it's on your list; when it comes up for a roll or lies in a loot window you get a chat line and the
  raid warning sound. Items you own are marked "got it".
- **Pull and break timers**: **Pull** starts the game's own countdown (everyone sees it); **Break** shows a 5-minute
  bar for everyone in the group with Raid Ready or Codex.
- **Dungeon and raid runs**: every run is recorded (time inside, deaths, XP, money, bosses killed and your loot) in the **Runs** tab (`/raidready runs`), with the best and average time per instance, totals and a history (right-click a run to remove it). A small panel shows the run while you're inside. When you go into a new instance, a chat line says how many new instances your characters entered in the last hour and when the oldest leaves the count, since the game limits how many you may enter in a while. Each part has its own switch in the options.

The addon writes no tactics of its own: the new raids' bosses are new, and the notes are yours. The raids' loot
lists come from wowtbc.gg's Forever loot tables; item names and stats come from your game.

## Usage

- `/raidready` (or `/rready`) opens the raid window; `/raidready options` the options, `/raidready status` one
  line with this week's bosses.
- `/raidready pull 10`, `/raidready break 5` (minutes; `break 0` ends it), `/raidready check`, `/raidready bags`,
  `/raidready wish`, `/raidready want <item link>`.
- The options are in Tylesser's own settings window (Esc > Options > AddOns > **Tylesser**), one switch per part.
- Click a note row in the window to write it, **Send to the group** to share it.
- With Codex installed, Codex's Raids module leaves the job to Raid Ready (you can switch Codex's on instead).

Languages: English, German, French, Spanish (Spain and Mexico), Russian and Brazilian Portuguese, following your game client.

## Look

Every Tylesser addon has the same eight looks (themes) as Codex: Runestone (dark stone, gold borders and studs, the
default), Hearthwood, Classic, Slate, Dusk, Obsidian, Onyx and Bronze. Pick one with **Theme** at the top of the
Tylesser settings window. One theme goes for every Tylesser addon, and for Codex when it's installed; it shows after a
reload (**Reload now** in the picker).
## Feedback

Found a bug or have an idea? Type `/raidready feedback` in game to get the link, or go straight to
[tylesser.com/feedback](https://tylesser.com/feedback/#raidready).

No GitHub account? Join the [Tylesser Discord](https://discord.gg/n2rEB6mRxF) and post in #bug-reports or #ideas with the addon's tag; each post is copied to GitHub and the bot answers with the link.

Like the addons? You can support them on [GitHub Sponsors](https://github.com/sponsors/Tylesser) or [Buy Me a Coffee](https://buymeacoffee.com/tylesser). They stay free either way: supporting doesn't unlock anything in the game.

## Installation

Install from CurseForge or Wago, or download the latest zip from [Releases](https://github.com/Tylesser/RaidReady/releases) and extract it to `Interface/AddOns`. The folder must be named `RaidReady`.

## Releasing (maintainers)

Releases are built by [BigWigsMods/packager](https://github.com/BigWigsMods/packager). Push a version tag to publish to GitHub Releases, CurseForge and Wago Addons:

```
git tag v1.0.0
git push origin v1.0.0
```

## License

[MIT](LICENSE)
