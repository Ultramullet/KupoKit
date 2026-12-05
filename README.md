# KupoKit

A Windower 4 addon for Final Fantasy XI that puts your gear on rails at the Porter Moogle.

KupoKit parks the gear of the jobs you're *not* playing on Porter Moogle storage slips, and pulls a job's gear back out when you change to it — so your bags stay empty for the job you're actually on, and a job change is one click instead of twenty minutes of slip trading.

**Current release: v2.0.20** (public build — see "First-time setup" below)

## What it does

- **One-click job changes.** Stand near a Porter Moogle, pick a job on the panel, hit CHANGE — KupoKit stores your current slips, pulls the new job's slips, and walks the whole trade chain for you.
- **A clickable panel with all 22 jobs**, showing your main and sub job, plus CHECK (dry-run a job's list), MAKESPACE (move whole consumable stacks out of your inventory), STOP, and a goal pulldown.
- **It learns YOUR gear.** KupoKit reads your own GearSwap job files and works out which of your pieces live on which storage slip. Nothing about anyone else's gear is baked in — you build and approve your own lists (see below).
- **Slip shopping.** `//kk buy` buys missing storage slips at the Moogle, 1,000 gil each, and verifies every purchase.
- **Makespace.** `//kk makespace` moves whole consumable stacks to your Sack/Satchel/Case so a change chain has room to work.
- **Yours alone.** The public build has **no remote control** — no tell triggers, no trust list. KupoKit only ever takes commands from you, at your own keyboard.
- **Careful by design.** If a trade doesn't go cleanly, the chain stops and tells you instead of guessing. Pieces the Moogle refuses are named, left in your bags, and remembered so they don't jam the next run. KupoKit never deletes anything.

## Requirements

- Windower 4 and Final Fantasy XI
- GearSwap job files for the jobs you want KupoKit to manage (it reads them to learn your gear lists). Jobs without a file can still be checked and parked by hand with `//kk add`.

## Install

1. Download the latest release zip and extract it.
2. Copy the `KupoKit` folder into your `Windower4/addons/` folder.
3. In game: `//lua l kupokit`
4. The load line should read **2.0.20**.

## First-time setup

The public build ships with **no gear lists and no focus jobs preset** — you teach it yours:

1. In `KupoKit.lua`, find the `FOCUS` line near the top of the settings area and name the jobs you play most (for example `local FOCUS = {WAR=true, WHM=true}`). KupoKit never parks a focus job's gear; it stays in your bags.
2. Stand at a Porter Moogle and, for each job you want managed:
   - `//kk refresh <JOB>` — scans your GearSwap file for that job and drafts its slip list
   - `//kk review <JOB>` — shows you the draft
   - `//kk approve <JOB>` — saves it as that job's real list
3. After that, the panel and `//kk` chains use your approved lists.

## Handy commands

| Command | What it does |
|---|---|
| `//kk panel` | Open/close the job panel |
| `//kk check <JOB>` | Dry-run: what would move for that job (moves nothing) |
| `//kk refresh <JOB>` / `review` / `approve` | Build, inspect, and save a job's gear list |
| `//kk buy [n]` | Buy missing storage slips (1,000 gil each, verified) |
| `//kk slipdump` | List everything on all 33 of your slips |
| `//kk makespace [n\|any]` | Move whole consumable stacks out of inventory |
| `//kk clearskips` | Forget the remembered can't-be-stored pieces |

Full details are in `KupoKit/INSTRUCTIONS.txt` inside the download.

## Credits

Created by **Stef**. KupoKit began life as SlipSweep in November 2026. The v2.0.x line includes fixes contributed by **Poke** (Silandril) — the companion-file scan, full-name folding, case-blind matching, and wardrobe-tuck refusals — merged in v2.0.18.

## License

MIT — see [LICENSE](LICENSE). Use it, share it, fork it; just keep the credit line.
