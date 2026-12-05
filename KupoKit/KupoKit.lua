-- KupoKit v2.0.20 (2026-12-04): PUBLIC RELEASE. The same
-- job-change engine as v2.0.18, prepared for sharing:
--  * the remote-control system (tell triggers, the trust list
--    and the report-back tells) is REMOVED -- public KupoKit is
--    the job-change functions only, worked by the player at
--    their own keyboard;
--  * the author's personal data is out: the embedded per-job
--    gear lists, park lists, shared lists and unused pool ship
--    EMPTY (build yours at a Porter Moogle with
--    //kk refresh <JOB>, then //kk review <JOB>, then
--    //kk approve <JOB>), and the focus list ships empty (edit
--    FOCUS below to name the jobs you play most -- KupoKit
--    never parks a focus job's gear).
--
-- KupoKit v2.0.18 (2026-12-02): the merge, second
-- round. Poke's newest fork (the v2.0.15-v2.0.17
-- rounds below) is folded into the main build; this
-- file supersedes both the short-lived v2.0.13 main
-- build and Poke's v2.0.17 fork, so no two different
-- files answer to the same number. The tidy-up from
-- v2.0.13 rides along: the cannot-be-stored list gets
-- the same full-name folding as the never-park list
-- (on load and on rebuild). Nothing else changed.
--
-- KupoKit v2.0.15-v2.0.17 (2026-12-02, Poke's fork,
-- adopted whole): (1) Name matching is now case-blind:
-- one lowercase index is built from the alias pairs
-- plus every slip name -- including any the runtime
-- library adds -- and canon_name folds any spelling
-- or case ("Boii lorica +3") to the map's proper form.
-- The index is built in a do-block so it spends no
-- top-level local (the main chunk sits at Lua's
-- 200-local limit). More pairs: Platinum Moogle Belt,
-- the shortest Pelt. Schyn. spellings. (2) The
-- wardrobe tuck refuses two more things: pieces on
-- the never-park list (never meant never, but the
-- tuck could still move them), and usable items
-- (category 'Usable' -- a Warp Ring stays in
-- Inventory, where it can actually be used).
-- Nothing else changed.
--
-- KupoKit v2.0.9-v2.0.12 (2026-12-02, Poke's fork,
-- adopted whole): three fixes for older Silandril
-- GearSwap files. (1) The <Char>_<Job>_Gear.lua
-- companion scan gets its own file counter -- a deep
-- include tree could use up the shared 32-file walk
-- and starve the companion, leaving the job's list
-- scan-thin -- and the companion is also looked for
-- in the data/<Char>/ subfolder older layouts use.
-- (2) Full game names fold to the short slip forms
-- (NAME_ALIASES: "Vishap Mail +3" -> "Vis. Mail +3",
-- "Carmine Mask +1" -> "Carm. Mask +1") everywhere a
-- name enters -- from the game, from a job file, or
-- typed by hand -- so full-spelling files match the
-- slip map instead of stalling a pull. (3) The
-- embedded slip map gains the Dragoon sets it never
-- had (Vishap, Pteroslaver, Peltast's) and Sulevia's
-- +2 hands and legs. Nothing else changed.
--
-- KupoKit v2.0.8 (2026-12-01): the active-job report no
-- longer crashes on a piece with no slip mapping (Poke:
-- 'table index is nil' on every job change -- a weapon on
-- his DRK list was sitting in a wardrobe, landed in the
-- retrieve queue, and grouping it by its nil slip killed
-- the report mid-chain). Slip-less pieces are now skipped
-- in the park groups and named on their own line in the
-- retrieve report. Nothing else changed.
--
-- KupoKit v2.0.7 (2026-12-01): the job scan also reads a
-- Silandril-style <Char>_<Job>_Gear.lua companion directly.
-- Split files keep every set in that companion, which the
-- main file loads by a built-up name the include walker
-- cannot follow -- scans came back 'scan-thin' with only
-- family armor (Poke's DRK: 12 pieces seen from a full
-- Apocalypse / Liberator / Nyame / Sakpata file). The
-- companion is this job's own file, named for this job
-- alone; a whole-account *_Gear_Inventory stays skipped.
-- Nothing else changed.
--
-- KupoKit v2.0.6 (2026-11-28): the tuck's gather pass
-- also handles ninja supplies, gated on the subjob
-- (Alex): changing to a /NIN job ends by pulling Shihei
-- and Toolbag (Shihe) stacks into Inventory alongside
-- the Trump Cards; changing to any job that is not /NIN
-- ends by storing whatever Shihei/toolbags sit in
-- Inventory back into the Mog Sack. They ride the proven
-- supply-move path (whole stacks, one at a time, each
-- verified). Nothing else changed.
--
-- KupoKit v2.0.5 (2026-11-28): FAMILY_USED.DRK gains the
-- Fallen's and Heathen's pieces Moon's own DRK file wears
-- (Alex's call, from Moon's current lua): Fallen's Burgeonet
-- +3, Finger Gauntlets +4, Flanchard +4, Sollerets +1, and
-- Heathen's Burgeonet +2, Cuirass +3, Sollerets +3. They now
-- count as DRK-used for every character even when a lua scan
-- comes back thin. Nothing else changed.
--
-- KupoKit v2.0.4 (2026-11-27): the pouch/quiver pull is
-- REMOVED (Alex). The Chrono/Devastating pouches are waist
-- belts that pour WORN, and GearSwap equips them straight
-- from a wardrobe - they never needed to sit in Inventory,
-- so pulling them there was pointless. (The v2.0.2 gather
-- also never once matched in game: it looked for the full
-- words 'Bullet Pouch' while the game's own names are
-- abbreviated - 'Chr. Bul. Pouch'.) The gather pass now
-- carries Trump Cards and Trump Card Cases only.
--
-- KupoKit v2.0.3 (2026-11-26): the tuck's gather pass also
-- brings Trump Cards and Trump Card Cases into Inventory
-- (Alex) - Quick Draw spends cards from Inventory only,
-- the same rule the bullet pouches follow for RNG.
--
-- KupoKit v2.0.2 (2026-11-26): the tuck now also gathers
-- ammo pouches and quivers into Inventory (Alex). The
-- GearSwap ammo systems (RNG/COR) can only pour a pouch
-- that sits in Inventory, but pouches drift into the
-- wardrobes, Sack, Satchel and Case - so the closing tuck
-- (and //kk tuck) ends by moving every bullet pouch and
-- quiver from those bags into Inventory, whole stacks,
-- one at a time, each verified, after the gear and slip
-- passes have freed the room. Mog-house bags (Safe,
-- Storage, Locker) are not touched - the game will not
-- move their contents in the field.
--
-- KupoKit v2.0.0 (2026-11-21): THE PROVEN BUILD. No
-- behavior change from 1.9.8 - the version rises
-- because the whole 1.9.x proof list has now closed
-- LIVE: slip buying and slipdump (Alex), the
-- from-scratch derive/review/approve/run flow on a
-- fresh player (Zak, DRK, including the shared-file
-- scan skip), the remote tell trio - job change,
-- check, makespace - with the automatic done tell
-- back to the sender (Moon's 'Kupo RNG/NIN' to Stef),
-- the panel CHECK and goal pulldown (Zak and Alex),
-- and finally makespace itself: Alex's live 'any' run
-- moved 33 item(s) to Sack/Satchel/Case and left his
-- Inventory at 76 free slots, with exactly the four
-- stack-1 non-usables (Maze Tabula R03, Pearlsack,
-- Linkpearl, an abjuration) staying behind. The
-- makespace reading of the game's item data (slots
-- absent = equips nowhere; 'Usable' in category) and
-- the whole-stack moves are 1.9.8's work, proven by
-- that run.
--
-- KupoKit v1.8.0 (2026-11-19): REMOTE TRIGGER. A trusted
-- player can tell this character 'Kupo BRD/NIN' and KupoKit
-- runs the same native job change + gear chain as a panel
-- Change. Modelled on Vilo's MLParty (tells only, exact
-- phrase, silent ignore for strangers, strict pair checks,
-- ack replies) with the gaps closed: the trust list lives
-- in the save and is editable in game (//kk trust <name>,
-- //kk untrust <name>, //kk remote on|off), a job change
-- refuses mid-fight or while another run is busy, and the
-- phrase is KupoKit's own so MLParty's 'Job:' never
-- double-fires. Seeded with MLParty's whitelist.
--
-- KupoKit v1.7.7 (2026-11-19): Moogle reach loosened
-- back to the ~6-yalm talk range (Alex's call). 1.7.4's
-- ~3-yalm limit was built for the wrong running theory;
-- with the release leak fixed in 1.7.6 it only refused
-- clicks that used to work from his usual spot.
--
-- KupoKit v1.7.6 (2026-11-19): RUNNING OFF SOLVED, for
-- real this time - the evidence pinned it. CHANGE / GEAR
-- / STOP hide the panel on the mouse PRESS; the handler
-- checked "is the panel visible" before claiming the
-- RELEASE, so every footer click's release fell through
-- to the game and clicked the world, and the game ran
-- the character to it. Job picks never hide the panel,
-- which is why they never ran. Fix: a release that
-- completes a panel press is claimed before the
-- visibility check, and panel_hide no longer clears the
-- press state. The 1.7.3/1.7.4 Moogle distance guards
-- stay - they correctly stop far-away chains - but they
-- were never the running cause.
--
-- KupoKit v1.7.5 (2026-11-19): DIAGNOSTIC build for the
-- running-off hunt. //kk mouselog turns on a one-line
-- chat record of every mouse event the panel sees
-- (type, position, what part of the panel it hit, what
-- the handler held). Alex's report: the run starts on
-- the RELEASE of a footer-button click - the handler
-- code claims that release, so the real event stream
-- is the evidence that settles it.
--
-- KupoKit v1.7.4 (2026-11-19): arm's reach only. The
-- 1.7.3 guard used the ~6-yalm talk range, but the game
-- walks you to a Moogle talked to from ANYWHERE in that
-- range - Change/Gear still set Alex walking. Now every
-- Moogle poke (Porter flows and the job change alike)
-- refuses beyond ~3 yalms, where a talk is just a step.
-- Note: Stop cannot recall a poke already sent - the
-- walk it started always finishes; at 3 yalms it is a
-- step, not a run.
--
-- KupoKit v1.7.3 (2026-11-19): no more running off.
-- Talking to a Moogle from a distance makes the game
-- walk you over to it - KupoKit now refuses to start a
-- chain, deposit or retrieve when the Porter Moogle is
-- more than about 6 yalms away. Stand next to it first.
--
-- KupoKit v1.7.2 (2026-11-19): the tuck now takes the
-- Perfect Lucky Egg too - it is an ammo-slot piece the
-- ammo-only rule used to leave behind. Also carries the
-- fixed SMN panel button (the M in the banner art).
--
-- KupoKit v1.6.3 (2026-11-19): panel clicks follow the
-- JobHUDs pattern exactly - a press the panel takes is
-- paired with its own release (claimed wherever it
-- lands, so the game never acts on a panel click), and
-- plain moves over the panel are NOT claimed (1.6.2
-- claimed them, and clicks lost precision and the
-- footer buttons stopped answering).
--
-- KupoKit v1.7.0 (2026-11-19): the open pulls all slips,
-- the close stores all slips (Alex's ruling). The Active
-- chain opens by pulling every storage slip from the Mog
-- Case into Inventory, and its closing tuck now also
-- stores every slip in Inventory back into the Case.
--
-- KupoKit v1.6.2 (2026-11-19): the picker now swallows
-- EVERY mouse event that lands on it - press, release,
-- double-click, right button, wheel - the way the
-- JobHUDs do. 1.6.1 claimed the press but let the
-- release through to the game, and clicks on the panel
-- could set the character running.
--
-- KupoKit v1.6.1 (2026-11-19): the picker opens with no
-- picks made - CHANGE starts dim and does nothing until
-- a main and a sub are clicked (1.6.0 pre-picked the
-- current pair, so CHANGE opened armed).
--
-- KupoKit v1.6.0 (2026-11-19): CHANGE / GEAR / STOP are
-- picture buttons now (gradient, gold border - drawn for
-- the panel), and the corner-drag resize is gone: the
-- mouse wheel is the one resize, as Alex ruled.
--
-- KupoKit v1.5.1 (2026-11-19): wheel resize for the
-- picker - scroll the mouse wheel over the panel to scale
-- it, the way the JobHUDs panels do (the corner drag from
-- 1.5.0 stays as the second way).
--
-- KupoKit v1.5.0 (2026-11-19): picker fixes from the
-- first in-game look - the button prims rendered at their
-- PNGs' native size and overlapped because the creation
-- sequence missed set_fit_to_texture(false), the call
-- every JobHUDs banner makes after create; the header now
-- spans the panel so the X sits on its hit-zone; and the
-- panel resizes by dragging its bottom-right corner,
-- like the HUDs.
--
-- KupoKit v1.4.0 (2026-11-19): the picker buttons are
-- pictures now - each job's button shows the lettering
-- from its JobHUDs banner (KupoKit/buttons/<JOB>.png;
-- fresh art can replace them later, same files). Picked
-- jobs tint gold (main) and sky (sub); locked jobs dim.
-- A missing button file falls back to the plain text cell.
--
-- KupoKit v1.3.0 (2026-11-19): picker restyle + STOP
-- button, from Alex's first live look at the panel - gold
-- header, ice job names on slate, sky sub, green CHANGE,
-- ice GEAR, coral STOP (the JobHUDs house colors), and a
-- STOP button that halts whatever run is in progress.
--
-- KupoKit v1.2.0 (2026-11-19): the on-screen job picker
-- (Alex's pick for the next step). //kk panel opens a
-- clickable grid: click a job for MAIN, click another for
-- SUB, click CHANGE and the proven native change + gear
-- chain runs; GEAR runs the chain for the job you are on.
-- The header drags the panel; jobs the game positively
-- reports as locked show dim and refuse clicks.
--
-- KupoKit v1.1.2 (2026-11-19): second fix from the first
-- live tests - the Moogle finder took whatever a by-name
-- lookup returned, and Rabao has TWO Nomad Moogles: it got
-- the far one and refused the change in Alex's usual spot.
-- The finder now scans the whole mob array and takes the
-- NEAREST change Moogle within the 6-yalm reach.
--
-- KupoKit v1.1.1 (2026-11-19): fix from the first live 1.1
-- test - the unlocked-job check read player.jobs by numeric
-- job id, but Windower keys that table by job ABBREVIATION
-- (player.jobs.THF), so every target read as locked and the
-- change was refused before anything was sent. The check now
-- reads by abbreviation, and only refuses on a positively
-- known locked job: an absent or unreadable entry is not
-- proof of a lock - the 12s confirm poll remains the judge.
--
-- KupoKit v1.1.0 (2026-11-19): the job change is NATIVE now.
-- //kk MAIN/SUB no longer needs the JobChange addon - KupoKit
-- sends the job-change packets itself, using the recipe from
-- the 2026-11-15 dissection of JobChange 1.0.4 (implemented
-- here, not copied): poke a Nomad/Pilgrim Moogle (0x01A) and
-- swallow its 0x02E reply so no menu opens, solve both target
-- slots at once (temp starter job where a target sits in the
-- other slot), then one 0x100 packet per step, 0.5s apart.
-- The poll-confirm, 12s abort and GearSwap settle from 1.0
-- are unchanged. Everything below the v1.0.0 header is the
-- 1.0 history.
--
-- KupoKit.lua  v1.0.0  (1.0 release, 2026-11-19 - the addon
-- formerly shipped as SlipSweep v0.9.x; Alex named the 1.0
-- release KupoKit on 2026-11-18. Commands are //kupokit and
-- //kk; the chat tag is [KupoKit]. What 1.0 changes:
-- * //kk MAIN/SUB (new): one combined job change through the
--   JobChange addon (//jc MAIN/SUB - the only safe form, per
--   the 2026-11-15 dissection), pre-flight checks, a
--   poll-confirm that the change landed (12s abort), a 2s
--   GearSwap settle, then the Active chain for the MAIN job.
-- * Slip auto-buy is CUT for 1.0 (Alex's ruling 2026-11-19):
--   the buy-menu pick encoding was never cracked (Slip 01
--   bought at pick 1, Slip 19 read as a composite code), so
--   //kk active keeps naming missing slips and you hand-buy
--   them at the Moogle (1,000 gil each). //kk buy returns
--   in 1.1 once the encoding is cracked.
-- * Menu logging is behind //kk menulog (default OFF): the
--   v0.8.9 diagnostic diary no longer fills the chat log.
--   The menu sensor itself still runs - claiming menus is
--   load-bearing; only the narration is toggled.
-- * Approvals and cannot-be-stored lists saved by SlipSweep
--   are imported on first load, so nobody re-approves.
-- * //kk active BLM works: the dispatch gains the same
--   BLM special-case its sibling commands already carry
--   (ALL_JOBS has lacked BLM since v0.8.8 by design).
-- Everything else is the v0.9.8 engine unchanged: derivation
-- + draft-and-approve, the Active chain, and the
-- cannot-be-stored skip clause.
--
-- ===== v0.9.x history (as SlipSweep) =====
-- SlipSweep.lua  v0.9.8  (v0.9.7 plus the cannot-be-stored
-- clause, Alex's direction 2026-11-19 after Zak's first run
-- stopped dead on a trial piece: a deposit trade the Moogle
-- refuses CLEAN - slip still in Inventory, every piece of
-- the batch still there, nothing half-moved - no longer
-- stops the run. A multi-piece batch is retried one piece
-- at a time to find the blocker; a piece that fails alone
-- (on a trial, augmented, or otherwise unstorable) is
-- named, left in the bags, remembered in the character's
-- saved cannot-be-stored list, and skipped - the deposit
-- and the Active chain move on to the next kit. The list
-- is left out of every later deposit queue from the start
-- and //slip clearskips forgets it. A failure that is NOT
-- clean (the slip gone, or some pieces moved and others
-- not) still stops cold, exactly as before. Everything
-- else is exactly v0.9.7.)
-- v0.9.6  (v0.9.5 plus slip auto-buy,
-- Alex's direction 2026-11-18: "add auto-buying of all the
-- slips if any are unowned", Zak as the first live test.
-- New //slip buy: standing at a Porter Moogle (or the
-- Pilgrim Moogle in Sheol Gaol), SlipSweep checks all 33
-- storage slips against your bags and buys every one you
-- do not carry, 1,000 gil each. //slip active runs the
-- same check and prints a one-line notice naming any
-- missing slips - the chain itself is unchanged and
-- starts either way; kits for missing slips cannot run
-- until they are bought. The buyer opens the Moogle conversation
-- with a 0x01A poke (the JobChange pattern), claims the
-- session's 0x034 menus like the retrieval engine does,
-- answers with 0x05B selections, and verifies each
-- purchase by re-scanning the bags before moving to the
-- next slip; any menu it cannot place, any timeout, or a
-- slip that does not arrive stops it with the standard
-- exit answer and a printed buy log naming every menu it
-- met. The two option picks (main-menu buy option,
-- confirm yes) are the first options - first-live-test
-- constants in the Buyer section, so a wrong pick is a
-- one-line fix once Zak's buy log comes back. Everything
-- else is exactly v0.9.5; approved lists carry over.)
-- v0.9.5  (v0.9.4 plus Odyssey Sheol Gaol
-- support, Alex's direction 2026-11-18: inside Gaol the slip
-- service stands next to the Pilgrim Moogle, the same pairing
-- as his Mhaura spot (Pilgrim covers the Nomad Moogle's role,
-- and a Porter Moogle is inside too). The four engines (chain
-- gate, deposit, retrieve, probe) now find their Moogle
-- through one finder that accepts a Porter Moogle or a
-- Pilgrim Moogle, Porter first when both are in range, so one
-- build works in town and in Gaol - and the post-1.0 panel,
-- which drives this same chain, inherits both places for
-- free. Menu claiming is unchanged: only the slip menus
-- (337 store / 338 retrieve) from the traded Moogle are ever
-- claimed, so the Pilgrim Moogle's other menus (job change,
-- shop, augments) are never touched. Everything else is
-- exactly v0.9.4; approved lists carry over.)
-- v0.9.4  (v0.9.3 plus the simpler update flow
-- Alex approved 2026-11-17: approved lists now keep themselves
-- current. Whenever the files are re-scanned (first derivation
-- command of a session, or //slip refresh), the fresh draft is
-- compared with the approved list. Pieces only ADDED apply
-- themselves with a one-line note - protecting more gear can
-- only ever park less, so no human look is needed. Any piece
-- that would LOSE protection is never applied silently: the
-- change waits as a pending delta, //slip review shows just
-- the changed lines (+ added / - would lose protection), and
-- //slip approve accepts it. The one-time first approval per
-- character is unchanged. Everything else is exactly v0.9.3,
-- ZBrain skip included; approved lists carry over.)
-- v0.9.3  (v0.9.2 plus Alex's direction of
-- 2026-11-17: the derivation scan IGNORES ZBrain files. Moon's
-- DRK list picked up stale tiers (Fall. Fin. Gaunt. +3, Ig.
-- Flanchard +3) from his ZBrain overlay file - gear he had
-- already upgraded - because the scan followed his job file's
-- include of it. ZBrain is a shared system with its own gear
-- tables; the player's own job files are the only source of
-- truth. Any include/require whose name contains "zbrain" (or
-- "zaerus", ZBrain's earlier name) is now skipped, and the skip
-- is counted and reported in //slip review and //slip refresh.
-- Everything else is exactly v0.9.2; approved lists carry over,
-- and a //slip refresh + approve rebuilds any list a ZBrain
-- file had fed.)
-- v0.9.2  (v0.9.1 plus the save-path fix found on
-- Moon's first 0.9.1 run, 2026-11-17: approved lists save into a
-- data folder inside the addon folder, but a fresh install had no
-- such folder, so the save failed and approvals lasted only for
-- the session. (1) save_deriv now creates the data folder when
-- the first write fails (dir_exists / create_dir, lfs fallback)
-- and retries once; the package also ships the folder. (2) The
-- save messages are honest: save_deriv reports whether the write
-- landed, and approve / add / never only claim "(saved)" when it
-- did - v0.9.1 printed the saved line even after a failed write.
-- (3) Derivation messages print the running version instead of a
-- hardcoded one. Engines, derivation and the gate are otherwise
-- exactly v0.9.1; lists approved under v0.9.0/v0.9.1 carry over.)
-- v0.9.1  (v0.9.0 plus the two ports from the Stef
-- line, live-proven there on 2026-11-16: (1) the menu logging from
-- v0.8.9 - every menu packet (0x034) that arrives while an engine
-- or the Active chain runs is printed with its menu id and what
-- was running; print only, kept in every build until 1.0; and
-- (2) the v0.8.10 fix - when the deposit branch claims its store
-- menu (337) it now also ANSWERS it with the standard exit answer,
-- closing the Moogle conversation on the server instead of
-- leaving it half-open to swallow the next kit's trades and hold
-- the player in the event. Derivation, draft-and-approve, the
-- report-only gate and all engines are otherwise exactly v0.9.0;
-- lists approved under v0.9.0 carry over unchanged.)
-- v0.9.0  (the any-player build: TEXT-SCAN DERIVATION,
-- DRAFT-AND-APPROVE, REPORT-ONLY FIRST RUN, NEVER-PARK. Each job's
-- used-list is derived from the player's own GearSwap job files, read
-- as TEXT only - player files are never loaded or executed. A real
-- Lua lexer extracts every string constant (include/require files
-- followed inside the same data folder), the constants are matched
-- against the effective slip map, and the armor-family lists are
-- unioned in, the same recipe the embedded table was built with.
-- Derived lists are drafts, saved per character once approved; the
-- engines trust approved lists. A draft that exactly matches the
-- embedded list auto-approves (the oracle rule). Until a job is
-- approved, //slip active for it prints the model and moves nothing.
-- //slip review / approve / refresh / add manage the lists, and
-- //slip never <item> keeps a piece out of every deposit queue.
-- Staging, deposit, retrieve, probe, tuck and chain behavior are
-- unchanged from v0.8.8.)
-- SlipSweep.lua  v0.8.8  (one change, from the 2026-11-15 live
-- BRD -> WAR run on v0.8.7: the chain parked kits fine, but three
-- times Alex had to press Enter on the Porter Moogle dialogue, each
-- stall surfacing right at a kit transition following a deposit -
-- the last chat line before a stall was "Chain: parking the Slip
-- NN kit", printed the same second as the previous kit's "Deposit
-- done". The deposit engine never claimed its store menu: it
-- injects the 0x036 trade and verifies by bag scans, sending no
-- 0x05B at all, and deposits complete server-side with the menu
-- un-answered - but the un-claimed incoming 0x034 (Menu ID 337)
-- still reached the client and opened the Moogle's event/dialogue
-- state, which lingered into the next kit. The incoming-chunk
-- handler now claims a 337 packet while a deposit is running
-- (target-checked against the deposit's Moogle, the same
-- nil-tolerant check the 338 claims use) and blocks it; nothing
-- else changes - no answers sent, deposit verify untouched,
-- retrieval/probe 338 claims untouched, and manual //slip deposit
-- gains the same claim since it uses the same engine state.
-- v0.8.7  (one change, from the 2026-11-14 late live
-- runs on v0.8.6: DUPLICATE POISONING. The runtime map made the
-- deposit queues much larger, and Slip 06's kit held bag copies of
-- pieces already stored on Slip 06. The Porter Moogle processes a
-- trade in order, stores the pieces before the duplicate, refuses
-- at the duplicate ("already taking care of that item") and never
-- processes the rest - so the deposit verify failed and the chain
-- stopped, run after run, with staging having already pulled the
-- kit into Inventory (a 7-piece trade stored exactly one piece;
-- the next run's batch stored zero). The v0.8.2 skip only rescues
-- single-piece batches. The Active chain now PROBES each kit's
-- slip before staging it: the slip is pulled into Inventory if
-- needed, traded ALONE, the retrieve menu's stored-item bitmask is
-- read with the same v0.8.5 logic retrieval uses, and the session
-- is exited without picking anything. Kit pieces the bitmask shows
-- already stored are left out of the kit, named in a Deposit note
-- and carried in the chain's skipped accounting, so the trade that
-- follows holds no duplicate for the Moogle to stop at. If the
-- probe cannot complete (no menu, no packets library, no Moogle,
-- unreadable bitmask), the kit deposits UNFILTERED exactly as
-- v0.8.6 did - the probe never becomes a new failure mode, and the
-- v0.8.2 note/stop remains the backstop on that path. Manual
-- //slip stage and //slip deposit are unchanged.
-- v0.8.6  (three changes, all from the 2026-11-14/15
-- live runs. FIRST: the slip map is no longer only the embedded
-- tables. v0.8.5's first live retrieval read Slip 30's stored-item
-- bitmask with positions taken from BG-Wiki page order and picked
-- Pelt. Cuissots +3 instead of Chass. Tricorne +3 - the wiki's
-- display order is not the game's bit order on that slip. At load
-- the addon now also derives slip membership and positions from
-- Windower's own slips library (the resource-driven one
-- PorterPacker uses: slips.items keyed by slip item id, list
-- index - 1 = the item's bit position) and unions it OVER the
-- embedded tables: runtime positions win on conflict, embedded
-- entries fill any gaps, and a library that is missing or
-- implausibly small (under 30 slips or 1000 items) is ignored
-- wholesale, leaving the embedded map in charge. The effective map
-- drives deposit candidates, the retrieve queue and the bitmask
-- logic alike; LUA_USED_SLIP protection lists stay embedded.
-- SECOND: the embedded universe itself was matched from a Nov 7
-- //gs export, which is blind to slip contents and to bags the
-- client had not loaded - long-owned pieces it never contained
-- (Jhakri Coronal +1, Mummu Bonnet +1, Tali'ah Turban +1, the
-- Slip 23 Ambuscade +1s) were invisible to the addon, unparkable
-- and unretrievable; the runtime union covers every piece the
-- library lists, so they behave like everything else. THIRD: a
-- run no longer leaves the gear it touched sitting in Inventory.
-- The Active chain gains a final TUCK phase (deposit -> retrieve
-- -> tuck -> the same done summary) and a standalone //slip tuck:
-- equipment in Inventory (count 1, not equipped, equippable
-- somewhere other than the ammo slot per the item's resource
-- slots; storage slips never move) is tucked into Wardrobes 1-8
-- in order, first with free space, one verified move at a time -
-- via windower.ffxi.move_item where the client offers it, else
-- the 0x029 move packet Organizer uses, else the tuck reports
-- itself unavailable and the chain completes anyway. A move that
-- fails its verify is retried once, then left with a note; tuck
-- failures never fail the chain. v0.8.5: (2026-11-14 live SAM run,
-- two fixes. FIRST: the chain now PARKS BEFORE IT PULLS (Alex's
-- direction) - v0.8.4
-- retrieved first; ~24 SAM pieces flooded Inventory down to 1 free
-- slot, the deposit phase then refused its first kit on space, and
-- the previous job's gear was never parked. Deposit candidates,
-- batch staging, the space guard and the skip accounting are
-- unchanged - only the phase order flipped, so the freed space is
-- what retrieval lands in. SECOND: retrieval no longer MODELS what
-- a slip holds. The old model (the slip's mapped pieces minus
-- whatever is in bags, in wiki order) diverged from real slips -
-- pieces stored in the old-map era sit at positions the model does
-- not expect - so modeled pick indices landed on neighbours and
-- the adapt-and-continue logic cascaded: the SAM run pulled ~10
-- pieces SAM does not field (Thunder Hammer, Iapetus, Tauret,
-- Kaja Katana, Slip 03 accessories...). The session now reads the
-- slip's ACTUAL contents from the menu packet's stored-item
-- bitmask (raw 0x034 bytes 8..31, one bit per item in the slip's
-- full list, bit i = the item at ORDER_IN_SLIP i - the
-- PorterPacker pattern), picks by set-bit rank, and if a different
-- piece than the selected one arrives the run ABORTS instead of
-- adapting: contents that disagree with the bitmask cannot be
-- trusted, and guessing is how the cascade happened. If the mask
-- shows none of the wanted pieces stored, the session exits
-- cleanly, the slip is reported as nothing-to-retrieve, and the
-- chain moves on (the slip is not retried within that chain).
-- Bit tests are arithmetic - no bit-library dependency; a packet
-- too short to hold the mask leaves the modeled contents in place
-- as a fallback. v0.8.4: (2026-11-14 live run, Alex's catch: the chain
-- tried to park gear his RNG actually fields. Stef_RNG.lua fields
-- 'Arc. Jerkin +4', 'Arcadian Beret +4' and 'Orion Bracers +4' through
-- gear variables (gear.ArcadianJerkin = 'Arc. Jerkin +4', then
-- body=gear.ArcadianJerkin in the sets), and the original LUA_USED_SLIP
-- list-builder's parse never saw those strings - RNG's list held 14
-- pieces, none of them the three. The Orion Bracers +4 were deposited
-- onto Slip 32 as an unprotected candidate before the Jerkin's failed
-- staging pull exposed the gap. LUA_USED_SLIP is now regenerated for
-- all 22 jobs as (every string constant in his live Stef_<JOB>.lua
-- that names a slip-map piece, read with the real Lua lexer) UNION
-- (the v0.3.3 family lists - that union is load-bearing and stays;
-- Arc. Socks +4 remains in RNG's list through it). 43 fielded pieces
-- were missing across 13 jobs (BLM alone had 15); RNG is now 17. The
-- slip map itself was always right and is untouched - 180 pieces.
-- Second fix, same night: twice a wardrobe pull failed its arrival
-- verify and stopped the chain (Ethereal Tachi, then the Jerkin)
-- while ~65 other pulls in the same runs landed, and moving the piece
-- by hand worked instantly. Staging now waits ~2 seconds, re-scans,
-- and retries a failed piece's move ONCE before stopping; a piece
-- found in Inventory on the re-scan counts as arrived, and a second
-- failure stops with the same message as before.
-- v0.8.3: the chain stages and deposits one trade batch at a time -
-- the slip + up to 7 pieces - looping inside the kit until it is
-- fully parked, so any kit fits in ~8 free slots; the space guard is
-- per batch and still refuses before anything is moved; manual
-- //slip stage and //slip deposit are unchanged (a manual deposit
-- still takes the whole staged kit). v0.8.2: a single-piece deposit
-- the Porter Moogle refuses as already stored ("Kupo? I'm already
-- taking care of that item for you.") counts as already parked, the
-- piece is noted and skipped, and the chain moves on. Retrieval
-- still wants only LUA_USED_SLIP; the family-expanded USED_SLIP
-- table stays removed, and the 7 false squash-pass map entries stay
-- unmapped)
-- Parks the non-focus jobs' slippable gear on Porter Moogle storage slips.
-- Focus jobs (never parked) are yours to name in the FOCUS table below.
_addon.name = "KupoKit"
_addon.version = "2.0.20"
_addon.author = "Stef"
_addon.commands = {"kupokit", "kk"}

local SLIP_OF = {
  ["Loquac. Earring"] = 2,
  ["Brutal Earring"] = 2,
  ["Per. Lucky Egg"] = 3,
  ["Twinned Shield"] = 3,
  ["Twinned Blade"] = 3,
  ["Iapetus"] = 3,
  ["Thunder Hammer"] = 3,
  ["Tokkosho"] = 3,
  ["Rep. Plat. Medal"] = 3,
  ["Elite Royal Collar"] = 3,
  ["Sibyl Scarf"] = 3,
  ["Chac-chacs"] = 3,
  ["Oshasha's Treatise"] = 3,
  ["Gallant Gauntlets"] = 4,
  ["Vis. Armet +1"] = 5,
  ["Melee Crown"] = 6,
  ["Melee Cyclas"] = 6,
  ["Melee Hose"] = 6,
  ["Valor Leggings"] = 6,
  ["Sao. Haidate +1"] = 7,
  ["Bale Sollerets"] = 8,
  ["Creed Cuirass +2"] = 10,
  ["San d'Orian Flag"] = 11,
  ["Jeunoan Flag"] = 11,
  ["Destrier Beret"] = 11,
  ["Laksa. Bottes"] = 15,
  ["Rev. Coronet +1"] = 16,
  ["Rev. Breeches +1"] = 16,
  ["Rev. Leggings +1"] = 16,
  ["Plun. Armlets"] = 17,
  ["Plun. Poulaines"] = 17,
  ["Hes. Gloves +1"] = 18,
  ["Cab. Surcoat +1"] = 18,
  ["Cab. Gauntlets +1"] = 18,
  ["Cab. Breeches +1"] = 18,
  ["Bihu Cuffs +1"] = 18,
  ["Bihu Cannions +1"] = 18,
  ["Ptero. Mail +1"] = 18,
  ["Lanun Trews +1"] = 18,
  ["Pitre Tobe +1"] = 18,
  ["Vana'clock"] = 19,
  ["Heartbeater"] = 19,
  ["Sproutling Board"] = 19,
  ["Wizardess Board"] = 19,
  ["Skulk. Poulaines"] = 20,
  ["Chevalier's Armet"] = 20,
  ["Karagoz Scarpe"] = 20,
  ["Floral Hagoita"] = 22,
  ["Esoteric Athame"] = 22,
  ["Wh. Rarab Cap +1"] = 22,
  ["Prismatic Chest"] = 22,
  ["Ark Shield"] = 22,
  ["Sulev. Gauntlets +2"] = 23,
  ["Sulev. Cuisses +2"] = 23,
  ["Inyanga Jubbah +2"] = 23,
  ["Inyan. Dastanas +2"] = 23,
  ["Inyanga Shalwar +2"] = 23,
  ["Meghanada Visor +2"] = 23,
  ["Meg. Cuirie +2"] = 23,
  ["Meg. Gloves +2"] = 23,
  ["Meg. Chausses +2"] = 23,
  ["Meg. Jam. +2"] = 23,
  ["Flam. Zucchetto +2"] = 23,
  ["Flam. Gambieras +2"] = 23,
  ["Mummu Wrists +2"] = 23,
  ["Mummu Kecks +2"] = 23,
  ["Mummu Gamash. +2"] = 23,
  ["Dullahan Shield"] = 23,
  ["Dullahan Axe"] = 23,
  ["Helgoland"] = 23,
  ["Theo. Bliaut +2"] = 24,
  ["Wakido Kabuto +2"] = 24,
  ["Wakido Haidate +2"] = 24,
  ["Assim. Bazu. +2"] = 24,
  ["Rune. Bandeau +2"] = 24,
  ["Rune. Trousers +2"] = 24,
  ["Runeist Bottes +2"] = 24,
  ["Th. Pant. +3"] = 25,
  ["Vis. Mail +3"] = 25,
  ["Vis. Fng. Gaunt. +3"] = 25,
  ["Laksa. Frac +3"] = 25,
  ["Runeist Coat +3"] = 25,
  ["Runeist Mitons +3"] = 25,
  ["Agoge Mask +3"] = 27,
  ["Agoge Lorica +3"] = 27,
  ["Agoge Mufflers +3"] = 27,
  ["Agoge Calligae +3"] = 27,
  ["Hes. Gaiters +3"] = 27,
  ["Piety Pantaln. +3"] = 27,
  ["Piety Duckbills +3"] = 27,
  ["Arch. Petasos +3"] = 27,
  ["Arch. Coat +3"] = 27,
  ["Arch. Gloves +3"] = 27,
  ["Arch. Tonban +3"] = 27,
  ["Arch. Sabots +3"] = 27,
  ["Cab. Coronet +3"] = 27,
  ["Bihu Roundlet +3"] = 27,
  ["Sakonji Domaru +3"] = 27,
  ["Sakonji Kote +3"] = 27,
  ["Sakonji Haidate +3"] = 27,
  ["Sak. Sune-Ate +3"] = 27,
  ["Ptero. Mail +3"] = 27,
  ["Ptero. Brais +3"] = 27,
  ["Lanun Tricorne +3"] = 27,
  ["Lanun Frac +3"] = 27,
  ["Lanun Gants +3"] = 27,
  ["Lanun Bottes +3"] = 27,
  ["Fu. Bandeau +3"] = 27,
  ["Futhark Coat +3"] = 27,
  ["Futhark Mitons +3"] = 27,
  ["Futhark Trousers +3"] = 27,
  ["Futhark Boots +3"] = 27,
  ["Tauret"] = 28,
  ["Naegling"] = 28,
  ["Lycurgos"] = 28,
  ["Shining One"] = 28,
  ["Kaja Katana"] = 28,
  ["Maxentius"] = 28,
  ["Pel. Vambraces +2"] = 29,
  ["Pelt. Schynbalds +2"] = 29,
  ["Boii Mask +3"] = 30,
  ["Boii Lorica +3"] = 30,
  ["Boii Mufflers +3"] = 30,
  ["Boii Cuisses +3"] = 30,
  ["Boii Calligae +3"] = 30,
  ["Bhikku Crown +3"] = 30,
  ["Bhikku Cyclas +3"] = 30,
  ["Bhikku Gloves +3"] = 30,
  ["Bhikku Hose +3"] = 30,
  ["Bhikku Gaiters +3"] = 30,
  ["Ebers Cap +3"] = 30,
  ["Ebers Bliaut +3"] = 30,
  ["Ebers Mitts +3"] = 30,
  ["Ebers Pant. +3"] = 30,
  ["Ebers Duckbills +3"] = 30,
  ["Wicce Petasos +3"] = 30,
  ["Wicce Coat +3"] = 30,
  ["Wicce Gloves +3"] = 30,
  ["Wicce Chausses +3"] = 30,
  ["Wicce Sabots +3"] = 30,
  ["Fili Calot +3"] = 30,
  ["Fili Hongreline +3"] = 30,
  ["Fili Manchettes +3"] = 30,
  ["Fili Rhingrave +3"] = 30,
  ["Fili Cothurnes +3"] = 30,
  ["Amini Caban +3"] = 30,
  ["Amini Glove. +3"] = 30,
  ["Amini Bragues +3"] = 30,
  ["Amini Bottillons +3"] = 30,
  ["Kasuga Kabuto +3"] = 30,
  ["Kasuga Domaru +3"] = 30,
  ["Kasuga Kote +3"] = 30,
  ["Kasuga Haidate +3"] = 30,
  ["Kas. Sune-Ate +3"] = 30,
  ["Pelt. Mezail +3"] = 30,
  ["Pelt. Plackart +3"] = 30,
  ["Pel. Vambraces +3"] = 30,
  ["Pelt. Cuissots +3"] = 30,
  ["Chass. Tricorne +3"] = 30,
  ["Chasseur's Frac +3"] = 30,
  ["Chasseur's Gants +3"] = 30,
  ["Chas. Culottes +3"] = 30,
  ["Chass. Bottes +3"] = 30,
  ["Erilaz Galea +3"] = 30,
  ["Erilaz Surcoat +3"] = 30,
  ["Erilaz Gauntlets +3"] = 30,
  ["Eri. Leg Guards +3"] = 30,
  ["Erilaz Greaves +3"] = 30,
  ["Ethereal Tachi"] = 31,
  ["Abyssal Mask"] = 31,
  ["Theo. Duckbills +4"] = 32,
  ["Spae. Coat +4"] = 32,
  ["Brioso Roundlet +4"] = 32,
  ["Brioso Just. +4"] = 32,
  ["Brioso Cuffs +4"] = 32,
  ["Brios. Cann. +4"] = 32,
  ["Brioso Slippers +4"] = 32,
  ["Orion Beret +4"] = 32,
  ["Orion Bracers +4"] = 32,
  ["Wakido Kote +4"] = 32,
  ["Wakido Sune. +4"] = 32,
  ["Piety Cap +4"] = 33,
  ["Piety Bliaut +4"] = 33,
  ["Piety Mitts +4"] = 33,
  ["Bihu Just. +4"] = 33,
  ["Bihu Slippers +4"] = 33,
  ["Arcadian Beret +4"] = 33,
  ["Arc. Jerkin +4"] = 33,
  ["Arc. Braccae +4"] = 33,
  ["Arc. Socks +4"] = 33,
}

local ORDER_IN_SLIP = {
  ["Loquac. Earring"] = 101,
  ["Brutal Earring"] = 102,
  ["Per. Lucky Egg"] = 97,
  ["Twinned Shield"] = 98,
  ["Twinned Blade"] = 99,
  ["Iapetus"] = 101,
  ["Thunder Hammer"] = 107,
  ["Tokkosho"] = 109,
  ["Rep. Plat. Medal"] = 112,
  ["Elite Royal Collar"] = 113,
  ["Sibyl Scarf"] = 114,
  ["Chac-chacs"] = 115,
  ["Oshasha's Treatise"] = 116,
  ["Gallant Gauntlets"] = 32,
  ["Vis. Armet +1"] = 65,
  ["Melee Crown"] = 5,
  ["Melee Cyclas"] = 6,
  ["Melee Hose"] = 8,
  ["Valor Leggings"] = 34,
  ["Sao. Haidate +1"] = 58,
  ["Bale Sollerets"] = 39,
  ["Creed Cuirass +2"] = 31,
  ["San d'Orian Flag"] = 12,
  ["Jeunoan Flag"] = 15,
  ["Destrier Beret"] = 172,
  ["Laksa. Bottes"] = 84,
  ["Rev. Coronet +1"] = 30,
  ["Rev. Breeches +1"] = 33,
  ["Rev. Leggings +1"] = 34,
  ["Plun. Armlets"] = 27,
  ["Plun. Poulaines"] = 29,
  ["Hes. Gloves +1"] = 7,
  ["Cab. Surcoat +1"] = 31,
  ["Cab. Gauntlets +1"] = 32,
  ["Cab. Breeches +1"] = 33,
  ["Bihu Cuffs +1"] = 47,
  ["Bihu Cannions +1"] = 48,
  ["Ptero. Mail +1"] = 66,
  ["Lanun Trews +1"] = 83,
  ["Pitre Tobe +1"] = 86,
  ["Vana'clock"] = 16,
  ["Heartbeater"] = 70,
  ["Sproutling Board"] = 97,
  ["Wizardess Board"] = 104,
  ["Skulk. Poulaines"] = 29,
  ["Chevalier's Armet"] = 30,
  ["Karagoz Scarpe"] = 89,
  ["Floral Hagoita"] = 2,
  ["Esoteric Athame"] = 73,
  ["Wh. Rarab Cap +1"] = 104,
  ["Prismatic Chest"] = 148,
  ["Ark Shield"] = 178,
  ["Sulev. Gauntlets +2"] = 12,
  ["Sulev. Cuisses +2"] = 13,
  ["Inyanga Jubbah +2"] = 41,
  ["Inyan. Dastanas +2"] = 42,
  ["Inyanga Shalwar +2"] = 43,
  ["Meghanada Visor +2"] = 55,
  ["Meg. Cuirie +2"] = 56,
  ["Meg. Gloves +2"] = 57,
  ["Meg. Chausses +2"] = 58,
  ["Meg. Jam. +2"] = 59,
  ["Flam. Zucchetto +2"] = 85,
  ["Flam. Gambieras +2"] = 89,
  ["Mummu Wrists +2"] = 117,
  ["Mummu Kecks +2"] = 118,
  ["Mummu Gamash. +2"] = 119,
  ["Dullahan Shield"] = 166,
  ["Dullahan Axe"] = 170,
  ["Helgoland"] = 173,
  ["Theo. Bliaut +2"] = 11,
  ["Wakido Kabuto +2"] = 55,
  ["Wakido Haidate +2"] = 58,
  ["Assim. Bazu. +2"] = 77,
  ["Rune. Bandeau +2"] = 105,
  ["Rune. Trousers +2"] = 108,
  ["Runeist Bottes +2"] = 109,
  ["Th. Pant. +3"] = 13,
  ["Vis. Mail +3"] = 66,
  ["Vis. Fng. Gaunt. +3"] = 67,
  ["Laksa. Frac +3"] = 81,
  ["Runeist Coat +3"] = 106,
  ["Runeist Mitons +3"] = 107,
  ["Agoge Mask +3"] = 0,
  ["Agoge Lorica +3"] = 1,
  ["Agoge Mufflers +3"] = 2,
  ["Agoge Calligae +3"] = 4,
  ["Hes. Gaiters +3"] = 9,
  ["Piety Pantaln. +3"] = 13,
  ["Piety Duckbills +3"] = 14,
  ["Arch. Petasos +3"] = 15,
  ["Arch. Coat +3"] = 16,
  ["Arch. Gloves +3"] = 17,
  ["Arch. Tonban +3"] = 18,
  ["Arch. Sabots +3"] = 19,
  ["Cab. Coronet +3"] = 30,
  ["Bihu Roundlet +3"] = 45,
  ["Sakonji Domaru +3"] = 56,
  ["Sakonji Kote +3"] = 57,
  ["Sakonji Haidate +3"] = 58,
  ["Sak. Sune-Ate +3"] = 59,
  ["Ptero. Mail +3"] = 66,
  ["Ptero. Brais +3"] = 68,
  ["Lanun Tricorne +3"] = 80,
  ["Lanun Frac +3"] = 81,
  ["Lanun Gants +3"] = 82,
  ["Lanun Bottes +3"] = 84,
  ["Fu. Bandeau +3"] = 105,
  ["Futhark Coat +3"] = 106,
  ["Futhark Mitons +3"] = 107,
  ["Futhark Trousers +3"] = 108,
  ["Futhark Boots +3"] = 109,
  ["Tauret"] = 9,
  ["Naegling"] = 14,
  ["Lycurgos"] = 29,
  ["Shining One"] = 39,
  ["Kaja Katana"] = 43,
  ["Maxentius"] = 54,
  ["Pel. Vambraces +2"] = 67,
  ["Pelt. Schynbalds +2"] = 69,
  ["Boii Mask +3"] = 0,
  ["Boii Lorica +3"] = 1,
  ["Boii Mufflers +3"] = 2,
  ["Boii Cuisses +3"] = 3,
  ["Boii Calligae +3"] = 4,
  ["Bhikku Crown +3"] = 5,
  ["Bhikku Cyclas +3"] = 6,
  ["Bhikku Gloves +3"] = 7,
  ["Bhikku Hose +3"] = 8,
  ["Bhikku Gaiters +3"] = 9,
  ["Ebers Cap +3"] = 10,
  ["Ebers Bliaut +3"] = 11,
  ["Ebers Mitts +3"] = 12,
  ["Ebers Pant. +3"] = 13,
  ["Ebers Duckbills +3"] = 14,
  ["Wicce Petasos +3"] = 15,
  ["Wicce Coat +3"] = 16,
  ["Wicce Gloves +3"] = 17,
  ["Wicce Chausses +3"] = 18,
  ["Wicce Sabots +3"] = 19,
  ["Fili Calot +3"] = 45,
  ["Fili Hongreline +3"] = 46,
  ["Fili Manchettes +3"] = 47,
  ["Fili Rhingrave +3"] = 48,
  ["Fili Cothurnes +3"] = 49,
  ["Amini Caban +3"] = 51,
  ["Amini Glove. +3"] = 52,
  ["Amini Bragues +3"] = 53,
  ["Amini Bottillons +3"] = 54,
  ["Kasuga Kabuto +3"] = 55,
  ["Kasuga Domaru +3"] = 56,
  ["Kasuga Kote +3"] = 57,
  ["Kasuga Haidate +3"] = 58,
  ["Kas. Sune-Ate +3"] = 59,
  ["Pelt. Mezail +3"] = 65,
  ["Pelt. Plackart +3"] = 66,
  ["Pel. Vambraces +3"] = 67,
  ["Pelt. Cuissots +3"] = 68,
  ["Chass. Tricorne +3"] = 80,
  ["Chasseur's Frac +3"] = 81,
  ["Chasseur's Gants +3"] = 82,
  ["Chas. Culottes +3"] = 83,
  ["Chass. Bottes +3"] = 84,
  ["Erilaz Galea +3"] = 105,
  ["Erilaz Surcoat +3"] = 106,
  ["Erilaz Gauntlets +3"] = 107,
  ["Eri. Leg Guards +3"] = 108,
  ["Erilaz Greaves +3"] = 109,
  ["Ethereal Tachi"] = 57,
  ["Abyssal Mask"] = 83,
  ["Theo. Duckbills +4"] = 14,
  ["Spae. Coat +4"] = 16,
  ["Brioso Roundlet +4"] = 45,
  ["Brioso Just. +4"] = 46,
  ["Brioso Cuffs +4"] = 47,
  ["Brios. Cann. +4"] = 48,
  ["Brioso Slippers +4"] = 49,
  ["Orion Beret +4"] = 50,
  ["Orion Bracers +4"] = 52,
  ["Wakido Kote +4"] = 57,
  ["Wakido Sune. +4"] = 59,
  ["Piety Cap +4"] = 10,
  ["Piety Bliaut +4"] = 11,
  ["Piety Mitts +4"] = 12,
  ["Bihu Just. +4"] = 46,
  ["Bihu Slippers +4"] = 49,
  ["Arcadian Beret +4"] = 50,
  ["Arc. Jerkin +4"] = 51,
  ["Arc. Braccae +4"] = 53,
  ["Arc. Socks +4"] = 54,
}
local BYDEF = {}

local JOB_PARK = {
  BLU = {},
  BST = {},
  DNC = {},
  DRG = {},
  DRK = {},
  GEO = {},
  PLD = {},
  PUP = {},
  RDM = {},
  RUN = {},
  SCH = {},
  SMN = {},
  THF = {},
  WHM = {},
}

local JOB_SHARED = {
  BST = {},
  DNC = {},
  DRG = {},
  DRK = {},
  GEO = {},
  PLD = {},
  PUP = {},
  RUN = {},
  SCH = {},
  SMN = {},
  THF = {},
  WHM = {},
}

local UNUSED_POOL = {}

-- PUBLIC BUILD: no focus jobs are preset. Focus jobs are the ones you play
-- most -- KupoKit never parks their gear, it stays in your bags. Name yours
-- here, e.g. local FOCUS = {WAR=true, WHM=true}. Until you do, every job is
-- treated as parkable. JOBS14 is the list the park planner walks; with no
-- focus jobs preset it covers all 22 jobs.
local FOCUS = {}
local JOBS14 = {"WAR","MNK","THF","PLD","DRK","BST","BRD","RNG","SAM","NIN","BLU","COR","PUP","WHM","RDM","SMN","DRG","SCH","GEO","DNC","RUN"}


-- ===== Stage 1 planner logic (dry-run: scans bags, prints the plan, moves NOTHING) =====
local BAGS = {'inventory','safe','storage','locker','satchel','sack','case','safe2',
  'wardrobe','wardrobe2','wardrobe3','wardrobe4','wardrobe5','wardrobe6','wardrobe7','wardrobe8'}
local BAG_LABEL = {inventory='Inventory', safe='Mog Safe', safe2='Mog Safe 2', storage='Storage',
  locker='Mog Locker', satchel='Satchel', sack='Mog Sack', case='Mog Case', wardrobe='Wardrobe 1',
  wardrobe2='Wardrobe 2', wardrobe3='Wardrobe 3', wardrobe4='Wardrobe 4', wardrobe5='Wardrobe 5',
  wardrobe6='Wardrobe 6', wardrobe7='Wardrobe 7', wardrobe8='Wardrobe 8'}

local res_items = nil
do
  local ok, res = pcall(require, 'resources')
  if ok and res and res.items then res_items = res.items end
end
-- v2.0.10: short/long name aliases. The slip menu, the embedded
-- map and the job lists use the ABBREVIATED form ("Vis. Mail +3"),
-- but the game's resource name for the same item -- the name that
-- comes back when a piece arrives in your bags -- is the FULL form
-- ("Vishap Mail +3"). canon_name() folds every game-observed name
-- back to the short form, so the two spellings are the same piece
-- everywhere: retrieve verification, bag/slip matching, the derive
-- and //kk add. Add a pair here (long name -> short name) whenever
-- another piece shows up under its long name.
-- v2.0.16: one case-insensitive name index. GearSwap files (and typed
-- names) may use any case ("Boii lorica +3", "Platinum moogle belt");
-- canon_name normalises to the map's proper form so the scan, the
-- retrieve/park engines and //kk add/never all see the same piece.
-- A single table (not three) because the main chunk sits at Lua's
-- 200-local limit: the alias pairs live in a do-block local and are
-- folded in here, so no extra top-level local is spent on them.
-- Built from the embedded map here; the runtime union below folds
-- in any slip names the embedded map lacks.
local LOWER = {}
do
  local A = {
  -- Vishap (Artifact): full name fits, so resources use it
  ["Vishap Armet +1"] = "Vis. Armet +1",
  ["Vishap Armet +3"] = "Vis. Armet +3",
  ["Vishap Mail +3"] = "Vis. Mail +3",
  ["Vishap Finger Gauntlets +3"] = "Vis. Fng. Gaunt. +3",
  ["Vishap Brais +3"] = "Vis. Brais +3",
  ["Vishap Greaves +3"] = "Vis. Greaves +3",
  -- Pteroslaver (Reforged Relic)
  ["Pteroslaver Armet +1"] = "Ptero. Armet +1",
  ["Pteroslaver Mail +1"] = "Ptero. Mail +1",
  ["Pteroslaver Finger Gauntlets +1"] = "Ptero. Fin. G. +1",
  ["Pteroslaver Brais +1"] = "Ptero. Brais +1",
  ["Pteroslaver Greaves +1"] = "Ptero. Greaves +1",
  ["Pteroslaver Armet +3"] = "Ptero. Armet +3",
  ["Pteroslaver Mail +3"] = "Ptero. Mail +3",
  ["Pteroslaver Finger Gauntlets +3"] = "Ptero. Fin. G. +3",
  ["Pteroslaver Brais +3"] = "Ptero. Brais +3",
  ["Pteroslaver Greaves +3"] = "Ptero. Greaves +3",
  ["Pteroslaver Finger Gauntlets +4"] = "Ptero. Fin. G. +4",
  -- Peltast's (Reforged Empyrean)
  ["Peltast's Vambraces +2"] = "Pel. Vambraces +2",
  ["Peltast's Vambraces +3"] = "Pel. Vambraces +3",
  ["Peltast's Mezail +3"] = "Pelt. Mezail +3",
  ["Peltast's Schynbalds +2"] = "Pelt. Schynbalds +2",
  ["Platinum Moogle Belt"] = "Plat. Mog. Belt",
  ["Pelt. Schyn. +2"] = "Pelt. Schynbalds +2",
  ["Pelt. Schyn. +3"] = "Pelt. Schynbalds +3",
  ["Pelt. Schyn. +4"] = "Pelt. Schynbalds +4",
  ["Peltast's Cuissots +3"] = "Pelt. Cuissots +3",
  ["Peltast's Plackart +3"] = "Pelt. Plackart +3",
  -- Ambuscade
  ["Flamma Zucchetto +2"] = "Flam. Zucchetto +2",
  ["Flamma Gambieras +2"] = "Flam. Gambieras +2",
  -- v2.0.12: sibling Flamma pieces found in the job files in full form
  -- (PLD/SAM/BST use Dirs + Korazin); short forms are runtime-map-only
  -- keys like the Zucchetto/Gambieras pairs above, so these are harmless
  -- if the runtime map lacks them, and prevent a "different piece
  -- arrived" abort if it has them.
  ["Flamma Dirs +2"] = "Flam. Dirs +2",
  ["Flamma Korazin +2"] = "Flam. Korazin +2",
  ["Flamma Ring"] = "Flam. Ring", -- storability unverified; harmless if unmapped
  ["Sulevia's Cuisses +2"] = "Sulev. Cuisses +2",
  ["Sulevia's Gauntlets +2"] = "Sulev. Gauntlets +2",
  -- v2.0.12: Sulevia's Mask +2 (PLD/DRK) and Ayanmo Corazza +1/+2
  -- (WHM/BRD/BLU) appear in full form in the files; same pattern.
  ["Sulevia's Mask +2"] = "Sulev. Mask +2",
  ["Ayanmo Corazza +1"] = "Aya. Corazza +1",
  ["Ayanmo Corazza +2"] = "Aya. Corazza +2",
  ["Carmine Cuisses +1"] = "Carm. Cuisses +1",
  ["Carmine Greaves +1"] = "Carm. Greaves +1",
  -- v2.0.12: Carmine Mask +1 is the commonest unaliased full form in the
  -- files (51 occurrences). Finger Gauntlets likewise; the files also
  -- spell it "Carmine Fin. Ga. +1" (7x, a hybrid of full + short), so
  -- that variant folds too.
  ["Carmine Mask +1"] = "Carm. Mask +1",
  ["Carmine Finger Gauntlets +1"] = "Carm. Fin. Ga. +1",
  ["Carmine Fin. Ga. +1"] = "Carm. Fin. Ga. +1",
  -- Accessories
  ["Loquacious Earring"] = "Loquac. Earring",
  ["Republic Platinum Medal"] = "Rep. Plat. Medal",}
  for k, v in pairs(A) do LOWER[k:lower()] = v end
end
for k in pairs(SLIP_OF) do LOWER[k:lower()] = k end

local function canon_name(n)
  if type(n) ~= 'string' then return n end
  return LOWER[n:lower()] or n
end
local function item_name(id)
  local r = res_items and res_items[id]
  if not r then return nil end
  return canon_name(r.en or r.english or r.name)
end
local function chat(msg)
  windower.add_to_chat(207, '[KupoKit] ' .. msg)
end

local function scan()
  local found = {}
  local all = nil
  local ok, res = pcall(windower.ffxi.get_items)
  if ok then all = res end
  if type(all) ~= 'table' then return found end
  for _, bag in ipairs(BAGS) do
    local bt = all[bag]
    if type(bt) == 'table' then
      for idx, e in pairs(bt) do
        if type(e) == 'table' and e.id and e.id ~= 0 then
          local nm = item_name(e.id)
          if nm then
            found[nm] = found[nm] or {}
            found[nm][#found[nm] + 1] = {bag = bag, equipped = (e.status == 5)}
          end
        end
      end
    end
  end
  return found
end

local function slip_name(n) return string.format('Storage Slip %02d', n) end

-- Build the deposit plan for a list of item names. Returns plan lines + totals.
local function plan_for(label, items, found)
  local by_slip, missing, equipped_hits = {}, {}, {}
  local pieces = 0
  for _, nm in ipairs(items) do
    nm = canon_name(nm)
    local slip = SLIP_OF[nm]
    if slip then
      local copies = found[nm]
      if copies then
        for _, c in ipairs(copies) do
          if c.equipped then
            equipped_hits[#equipped_hits + 1] = nm .. ' (equipped - unequip first)'
          else
            by_slip[slip] = by_slip[slip] or {}
            by_slip[slip][#by_slip[slip] + 1] = nm .. ' [' .. (BAG_LABEL[c.bag] or c.bag) .. ']'
            pieces = pieces + 1
          end
        end
      else
        missing[#missing + 1] = nm
      end
    end
  end
  chat('--- Park plan: ' .. label .. ' ---')
  if pieces == 0 and #equipped_hits == 0 then
    chat('Nothing to park - none of the mapped pieces are in your bags.')
  end
  local slips_sorted = {}
  for s in pairs(by_slip) do slips_sorted[#slips_sorted + 1] = s end
  table.sort(slips_sorted)
  for _, s in ipairs(slips_sorted) do
    local sn = slip_name(s)
    local slip_copies = found[sn]
    local where = 'NOT CARRIED - buy/fetch this slip first'
    if slip_copies then
      local in_inv = false
      for _, c in ipairs(slip_copies) do if c.bag == 'inventory' then in_inv = true end end
      where = in_inv and 'slip is in Inventory - ready to trade'
        or ('slip is in ' .. (BAG_LABEL[slip_copies[1].bag] or slip_copies[1].bag) .. ' - move it to Inventory to trade')
    end
    chat(string.format('Slip %02d (%s):', s, where))
    for _, line in ipairs(by_slip[s]) do
      local nm = line:match('^(.-) %[')
      chat('   deposit: ' .. line .. (BYDEF[nm] and '  *by slip definition - Moogle window will confirm' or ''))
    end
  end
  for _, line in ipairs(equipped_hits) do chat('   skipped: ' .. line) end
  if #missing > 0 then chat('Not in any bag (already parked/sold?): ' .. table.concat(missing, ', ')) end
  chat(string.format('Total: %d piece(s) to deposit, freeing %d bag slot(s). Plan is a dry-run - nothing was moved.', pieces, pieces))
  return pieces
end

local function cmd_plan(arg, found)
  if arg == 'ALL' then
    local total = 0
    for _, job in ipairs(JOBS14) do
      local n = 0
      for _, nm in ipairs(JOB_PARK[job] or {}) do if found[nm] and SLIP_OF[nm] then n = n + 1 end end
      if n > 0 then chat(string.format('%s: %d slippable worn piece(s) in bags', job, n)) end
      total = total + n
    end
    local u = 0
    for _, nm in ipairs(UNUSED_POOL) do if found[nm] then u = u + 1 end end
    chat(string.format('Unused pool: %d piece(s) in bags. Grand total mapped in bags: %d worn (per-job counts overlap on shared pieces) + %d unused.', u, total, u))
    chat('Run //kk plan <JOB> for a per-slip breakdown, //kk plan unused for the pool.')
  elseif arg == 'UNUSED' then
    plan_for('unused pool (not worn by any job)', UNUSED_POOL, found)
  elseif JOB_PARK[arg] then
    plan_for(arg, JOB_PARK[arg], found)
    local sh = JOB_SHARED[arg]
    if sh and #sh > 0 then
      chat('Stays in bags (also worn by a focus job): ' .. table.concat(sh, ', '))
    end
  elseif FOCUS[arg] then
    chat(arg .. ' is a FOCUS job - KupoKit never parks focus jobs. Its unused pieces are in the unused pool if slippable.')
  else
    chat('Usage: //kk plan <JOB|all|unused> | //kk stage <JOB|all|unused> | //kk slips | //kk help')
  end
end

local function cmd_slips(found)
  chat('--- Storage slips you carry ---')
  for n = 1, 33 do
    local sn = slip_name(n)
    local copies = found[sn]
    if copies then
      local bags = {}
      for _, c in ipairs(copies) do bags[#bags + 1] = BAG_LABEL[c.bag] or c.bag end
      chat(string.format('Slip %02d: %s', n, table.concat(bags, ', ')))
    end
  end
  chat('(Slips not listed are not in any bag.)')
end


local LUA_USED_SLIP = {
  BLM = {},
  BLU = {},
  BRD = {},
  BST = {},
  COR = {},
  DNC = {},
  DRG = {},
  DRK = {},
  GEO = {},
  MNK = {},
  NIN = {},
  PLD = {},
  PUP = {},
  RDM = {},
  RNG = {},
  RUN = {},
  SAM = {},
  SCH = {},
  SMN = {},
  THF = {},
  WAR = {},
  WHM = {},
}

-- v0.9.0: pristine snapshot of the embedded lists. LUA_USED_SLIP
-- stays the ONE effective table (populated at scan time with
-- precedence approved > derived draft > embedded); this copy is
-- never mutated and is the oracle the auto-approve rule compares
-- drafts against.
local EMBEDDED_USED_SLIP = {}
for _job, _lst in pairs(LUA_USED_SLIP) do
  local _copy = {}
  for _i, _nm in ipairs(_lst) do _copy[_i] = _nm end
  EMBEDDED_USED_SLIP[_job] = _copy
end

-- (USED_SLIP, the family-expanded retrieval table, was REMOVED in
-- v0.8.1: its 5-piece wiki-chunk expansion fabricated members on
-- non-set slips - Slip 03's accessories (Elite Royal Collar,
-- Chac-chacs, Oshasha's Treatise) landed in RNG's list and the
-- chain pulled them live on 2026-11-13. Alex's ruling: retrieval
-- pulls only what the job actually fields = LUA_USED_SLIP, the
-- same list parking protects and the active report prints.)
local ALL_JOBS = {WAR=true,MNK=true,THF=true,PLD=true,DRK=true,BST=true,RNG=true,SAM=true,NIN=true,BLU=true,COR=true,PUP=true,BRD=true,WHM=true,RDM=true,SMN=true,DRG=true,SCH=true,GEO=true,DNC=true,RUN=true}

-- ===== Runtime slip data (v0.8.6) =====
-- The embedded SLIP_OF / ORDER_IN_SLIP tables were built from
-- BG-Wiki page order and a Nov 7 //gs export snapshot, and both
-- sources have now bitten live: the wiki's display order is not
-- the game's bit order on Slip 30 (v0.8.5's first bitmask pick
-- landed on a neighbouring piece), and an export cannot see slip
-- contents or unloaded bags, so long-owned pieces were missing
-- from the universe entirely (the Slip 23 Ambuscade +1s). Windower
-- ships its own slips library and it is resource-driven - the
-- game's true data: slips.storages is the ordered list of slip
-- item ids (slip N = id 29311 + N) and slips.items[slip id] is
-- that slip's item ids in menu order, whose list index - 1 is the
-- item's bit position (the same structure PorterPacker reads).
-- Derive the map from it and union it OVER the embedded tables:
-- runtime positions win on conflict, embedded entries fill gaps,
-- and a library that is missing or implausibly small (under 30
-- slips or 1000 items) is ignored wholesale, leaving the embedded
-- map in charge. LUA_USED_SLIP above stays embedded either way.
do
  local ok, lib = pcall(require, 'slips')
  if ok and type(lib) == 'table' and type(lib.storages) == 'table' and type(lib.items) == 'table' then
    local rt_slip_of, rt_order = {}, {}
    local nslips, nitems = 0, 0
    for _, sid in ipairs(lib.storages) do
      if type(sid) == 'number' then
        local n = sid - 29311
        local list = lib.items[sid]
        if n >= 1 and n <= 33 and type(list) == 'table' then
          nslips = nslips + 1
          for i, iid in ipairs(list) do
            nitems = nitems + 1
            local nm = type(iid) == 'number' and item_name(iid) or nil
            if nm and not rt_slip_of[nm] then
              rt_slip_of[nm] = n
              rt_order[nm] = i - 1
            end
          end
        end
      end
    end
    if nslips >= 30 and nitems >= 1000 then
      for nm, s in pairs(rt_slip_of) do SLIP_OF[nm] = s end
      for nm, p in pairs(rt_order) do ORDER_IN_SLIP[nm] = p end
    end
  end
end

-- v2.0.15: the runtime union above may have added slip names the
-- embedded map lacks (e.g. "Plat. Mog. Belt", "Jhakri Ring"); fold
-- them into the case-insensitive index so canon_name sees them too.
for k in pairs(SLIP_OF) do
  local lk = k:lower()
  if not LOWER[lk] then LOWER[lk] = k end
end

-- Armor-family grouping (v0.9.0): the set-family membership per job
-- that the embedded lists were built with (the v0.3.3 family lists,
-- regrouped by set). Derivation unions these families into every
-- draft for their job, exactly as the embedded table was built:
-- over-collection is the safe direction for a parking tool (a
-- protected piece is never parked), and draft-and-approve is
-- where a player trims families they do not field.
local FAMILY_USED = {
  WAR = {
    {"Agoge Calligae +3", "Agoge Lorica +3", "Agoge Mask +3", "Agoge Mufflers +3"},
    {"Boii Calligae +3", "Boii Cuisses +3", "Boii Lorica +3", "Boii Mask +3", "Boii Mufflers +3"},
    {"Ethereal Tachi"},
    {"Iapetus"},
    {"Loquac. Earring"},
    {"Naegling"},
    {"Rep. Plat. Medal"},
    {"Shining One"},
    {"Thunder Hammer"},
    {"Twinned Blade"},
  },
  MNK = {
    {"Bhikku Crown +3", "Bhikku Cyclas +3", "Bhikku Gaiters +3", "Bhikku Gloves +3", "Bhikku Hose +3"},
    {"Hes. Gaiters +3", "Hes. Gloves +1"},
    {"Loquac. Earring"},
    {"Melee Crown", "Melee Cyclas", "Melee Hose"},
    {"Rep. Plat. Medal"},
  },
  WHM = {
    {"Brutal Earring"},
    {"Ebers Bliaut +3", "Ebers Cap +3", "Ebers Duckbills +3", "Ebers Mitts +3", "Ebers Pant. +3"},
    {"Loquac. Earring"},
    {"Oshasha's Treatise"},
    {"Piety Bliaut +4", "Piety Cap +4", "Piety Duckbills +3", "Piety Mitts +4", "Piety Pantaln. +3"},
    {"Rep. Plat. Medal"},
    {"Th. Pant. +3", "Theo. Bliaut +2", "Theo. Duckbills +4"},
  },
  BLM = {
    {"Arch. Coat +3", "Arch. Gloves +3", "Arch. Petasos +3", "Arch. Sabots +3", "Arch. Tonban +3"},
    {"Brutal Earring"},
    {"Loquac. Earring"},
    {"Oshasha's Treatise"},
    {"Rep. Plat. Medal"},
    {"Sibyl Scarf"},
    {"Spae. Coat +4"},
    {"Wicce Chausses +3", "Wicce Coat +3", "Wicce Gloves +3", "Wicce Petasos +3", "Wicce Sabots +3"},
  },
  RDM = {
    {"Maxentius"},
    {"Naegling"},
    {"Oshasha's Treatise"},
    {"Rep. Plat. Medal"},
    {"Sibyl Scarf"},
    {"Tauret"},
  },
  THF = {
    {"Loquac. Earring"},
    {"Naegling"},
    {"Oshasha's Treatise"},
    {"Per. Lucky Egg"},
    {"Plun. Armlets", "Plun. Poulaines"},
    {"Rep. Plat. Medal"},
    {"Skulk. Poulaines"},
    {"Tauret"},
  },
  PLD = {
    {"Cab. Breeches +1", "Cab. Coronet +3", "Cab. Gauntlets +1", "Cab. Surcoat +1"},
    {"Chevalier's Armet"},
    {"Creed Cuirass +2"},
    {"Gallant Gauntlets"},
    {"Loquac. Earring"},
    {"Naegling"},
    {"Oshasha's Treatise"},
    {"Rep. Plat. Medal"},
    {"Rev. Breeches +1", "Rev. Coronet +1", "Rev. Leggings +1"},
    {"Valor Leggings"},
  },
  DRK = {
    {"Bale Sollerets"},
    {"Fallen's Burgeonet +3", "Fallen's Finger Gauntlets +4", "Fallen's Flanchard +4", "Fallen's Sollerets +1"},
    {"Flam. Gambieras +2"},
    {"Heathen's Burgeonet +2", "Heathen's Cuirass +3", "Heathen's Sollerets +3"},
    {"Loquac. Earring"},
    {"Lycurgos"},
    {"Naegling"},
  },
  BST = {
    {"Loquac. Earring"},
    {"Naegling"},
    {"Oshasha's Treatise"},
    {"Rep. Plat. Medal"},
  },
  BRD = {
    {"Bihu Cannions +1", "Bihu Cuffs +1", "Bihu Just. +4", "Bihu Roundlet +3", "Bihu Slippers +4"},
    {"Brios. Cann. +4", "Brioso Cuffs +4", "Brioso Just. +4", "Brioso Roundlet +4", "Brioso Slippers +4"},
    {"Fili Calot +3", "Fili Cothurnes +3", "Fili Hongreline +3", "Fili Manchettes +3", "Fili Rhingrave +3"},
    {"Inyan. Dastanas +2", "Inyanga Shalwar +2"},
    {"Loquac. Earring"},
    {"Naegling"},
    {"Rep. Plat. Medal"},
    {"Tauret"},
  },
  RNG = {
    {"Amini Bottillons +3", "Amini Bragues +3", "Amini Caban +3", "Amini Glove. +3"},
    {"Arc. Braccae +4", "Arc. Jerkin +4", "Arc. Socks +4", "Arcadian Beret +4"},
    {"Meghanada Visor +2"},
    {"Mummu Gamash. +2", "Mummu Kecks +2", "Mummu Wrists +2"},
    {"Naegling"},
    {"Orion Beret +4", "Orion Bracers +4"},
    {"Rep. Plat. Medal"},
    {"Sibyl Scarf"},
  },
  SAM = {
    {"Kas. Sune-Ate +3", "Kasuga Domaru +3", "Kasuga Haidate +3", "Kasuga Kabuto +3", "Kasuga Kote +3"},
    {"Loquac. Earring"},
    {"Oshasha's Treatise"},
    {"Sak. Sune-Ate +3", "Sakonji Domaru +3", "Sakonji Haidate +3", "Sakonji Kote +3"},
    {"Shining One"},
    {"Wakido Haidate +2", "Wakido Kabuto +2", "Wakido Kote +4", "Wakido Sune. +4"},
  },
  NIN = {
    {"Kaja Katana"},
    {"Loquac. Earring"},
    {"Mummu Kecks +2"},
    {"Naegling"},
    {"Oshasha's Treatise"},
    {"Rep. Plat. Medal"},
    {"Sibyl Scarf"},
    {"Tauret"},
  },
  DRG = {
    {"Flam. Gambieras +2", "Flam. Zucchetto +2"},
    {"Loquac. Earring"},
    {"Pelt. Cuissots +3", "Pelt. Plackart +3"},
    {"Ptero. Brais +3", "Ptero. Mail +3"},
    {"Shining One"},
  },
  SMN = {
    {"Brutal Earring"},
    {"Loquac. Earring"},
    {"Rep. Plat. Medal"},
  },
  BLU = {
    {"Assim. Bazu. +2"},
    {"Brutal Earring"},
    {"Loquac. Earring"},
    {"Maxentius"},
    {"Naegling"},
    {"Oshasha's Treatise"},
    {"Rep. Plat. Medal"},
    {"Sibyl Scarf"},
    {"Tauret"},
  },
  COR = {
    {"Chas. Culottes +3", "Chass. Bottes +3", "Chass. Tricorne +3", "Chasseur's Frac +3", "Chasseur's Gants +3"},
    {"Laksa. Bottes", "Laksa. Frac +3"},
    {"Lanun Bottes +3", "Lanun Frac +3", "Lanun Gants +3", "Lanun Trews +1", "Lanun Tricorne +3"},
    {"Loquac. Earring"},
    {"Meghanada Visor +2"},
    {"Mummu Gamash. +2", "Mummu Kecks +2", "Mummu Wrists +2"},
    {"Naegling"},
    {"Rep. Plat. Medal"},
    {"Tauret"},
  },
  PUP = {
    {"Karagoz Scarpe"},
    {"Loquac. Earring"},
    {"Oshasha's Treatise"},
    {"Pitre Tobe +1"},
    {"Rep. Plat. Medal"},
  },
  DNC = {
    {"Loquac. Earring"},
    {"Mummu Gamash. +2", "Mummu Kecks +2", "Mummu Wrists +2"},
    {"Oshasha's Treatise"},
    {"Rep. Plat. Medal"},
    {"Tauret"},
  },
  SCH = {
    {"Brutal Earring"},
    {"Loquac. Earring"},
    {"Sibyl Scarf"},
  },
  GEO = {
    {"Brutal Earring"},
    {"Loquac. Earring"},
    {"Sibyl Scarf"},
  },
  RUN = {
    {"Eri. Leg Guards +3"},
    {"Erilaz Galea +3", "Erilaz Gauntlets +3", "Erilaz Greaves +3", "Erilaz Surcoat +3"},
    {"Fu. Bandeau +3"},
    {"Futhark Boots +3", "Futhark Coat +3", "Futhark Mitons +3", "Futhark Trousers +3"},
    {"Loquac. Earring"},
    {"Lycurgos"},
    {"Meg. Chausses +2", "Meg. Cuirie +2", "Meg. Gloves +2", "Meg. Jam. +2"},
    {"Rep. Plat. Medal"},
    {"Rune. Bandeau +2", "Rune. Trousers +2", "Runeist Bottes +2", "Runeist Coat +3", "Runeist Mitons +3"},
  },
}

-- ===== Derivation + draft-and-approve (v0.9.0) =====
-- Each job's used-list is derived from the player's own GearSwap job
-- files, read as TEXT (never loaded or executed): every string
-- constant is extracted with a real Lua lexer, intersected with the
-- effective slip map, and unioned with the armor-family lists above
-- (the same recipe the embedded table was built with). Derived lists
-- are DRAFTS: the engines trust a job only once its list is approved
-- (saved per character in this addon's data folder), except that a
-- draft exactly equal to the embedded list auto-approves (the oracle
-- rule - the embedded lists were built by this same scan, so the
-- original player's files re-derive them exactly). Until a job is
-- approved, //slip active for it prints the model and moves nothing.
-- //slip never <item> keeps a piece out of every deposit queue.
-- The ONE effective LUA_USED_SLIP table is populated here with
-- precedence approved > derived draft > embedded, so every existing
-- consumer (report, chain candidates, retrieval) works unchanged.
-- Design points decided for v0.9.0 (also in the build report):
--  * scan-thin threshold: fewer than 4 slip-mapped names from the
--    scan itself (before the family union) marks the source scan-thin.
--  * Include following: include/require string arguments only,
--    resolved inside the GearSwap data folder, depth <= 4, <= 32
--    files, visited-set against cycles. ZBrain files are never
--    followed or read (v0.9.3): a ref whose name contains
--    "zbrain" or "zaerus" is skipped and counted per job.
--  * v0.9.4 delta rule: a re-derived draft that only ADDS pieces
--    to an approved list applies itself; any removal parks the
--    delta as pending until the player approves it. Hand-added
--    pieces (//slip add) count as part of the list, so they
--    never look like removals.
--  * Auto-approve additionally requires that a job file was actually
--    found and scanned; with no file, the family-only placeholder
--    draft stays unapproved so a missing folder can never silently
--    approve the embedded lists for a stranger.
--  * If no character is logged in (or get_player is unavailable, as
--    in offline harnesses), derivation stays inactive and the
--    embedded lists are trusted exactly as v0.8.8 behaved.
--  * Derivation iterates all 22 embedded jobs, BLM included; the
--    dispatcher's ALL_JOBS set is v0.8.8 behavior and is untouched.
local JOBS22 = {'WAR','MNK','WHM','BLM','RDM','THF','PLD','DRK','BST','BRD','RNG','SAM','NIN','DRG','SMN','BLU','COR','PUP','DNC','SCH','GEO','RUN'}
local SCAN_THIN_MIN = 4
local deriv = {char = false, scanned = false, approved = {}, drafts = {}, sources = {}, found_file = {}, added = {}, never = {}, unstorable = {}, skipped = {}, pending = {}}
local NEVER_SET = {}
local UNSTORABLE_SET = {}

local function set_eq(a, b)
  if #a ~= #b then return false end
  local s = {}
  for _, v in ipairs(a) do s[v] = true end
  for _, v in ipairs(b) do if not s[v] then return false end end
  return true
end

local function sorted_keys(t)
  local out = {}
  for k in pairs(t) do out[#out + 1] = k end
  table.sort(out)
  return out
end

-- Real Lua lexer: returns (all string constants, include/require args).
-- Handles line/block comments, quoted strings with escapes (including
-- escaped apostrophes and decimal escapes), and long-bracket strings.
local function lex_strings(text)
  local strs, refs = {}, {}
  local i, n = 1, #text
  local pending_ref = false
  while i <= n do
    local c = text:sub(i, i)
    if c == '-' and text:sub(i + 1, i + 1) == '-' then
      local eq = text:match('^%-%-%[(=*)%[', i)
      if eq ~= nil then
        local close = ']' .. eq .. ']'
        local j = text:find(close, i + 4 + #eq, true)
        i = j and (j + #close) or (n + 1)
      else
        local j = text:find('\n', i, true)
        i = j and (j + 1) or (n + 1)
      end
      pending_ref = false
    elseif c == '"' or c == "'" then
      local q = c
      i = i + 1
      local buf = {}
      while i <= n do
        local ch = text:sub(i, i)
        if ch == '\\' then
          local nx = text:sub(i + 1, i + 1)
          if nx == 'n' then buf[#buf + 1] = '\n' i = i + 2
          elseif nx == 't' then buf[#buf + 1] = '\t' i = i + 2
          elseif nx == 'r' then buf[#buf + 1] = '\r' i = i + 2
          elseif nx == '\\' then buf[#buf + 1] = '\\' i = i + 2
          elseif nx == '"' then buf[#buf + 1] = '"' i = i + 2
          elseif nx == "'" then buf[#buf + 1] = "'" i = i + 2
          elseif nx == '\n' then i = i + 2
          elseif nx:match('%d') then
            local digits = text:match('^%d%d?%d?', i + 1)
            buf[#buf + 1] = string.char((tonumber(digits) or 0) % 256)
            i = i + 1 + #digits
          elseif nx == '' then i = i + 1
          else buf[#buf + 1] = nx i = i + 2 end
        elseif ch == q then
          i = i + 1
          break
        elseif ch == '\n' then
          break
        else
          buf[#buf + 1] = ch
          i = i + 1
        end
      end
      local s = table.concat(buf)
      strs[#strs + 1] = s
      if pending_ref then refs[#refs + 1] = s pending_ref = false end
    elseif c == '[' then
      local eq = text:match('^%[(=*)%[', i)
      if eq ~= nil then
        local close = ']' .. eq .. ']'
        local start = i + 2 + #eq
        if text:sub(start, start) == '\n' then start = start + 1 end
        local j = text:find(close, start, true)
        local seg = j and text:sub(start, j - 1) or text:sub(start)
        strs[#strs + 1] = seg
        if pending_ref then refs[#refs + 1] = seg pending_ref = false end
        i = j and (j + #close) or (n + 1)
      else
        i = i + 1
      end
    elseif c:match('[%a_]') then
      local id = text:match('^[%a_][%w_]*', i)
      if id == 'include' or id == 'require' then pending_ref = true end
      i = i + #id
    elseif c == '(' or c == '.' or c:match('%s') then
      i = i + 1
    else
      pending_ref = false
      i = i + 1
    end
  end
  return strs, refs
end

local function file_exists(path)
  local f = io.open(path, 'r')
  if f then f:close() return true end
  return false
end

local function read_text(path)
  local f = io.open(path, 'r')
  if not f then return nil end
  local t = f:read('*a')
  f:close()
  return t
end

-- GearSwap data folder: sibling of the Windower addons folder
-- (<Windower>/addons/GearSwap/data). SlipSweepTestDataDir is a
-- documented offline-test override and is nil in normal play.
local function data_dir_candidates()
  local out = {}
  if SlipSweepTestDataDir then out[#out + 1] = SlipSweepTestDataDir end
  local ap = windower.addon_path
  if type(ap) == 'string' and ap ~= '' then
    local norm = ap:gsub('\\', '/')
    local addons = norm:match('^(.*/)[^/]+/$') or norm:match('^(.*/)[^/]+$')
    if addons then out[#out + 1] = addons .. 'GearSwap/data' end
  end
  if type(windower.path) == 'string' and windower.path ~= '' then
    out[#out + 1] = windower.path:gsub('\\', '/') .. 'addons/GearSwap/data'
  end
  return out
end

local function find_job_file(char, job)
  for _, dir in ipairs(data_dir_candidates()) do
    local names = {char .. '_' .. job .. '.lua', job .. '.lua'}
    for _, nm in ipairs(names) do
      local p = dir .. '/' .. nm
      if file_exists(p) then return p, dir end
    end
  end
  return nil, nil
end

local function resolve_ref(ref, curdir, datadir)
  local r = ref:gsub('\\', '/')
  if not r:match('%.lua$') then r = r .. '.lua' end
  local base = r:match('[^/]*$')
  local cands = {curdir .. '/' .. r, curdir .. '/' .. base, datadir .. '/' .. r, datadir .. '/' .. base}
  for _, p in ipairs(cands) do
    if file_exists(p) then return p end
  end
  return nil
end

-- v0.9.3: ZBrain (and its earlier Zaerus name) is a shared gear
-- system, never a scan source - the player's own job files are
-- the only truth the derivation trusts.
-- 1.9.7: generalized - any include whose name marks it as
-- shared across jobs ('shared') or as a whole-account gear
-- list ('inventory') is skipped the same way. A tester's DRK
-- file includes <Char>_Gear_Inventory.lua and <Char>_Shared_*.lua
-- companions; following them derived every job's gear as
-- DRK gear on his first check.
local function is_shared_name(name)
  local n = (name or ''):lower()
  return n:find('zbrain', 1, true) ~= nil or n:find('zaerus', 1, true) ~= nil
    or n:find('shared', 1, true) ~= nil or n:find('inventory', 1, true) ~= nil
end

local function collect_strings(path, datadir, visited, depth, acc, meta)
  if visited[path] or depth > 4 then return end
  if is_shared_name(path:match('[^/]*$') or '') then return end
  local count = 0
  for _ in pairs(visited) do count = count + 1 end
  if count >= 32 then return end
  visited[path] = true
  local text = read_text(path)
  if not text then return end
  local strs, refs = lex_strings(text)
  for _, s in ipairs(strs) do acc[#acc + 1] = s end
  local curdir = path:match('^(.*)/[^/]*$') or datadir
  for _, ref in ipairs(refs) do
    if is_shared_name(ref) then
      if meta then meta.skipped = meta.skipped + 1 end
    else
      local p = resolve_ref(ref, curdir, datadir)
      if p then collect_strings(p, datadir, visited, depth + 1, acc, meta) end
    end
  end
end

local function family_set(job)
  local s = {}
  for _, group in ipairs(FAMILY_USED[job] or {}) do
    for _, nm in ipairs(group) do s[nm] = true end
  end
  return s
end

local function derive_job(char, job)
  local path, datadir = find_job_file(char, job)
  local fam = family_set(job)
  if not path then
    return sorted_keys(fam), 'scan-thin', false, 0, 0
  end
  local acc, meta = {}, {skipped = 0}
  local visited = {}
  collect_strings(path, datadir, visited, 0, acc, meta)
  -- v2.0.7: Silandril-style split files keep the sets in a
  -- <Char>_<Job>_Gear.lua companion the main file loads by a
  -- built-up name (no literal include for the walker to
  -- follow). Scan the companion directly -- it is this job's
  -- own file. is_shared_name still guards it inside
  -- collect_strings, so an *_Gear_Inventory stays skipped.
  local jobtc = job:sub(1, 1) .. job:sub(2):lower()
  for _, nm in ipairs({char .. '_' .. job .. '_Gear.lua', char .. '_' .. jobtc .. '_Gear.lua',
      job .. '_Gear.lua', jobtc .. '_Gear.lua'}) do
    -- v2.0.9: the companion gets its own visited table. The main walk
    -- (Sel-Include tree) can reach the 32-file cap before this point,
    -- which used to starve the companion entirely -- the scan then saw
    -- only the family list and nothing from the job's own file.
    -- v2.0.9: the companion may live in a per-character subfolder
    -- (data/<Char>/) instead of beside the main job file -- try both.
    local cp = datadir .. '/' .. nm
    if not file_exists(cp) then cp = datadir .. '/' .. char .. '/' .. nm end
    if file_exists(cp) then collect_strings(cp, datadir, {}, 0, acc, meta) end
  end
  local mapped, n_mapped = {}, 0
  for _, s in ipairs(acc) do
    local cs = canon_name(s)
    if SLIP_OF[cs] and not mapped[cs] then mapped[cs] = true n_mapped = n_mapped + 1 end
  end
  for nm in pairs(mapped) do fam[nm] = true end
  local source = (n_mapped < SCAN_THIN_MIN) and 'scan-thin' or 'scan'
  return sorted_keys(fam), source, true, n_mapped, meta.skipped
end

-- Per-character saved data (approved lists, hand additions, never
-- list) in this addon's own data folder. The saved file is this
-- addon's own settings file - it is the only file ever loaded, and
-- only after this addon wrote it. Player GearSwap files are only
-- ever read as text (above).
local function saved_path()
  local base = windower.addon_path or ''
  return base .. 'data/' .. tostring(deriv.char) .. '_kupokit.lua'
end

-- v0.9.2: the data folder a fresh install is missing. Best-effort
-- creation through whatever the client exposes; callers retry the
-- write once after calling this and report honestly if it failed.
local function ensure_data_dir()
  local dir = (windower.addon_path or '') .. 'data'
  if windower.dir_exists and windower.dir_exists(dir) then return true end
  if windower.create_dir then pcall(windower.create_dir, dir) end
  if windower.dir_exists and windower.dir_exists(dir) then return true end
  local ok, lfs = pcall(require, 'lfs')
  if ok and type(lfs) == 'table' and lfs.mkdir then pcall(lfs.mkdir, dir) end
  if windower.dir_exists and windower.dir_exists(dir) then return true end
  return false
end

-- (The remote-trigger state that lived here in the author's
-- builds is removed in the public release -- see the header.)

local function save_deriv()
  if not deriv.char then return false end
  local lines = {'return {'}
  lines[#lines + 1] = '  approved = {'
  for _, job in ipairs(JOBS22) do
    local lst = deriv.approved[job]
    if lst then
      local parts = {}
      for _, nm in ipairs(lst) do parts[#parts + 1] = string.format('%q', nm) end
      lines[#lines + 1] = string.format('    %s = {%s},', job, table.concat(parts, ', '))
    end
  end
  lines[#lines + 1] = '  },'
  lines[#lines + 1] = '  added = {'
  for _, job in ipairs(JOBS22) do
    local set = deriv.added[job]
    if set and next(set) then
      local parts = {}
      for _, nm in ipairs(sorted_keys(set)) do parts[#parts + 1] = string.format('%q', nm) end
      lines[#lines + 1] = string.format('    %s = {%s},', job, table.concat(parts, ', '))
    end
  end
  lines[#lines + 1] = '  },'
  local nparts = {}
  for _, nm in ipairs(sorted_keys(deriv.never)) do nparts[#nparts + 1] = string.format('%q', nm) end
  lines[#lines + 1] = '  never = {' .. table.concat(nparts, ', ') .. '},'
  local uparts = {}
  for _, nm in ipairs(sorted_keys(deriv.unstorable or {})) do uparts[#uparts + 1] = string.format('%q', nm) end
  lines[#lines + 1] = '  unstorable = {' .. table.concat(uparts, ', ') .. '},'
  lines[#lines + 1] = '}'
  local path = saved_path()
  local f = io.open(path, 'w')
  if not f then
    ensure_data_dir()
    f = io.open(path, 'w')
  end
  if not f then
    chat('v' .. _addon.version .. ': could not save approved lists to ' .. path .. ' - approvals will not persist past this session.')
    return false
  end
  f:write(table.concat(lines, '\n') .. '\n')
  f:close()
  return true
end

local function load_deriv()
  deriv.approved, deriv.added, deriv.never, deriv.unstorable = {}, {}, {}, {}
  local path = saved_path()
  if not file_exists(path) then
    -- 1.0: import a SlipSweep-era save so approvals and the
    -- cannot-be-stored list carry over - first the same data
    -- folder (a renamed install), then the old addon's folder.
    local base = windower.addon_path or ''
    local char = tostring(deriv.char)
    for _, legacy in ipairs({base .. 'data/' .. char .. '_slipsweep.lua',
      base .. '../SlipSweep/data/' .. char .. '_slipsweep.lua'}) do
      if file_exists(legacy) then path = legacy break end
    end
    if not file_exists(path) then return end
    deriv.imported = true
  end
  local chunk = loadfile(path)
  if not chunk then return end
  local ok, data = pcall(chunk)
  if not ok or type(data) ~= 'table' then return end
  if type(data.approved) == 'table' then
    for job, lst in pairs(data.approved) do
      if type(lst) == 'table' then
        local clean = {}
        for _, nm in ipairs(lst) do if type(nm) == 'string' then clean[#clean + 1] = nm end end
        table.sort(clean)
        deriv.approved[job] = clean
      end
    end
  end
  if type(data.added) == 'table' then
    for job, lst in pairs(data.added) do
      if type(lst) == 'table' then
        local set = {}
        for _, nm in ipairs(lst) do if type(nm) == 'string' then set[nm] = true end end
        deriv.added[job] = set
      end
    end
  end
  if type(data.never) == 'table' then
    for _, nm in ipairs(data.never) do if type(nm) == 'string' then deriv.never[canon_name(nm)] = true end end
  end
  if type(data.unstorable) == 'table' then
    for _, nm in ipairs(data.unstorable) do if type(nm) == 'string' then deriv.unstorable[canon_name(nm)] = true end end
  end
  if deriv.imported then
    deriv.imported = nil
    chat('Imported your saved SlipSweep approvals for ' .. tostring(deriv.char) .. ' - no need to re-approve.')
    -- Make the import durable at once: write the data to
    -- KupoKit's own save file, so deleting the old addon
    -- folder later cannot lose it.
    pcall(save_deriv)
  end
end

local function rebuild_never_set()
  NEVER_SET = {}
  for nm in pairs(deriv.never) do NEVER_SET[canon_name(nm)] = true end
end

local function rebuild_unstorable_set()
  UNSTORABLE_SET = {}
  for nm in pairs(deriv.unstorable) do UNSTORABLE_SET[canon_name(nm)] = true end
end

local function populate_effective(job)
  local base = deriv.approved[job] or deriv.drafts[job] or EMBEDDED_USED_SLIP[job] or {}
  local set = {}
  for _, nm in ipairs(base) do set[nm] = true end
  local add = deriv.added[job]
  if add then for nm in pairs(add) do set[nm] = true end end
  LUA_USED_SLIP[job] = sorted_keys(set)
end

local function current_char()
  if not (windower.ffxi and windower.ffxi.get_player) then return nil end
  local ok, p = pcall(windower.ffxi.get_player)
  if ok and type(p) == 'table' and type(p.name) == 'string' and p.name ~= '' then return p.name end
  return nil
end

local function list_delta(old, new)
  local o, n = {}, {}
  for _, v in ipairs(old or {}) do o[v] = true end
  for _, v in ipairs(new or {}) do n[v] = true end
  local added, removed = {}, {}
  for v in pairs(n) do if not o[v] then added[#added + 1] = v end end
  for v in pairs(o) do if not n[v] then removed[#removed + 1] = v end end
  table.sort(added)
  table.sort(removed)
  return added, removed
end

-- What approving this draft would store: the draft plus the
-- player's hand additions (the same merge cmd_approve makes).
local function candidate_list(job, draft)
  local set = {}
  for _, nm in ipairs(draft or {}) do set[nm] = true end
  local add = deriv.added[job]
  if add then for nm in pairs(add) do set[nm] = true end end
  return sorted_keys(set)
end

-- v0.9.4: fold a fresh draft into an APPROVED list. Additions are
-- the safe direction and apply themselves; any removal waits as
-- a pending delta for the player's approve. Returns
-- 'same' | 'auto' | 'pending' (auto/pending print their own lines).
local function apply_delta(job, draft)
  local approved = deriv.approved[job]
  if not approved then return 'same' end
  local cand = candidate_list(job, draft)
  local added, removed = list_delta(approved, cand)
  if #added == 0 and #removed == 0 then
    deriv.pending[job] = nil
    return 'same'
  end
  if #removed == 0 then
    deriv.approved[job] = cand
    deriv.pending[job] = nil
    populate_effective(job)
    save_deriv()
    chat('v' .. _addon.version .. ': ' .. job .. ' list auto-updated (+' .. #added .. '): ' .. table.concat(added, ', '))
    return 'auto'
  end
  deriv.pending[job] = {added = added, removed = removed}
  chat('v' .. _addon.version .. ': ' .. job .. ' file changed - ' .. #removed .. ' piece(s) would lose protection. //kk review ' .. job .. ' shows the changes; //kk approve ' .. job .. ' accepts them.')
  return 'pending'
end

local function ensure_derivation()
  local name = current_char()
  if not name then
    deriv.char = false
    return false
  end
  if deriv.char == name and deriv.scanned then return true end
  deriv.char = name
  deriv.drafts, deriv.sources, deriv.found_file = {}, {}, {}
  deriv.skipped = {}
  load_deriv()
  rebuild_never_set()
  rebuild_unstorable_set()
  local auto = {}
  for _, job in ipairs(JOBS22) do
    local draft, source, found, _nm, skipped = derive_job(name, job)
    deriv.drafts[job] = draft
    deriv.sources[job] = source
    deriv.found_file[job] = found
    deriv.skipped[job] = skipped or 0
    if not deriv.approved[job] and found and set_eq(draft, EMBEDDED_USED_SLIP[job] or {}) then
      deriv.approved[job] = draft
      auto[#auto + 1] = job
    end
    if deriv.approved[job] then apply_delta(job, draft) end
    populate_effective(job)
  end
  deriv.scanned = true
  if #auto > 0 then
    save_deriv()
    chat('v' .. _addon.version .. ': scanned ' .. name .. "'s GearSwap files - derived lists match the embedded lists exactly for " .. #auto .. ' job(s) (' .. table.concat(auto, ', ') .. '), auto-approved.')
  end
  return true
end

local function job_approved(job)
  if not deriv.char then return true end
  if job == 'NONE' then
    for _, j in ipairs(JOBS22) do
      if not deriv.approved[j] then return false end
    end
    return true
  end
  return deriv.approved[job] ~= nil
end

local function cmd_review(job)
  if not ALL_JOBS[job] and job ~= 'BLM' then chat('Usage: //kk review <JOB>') return end
  if not ensure_derivation() then
    chat('Review needs a logged-in character - no GearSwap files can be scanned right now. Embedded list for ' .. job .. ': ' .. #(EMBEDDED_USED_SLIP[job] or {}) .. ' piece(s).')
    return
  end
  local status = deriv.approved[job] and 'approved' or 'DRAFT (not approved)'
  local src = deriv.sources[job] or 'scan-thin'
  if not deriv.found_file[job] then src = src .. ', no GearSwap file found' end
  local lst = LUA_USED_SLIP[job] or {}
  chat(string.format('--- %s list for %s: %d piece(s), source %s, %s ---', job, deriv.char, #lst, src, status))
  if (deriv.skipped[job] or 0) > 0 then
    chat('   Note: ' .. deriv.skipped[job] .. ' ZBrain file(s) skipped - gear that only exists in ZBrain files is not in this list.')
  end
  local chunk = {}
  for _, nm in ipairs(lst) do
    chunk[#chunk + 1] = nm
    if #chunk == 5 then chat('   ' .. table.concat(chunk, ', ')) chunk = {} end
  end
  if #chunk > 0 then chat('   ' .. table.concat(chunk, ', ')) end
  local pend = deriv.pending and deriv.pending[job]
  if pend then
    chat('   Changes from your file, waiting for your approve:')
    for _, nm in ipairs(pend.added) do chat('     + ' .. nm) end
    for _, nm in ipairs(pend.removed) do chat('     - ' .. nm .. ' (would lose protection)') end
  end
  if not deriv.approved[job] then
    chat('Approve with //kk approve ' .. job .. ' (or //kk approve all) - until then //kk active ' .. job .. ' is report-only.')
  end
end

local function cmd_approve(job)
  if not ensure_derivation() then chat('Approve needs a logged-in character.') return end
  local function approve_one(j)
    local set = {}
    for _, nm in ipairs(deriv.drafts[j] or EMBEDDED_USED_SLIP[j] or {}) do set[nm] = true end
    local add = deriv.added[j]
    if add then for nm in pairs(add) do set[nm] = true end end
    deriv.approved[j] = sorted_keys(set)
    deriv.pending[j] = nil
    populate_effective(j)
  end
  if job == 'ALL' then
    for _, j in ipairs(JOBS22) do approve_one(j) end
    if save_deriv() then
      chat('v' .. _addon.version .. ': approved lists for all 22 jobs saved for ' .. deriv.char .. '. //kk active is live.')
    else
      chat('v' .. _addon.version .. ': approved lists for all 22 jobs for ' .. deriv.char .. ' - //kk active is live for this session only (see the save warning above).')
    end
  elseif ALL_JOBS[job] or job == 'BLM' then
    approve_one(job)
    local sv = save_deriv() and ', saved' or ', NOT saved - this session only'
    chat('v' .. _addon.version .. ': approved the ' .. job .. ' list for ' .. deriv.char .. ' (' .. #deriv.approved[job] .. ' piece(s)' .. sv .. ').')
  else
    chat('Usage: //kk approve <JOB|all>')
  end
end

local function cmd_refresh(job)
  if not (ALL_JOBS[job] or job == 'BLM') then chat('Usage: //kk refresh <JOB>') return end
  if not ensure_derivation() then chat('Refresh needs a logged-in character.') return end
  local draft, source, found, _nm, skipped = derive_job(deriv.char, job)
  deriv.drafts[job] = draft
  deriv.sources[job] = source
  deriv.found_file[job] = found
  deriv.skipped[job] = skipped or 0
  if (skipped or 0) > 0 then
    chat('v' .. _addon.version .. ': skipped ' .. skipped .. ' ZBrain file(s) while scanning ' .. job .. ' - gear that only exists in ZBrain files is not in the list.')
  end
  if deriv.approved[job] then
    if apply_delta(job, draft) == 'same' then
      chat('v' .. _addon.version .. ': refreshed the ' .. job .. ' draft - it matches the approved list, still approved.')
    end
  else
    populate_effective(job)
    if found and set_eq(draft, EMBEDDED_USED_SLIP[job] or {}) then
      deriv.approved[job] = draft
      save_deriv()
      chat('v' .. _addon.version .. ': refreshed ' .. job .. ' draft matches the embedded list exactly - auto-approved.')
    else
      chat('v' .. _addon.version .. ': refreshed the ' .. job .. ' draft (' .. #draft .. ' piece(s), source ' .. source .. '). Review with //kk review ' .. job .. ', approve with //kk approve ' .. job .. '.')
    end
  end
end

local function cmd_add(job, item)
  if not (ALL_JOBS[job] or job == 'BLM') or not item or item == '' then chat('Usage: //kk add <JOB> <item name>') return end
  if not ensure_derivation() then chat('Add needs a logged-in character.') return end
  item = canon_name(item)
  deriv.added[job] = deriv.added[job] or {}
  deriv.added[job][item] = true
  if deriv.approved[job] then
    local set = {}
    for _, nm in ipairs(deriv.approved[job]) do set[nm] = true end
    set[item] = true
    deriv.approved[job] = sorted_keys(set)
  end
  populate_effective(job)
  local sv = save_deriv() and ' (saved)' or ' (NOT saved - this session only)'
  if SLIP_OF[item] then
    chat('v' .. _addon.version .. ': added "' .. item .. '" to ' .. deriv.char .. "'s " .. job .. ' list' .. sv .. '.')
  else
    chat('v' .. _addon.version .. ': added "' .. item .. '" to ' .. deriv.char .. "'s " .. job .. ' list' .. sv .. ' - note: it is not in the slip map, so it will not be retrieved or parked until it is.')
  end
end

local function cmd_never(args)
  local first = (args[1] or ''):lower()
  if first == 'list' then
    ensure_derivation()
    local lst = sorted_keys(deriv.never)
    if #lst == 0 then chat('Never-park list is empty. //kk never <item name> adds a piece.') return end
    chat('Never-park list for ' .. tostring(deriv.char) .. ' (' .. #lst .. '): ' .. table.concat(lst, ', '))
    return
  end
  if not ensure_derivation() then chat('The never-park list needs a logged-in character.') return end
  if first == 'remove' then
    local item = table.concat(args, ' ', 2)
    if item == '' then chat('Usage: //kk never remove <item name>') return end
    item = canon_name(item)
    if deriv.never[item] then
      deriv.never[item] = nil
      rebuild_never_set()
      local sv = save_deriv() and ' (saved)' or ' (NOT saved - this session only)'
      chat('v' .. _addon.version .. ': removed "' .. item .. '" from the never-park list' .. sv .. '.')
    else
      chat('"' .. item .. '" is not on the never-park list.')
    end
    return
  end
  local item = table.concat(args, ' ')
  if item == '' then chat('Usage: //kk never <item name> | //kk never list | //kk never remove <item name>') return end
  item = canon_name(item)
  deriv.never[item] = true
  rebuild_never_set()
  local sv = save_deriv() and ' (saved)' or ' (NOT saved - this session only)'
  chat('v' .. _addon.version .. ': "' .. item .. '" will never be parked for ' .. deriv.char .. '' .. sv .. '.')
end

-- v0.9.8: forget the cannot-be-stored list (pieces a deposit
-- proved the Moogle will not take - on a trial, or augmented).
-- They are tried again on the next run; use it once a piece
-- can be stored (trial finished, augments removed).
local function cmd_clearskips()
  local n = 0
  for _ in pairs(UNSTORABLE_SET) do n = n + 1 end
  deriv.unstorable = {}
  UNSTORABLE_SET = {}
  if deriv.char then save_deriv() end
  chat('Forgot ' .. n .. ' cannot-be-stored piece(s) - they will be tried again on the next deposit run.')
end

-- Offline test / oracle hook (harmless in play): exposes the scan and
-- the derivation state so harnesses can verify derivation without
-- touching the engines.
SlipSweep090 = {
  lex_strings = lex_strings,
  derive_job = derive_job,
  ensure = ensure_derivation,
  state = function() return deriv end,
  embedded = EMBEDDED_USED_SLIP,
  family = FAMILY_USED,
}


-- ===== Stage 2: bag staging (gathers pieces into Inventory - no Moogle trades) =====
-- One move per tick, re-scanning before every move (indices shift as items move),
-- verifying each arrival in Inventory before the next move. A move that fails
-- its arrival verify gets one retry after a ~2s pause and a fresh scan
-- (v0.8.4); a second failure stops the run cold. Focus jobs are never staged; JOB_SHARED pieces are never in
-- the park lists, so they are never staged either.
local BAG_ID = {inventory=0, safe=1, storage=2, locker=4, satchel=5, sack=6, case=7, wardrobe=8,
  safe2=9, wardrobe2=10, wardrobe3=11, wardrobe4=12, wardrobe5=13, wardrobe6=14, wardrobe7=15, wardrobe8=16}
local MOVE_GAP = 0.75
local _retrieve_tick_impl = nil  -- assigned by the Retrieval section (end of file)
local cmd_retrieve  -- defined in the Retrieval section (end of file)
local ret_status = 'error'  -- set by cmd_retrieve: 'started' | 'none' | 'error'
local chain = nil  -- Active chain state (section at end of file)
local cmd_chain_start = nil  -- assigned by the Chain section (end of file)
local _chain_tick_impl = nil  -- assigned by the Chain section (end of file)
local retrieving = nil  -- retrieval run state (section at end of file)
local probing = nil  -- probe run state (v0.8.7, section before the Chain section)
local _probe_tick_impl = nil  -- assigned by the Probe section (before the Chain section)
local dumping = nil  -- slip-dump run state (v1.8.2, Slip dump section)
local _dump_tick_impl = nil  -- assigned by the Slip dump section
-- cmd_slipdump is a global (assigned by the Slip dump
-- section) - the main chunk is at Lua's 200-local limit.
local BUY = {}  -- slip-buy state + entry points (v1.9.0, Slip buy section);
-- 1.9.1: BUY also houses the makespace engine (same reason)
-- 1.9.1: makespace rides the Tuck section's move helpers
-- through these forward slots (that section sits BELOW the
-- makespace section; its plain locals would be invisible).
BUY.tuck_bag_free = nil  -- assigned by the Tuck section
BUY.tuck_mechanism = nil  -- assigned by the Tuck section
local tucking = nil  -- tuck run state (section at end of file)
local _tuck_tick_impl = nil  -- assigned by the Tuck section (end of file)
local cmd_tuck = nil  -- assigned by the Tuck section (end of file)
local pulling = nil  -- slip-pull run state (Pull section, end of file)
local _pull_tick_impl = nil  -- assigned by the Pull section (end of file)
local cmd_pullslips = nil  -- assigned by the Pull section (end of file)
local jobchanging = nil  -- //kk MAIN/SUB run state (JobChange section, end of file)
local cmd_jobchange = nil  -- assigned by the JobChange section (end of file)
local _jobchange_tick_impl = nil  -- assigned by the JobChange section (end of file)
local menu_log_on = false  -- 1.0: the menu diary is OFF unless //kk menulog turns it on
local staging = nil
local last_action = 0

local function all_items()
  local ok, res = pcall(windower.ffxi.get_items)
  if ok and type(res) == 'table' then return res end
  return nil
end

local function find_copy_outside(all, name)
  for _, bag in ipairs(BAGS) do
    if bag ~= 'inventory' then
      local bt = all[bag]
      if type(bt) == 'table' then
        for idx, e in pairs(bt) do
          if type(e) == 'table' and e.id and e.id ~= 0 and e.status ~= 5 and item_name(e.id) == name then
            return bag, idx
          end
        end
      end
    end
  end
  return nil
end

local function in_bag_count(all, name, bag, exclude_equipped)
  local n = 0
  local bt = all[bag]
  if type(bt) == 'table' then
    for _, e in pairs(bt) do
      if type(e) == 'table' and e.id and e.id ~= 0 and item_name(e.id) == name then
        if not (exclude_equipped and e.status == 5) then n = n + 1 end
      end
    end
  end
  return n
end

local function equipped_copy_exists(all, name)
  for _, bag in ipairs(BAGS) do
    local bt = all[bag]
    if type(bt) == 'table' then
      for _, e in pairs(bt) do
        if type(e) == 'table' and e.id and e.id ~= 0 and e.status == 5 and item_name(e.id) == name then
          return true
        end
      end
    end
  end
  return false
end

local function inv_free()
  if type(windower.ffxi.get_bag_info) ~= 'function' then return nil end
  local ok, info = pcall(windower.ffxi.get_bag_info, 0)
  if ok and type(info) == 'table' and info.max and info.count then
    return info.max - info.count
  end
  return nil
end

local function stage_tick()
  if not staging then return end
  if staging.cancelled then
    chat(string.format('Staging stopped (%s): %d piece(s) moved before the stop.', staging.label, staging.moved))
    staging = nil
    return
  end
  if os.clock() - last_action < MOVE_GAP then return end
  local all = all_items()
  if not all then
    chat('Staging aborted - could not read your bags.')
    staging = nil
    return
  end
  if staging.phase == 'verify' or staging.phase == 'retrywait' then
    local p = staging.pending
    if staging.phase == 'retrywait' and os.clock() < (staging.wait_until or 0) then
      return  -- still inside the ~2s pause before the move retry (v0.8.4)
    end
    if in_bag_count(all, p.name, 'inventory') > p.inv_before then
      staging.moved = staging.moved + 1
      staging.moved_names[p.name] = true
      chat(string.format('  staged: %s (%d/%d)', p.name, staging.moved, staging.total))
    elseif staging.phase == 'retrywait' then
      -- waited and re-scanned: still not in Inventory, so retry the move
      -- itself, once (v0.8.4: two live chain runs stopped on a wardrobe
      -- pull that never registered - Ethereal Tachi, then Arc. Jerkin +4
      -- - while ~65 other pulls in the same runs landed, and moving the
      -- piece by hand worked instantly)
      local bag, idx = find_copy_outside(all, p.name)
      if bag then
        p.bag = bag
        local free = inv_free()
        if free ~= nil and free <= 0 then
          chat('Staging STOPPED - Inventory is full. ' .. p.name .. ' and everything after it were NOT moved.')
          staging = nil
          return
        end
        p.inv_before = in_bag_count(all, p.name, 'inventory')
        local ok = pcall(windower.ffxi.get_item, BAG_ID[bag], idx, 1)
        if not ok then
          chat('Staging STOPPED - the move call itself failed for ' .. p.name .. ' (from ' .. (BAG_LABEL[p.bag] or p.bag or 'a bag') .. ').')
          staging = nil
          return
        end
        staging.phase = 'verify'
        staging.tries = 0
        last_action = os.clock()
        return
      end
      chat('Staging STOPPED - ' .. p.name .. ' (from ' .. (BAG_LABEL[p.bag] or p.bag or 'a bag') .. ') did not arrive in Inventory, so nothing else will be moved. Check bag access (some bags need a Mog House or Nomad Moogle) and Inventory space, then stage again.')
      staging = nil
      return
    else
      -- a move can take a moment to register server-side; retry the check
      -- for ~3 seconds before treating it as a real failure
      staging.tries = (staging.tries or 0) + 1
      if staging.tries < 4 then
        last_action = os.clock()
        return
      end
      if not p.retried then
        -- v0.8.4: before stopping, pause ~2s, re-scan, retry the move once
        p.retried = true
        staging.phase = 'retrywait'
        staging.wait_until = os.clock() + 2
        last_action = os.clock()
        chat('  ' .. p.name .. ' did not arrive - pausing 2 seconds, then retrying its move once.')
        return
      end
      chat('Staging STOPPED - ' .. p.name .. ' (from ' .. (BAG_LABEL[p.bag] or p.bag or 'a bag') .. ') did not arrive in Inventory, so nothing else will be moved. Check bag access (some bags need a Mog House or Nomad Moogle) and Inventory space, then stage again.')
      staging = nil
      return
    end
    staging.pending = nil
    staging.phase = 'move'
    last_action = os.clock()
    return
  end
  while staging.qi <= #staging.queue do
    local name = staging.queue[staging.qi]
    local bag, idx = find_copy_outside(all, name)
    if bag then
      local free = inv_free()
      if free ~= nil and free <= 0 then
        chat('Staging STOPPED - Inventory is full. ' .. name .. ' and everything after it were NOT moved.')
        staging = nil
        return
      end
      staging.pending = {name = name, inv_before = in_bag_count(all, name, 'inventory'), bag = bag}
      local ok = pcall(windower.ffxi.get_item, BAG_ID[bag], idx, 1)
      if not ok then
        chat('Staging STOPPED - the move call itself failed for ' .. name .. ' (from ' .. (BAG_LABEL[bag] or bag) .. ').')
        staging = nil
        return
      end
      staging.phase = 'verify'
      staging.tries = 0
      last_action = os.clock()
      return
    else
      if staging.moved_names[name] then
        -- already counted as moved this run; do not double-count as 'already there'
      elseif in_bag_count(all, name, 'inventory') > 0 then
        staging.already = staging.already + 1
      elseif equipped_copy_exists(all, name) then
        staging.equipped = staging.equipped + 1
      else
        staging.missing = staging.missing + 1
      end
      staging.qi = staging.qi + 1
    end
  end
  chat(string.format('Staging done (%s): %d piece(s) moved into Inventory, %d already there, %d equipped (left alone), %d not in any bag.', staging.label, staging.moved, staging.already, staging.equipped, staging.missing))
  staging.outcome = 'done'
  staging = nil
end

local function start_stage(label, names)
  if retrieving then chat('A retrieval is running - wait for it to finish first.') return end
  if staging then
    chat('Staging is already running (' .. staging.label .. ') - //kk stop first.')
    return
  end
  local all = all_items()
  if not all then chat('Could not read your bags - staging not started.') return end
  local seen, queue = {}, {}
  for _, nm in ipairs(names) do
    if not seen[nm] then seen[nm] = true queue[#queue + 1] = nm end
  end
  local total, already = 0, 0
  for _, nm in ipairs(queue) do
    local outside = 0
    for _, bag in ipairs(BAGS) do
      if bag ~= 'inventory' then outside = outside + in_bag_count(all, nm, bag, true) end
    end
    total = total + outside
    if in_bag_count(all, nm, 'inventory') > 0 then already = already + 1 end
  end
  if total == 0 then
    chat('Nothing to stage for ' .. label .. ' - every mapped piece is already in Inventory or not in any bag.')
    return
  end
  local free = inv_free()
  if free ~= nil and free < total then
    chat(string.format('Not started: Inventory has %d free slot(s) but staging %s needs %d. Free up space first.', free, label, total))
    return
  end
  staging = {label = label, queue = queue, qi = 1, total = total, moved = 0,
    already = 0, missing = 0, equipped = 0, moved_names = {}, phase = 'move', pending = nil, cancelled = false}
  last_action = 0
  chat(string.format('Staging %s: %d piece(s) into Inventory, one at a time. //kk stop halts it.', label, total))
end

local pending_kit = nil

local function cmd_stage(arg, arg2)
  if arg == 'STOP' then
    if staging then staging.cancelled = true chat('Stopping staging after the current move...')
    else chat('No staging is running.') end
  elseif arg == 'ALL' then
    local names = {}
    for _, job in ipairs(JOBS14) do for _, nm in ipairs(JOB_PARK[job] or {}) do names[#names + 1] = nm end end
    for _, nm in ipairs(UNUSED_POOL) do names[#names + 1] = nm end
    start_stage('all 14 jobs + unused pool', names)
  elseif arg == 'UNUSED' then
    start_stage('unused pool', UNUSED_POOL)
  elseif arg == 'SLIP' then
    local n = tonumber(arg2 or '')
    if not n or n < 1 or n > 33 then chat('Usage: //kk stage slip <1-33>') return end
    local names = {slip_name(n)}
    for _, job in ipairs(JOBS14) do for _, nm in ipairs(JOB_PARK[job] or {}) do if SLIP_OF[nm] == n then names[#names + 1] = nm end end end
    for _, nm in ipairs(UNUSED_POOL) do if SLIP_OF[nm] == n then names[#names + 1] = nm end end
    pending_kit = {slip = n, items = names}
    start_stage(string.format('Storage Slip %02d kit (slip + its pieces)', n), names)
  elseif JOB_PARK[arg] then
    local sh = JOB_SHARED[arg]
    if sh and #sh > 0 then chat('Stays in bags (also worn by a focus job): ' .. table.concat(sh, ', ')) end
    start_stage(arg, JOB_PARK[arg])
  elseif FOCUS[arg] then
    chat(arg .. ' is a FOCUS job - KupoKit never stages focus jobs.')
  else
    chat('Usage: //kk stage <JOB|all|unused> | //kk stage slip <NN> | //kk stop')
  end
end


-- ===== Active Job model (v0.3.0) =====
-- //slip active <JOB>: protect everything JOB uses (LUA_USED_SLIP, from his live
-- luas), print the retrieve queue (JOB pieces not in any bag = on slips) and
-- the deposit queue, then (v0.8.0) hand over to the Active chain below.
-- He trades the kit by hand; re-running active stages the next slip's kit.
-- Deposit trades themselves come from the packet capture below.
-- v0.9.5: one Moogle finder for every engine. Towns serve the
-- slip service through a Porter Moogle; inside Odyssey Sheol
-- Gaol the same service is reached beside the Pilgrim Moogle.
-- Accept either name, Porter first when both are in range.
local function find_moogle()
  for _, nm in ipairs({'Porter Moogle', 'Pilgrim Moogle'}) do
    local ok, res = pcall(windower.ffxi.get_mob_by_name, nm)
    if ok and res and res.id then return res end
  end
  return nil
end

local MOUSELOG = false
local function moogle_too_far(mob)
  -- 1.7.7: the limit is the ~6-yalm talk range again.
  -- 1.7.4 tightened it to ~3 yalms chasing the running
  -- bug, but the running was the orphaned mouse release
  -- (fixed in 1.7.6) - inside talk range a poke may walk
  -- you the last few steps to the Moogle, which is just
  -- what talking to it yourself does. Alex's call.
  -- mob.distance is squared yalms (the jobchange finder's
  -- proven math). Talking to a Moogle you are not next to
  -- makes the game walk you over to it - from across a
  -- zone that reads as running off, so KupoKit refuses
  -- to start instead (Alex's Rabao run, 2026-11-19).
  return mob and type(mob.distance) == 'number' and mob.distance > 36
end

-- Which of the 33 storage slips are not in any bag (kept from
-- the v0.9.6 buyer; 1.0 uses it for the slip-check notice -
-- buying itself is cut until 1.1, Alex's ruling 2026-11-19).
local function missing_slips(found)
  local out = {}
  if not found then return out end
  for n = 1, 33 do
    if not found[slip_name(n)] then out[#out + 1] = n end
  end
  return out
end

-- v1.9.1: the Inventory-space report. The chain opens by
-- pulling every slip into Inventory, so the honest need is
-- the number of slips sitting in OTHER bags; when free
-- slots fall short of that, moves will wait and the run
-- will pause (Moon's 1.9.0 tester run). Returns the
-- shortfall (0 when there is room, nil when unreadable).
local function space_shortfall(found)
  local free = inv_free()
  if not free or not found then return nil end
  local need = 0
  for n = 1, 33 do
    local sn = slip_name(n)
    if found[sn] and not found[sn]['inventory'] then need = need + 1 end
  end
  if need > free then
    KK_SPACE_LAST = {short = need - free, free = free, need = need}
    return need - free, free, need
  end
  KK_SPACE_LAST = {short = 0, free = free, need = need}
  return 0, free, need
end

function space_shortfall_last() return KK_SPACE_LAST end

local function space_warn(found, dry)
  local short, free, need = space_shortfall(found)
  if not short then return end
  if short > 0 then
    chat(string.format('Space warning: only %d free Inventory slot(s), but a run first pulls %d storage slip(s) into Inventory - it will pause on space. Free some room first, or run //kk makespace.', free, need))
  elseif not dry then
    chat(string.format('Space check: %d free Inventory slot(s) - room for the %d slip(s) a run pulls in.', free, need))
  end
end

local function cmd_active(job, found, report_only)
  -- Protection = the job's LUA-FIELDED slip pieces only (LUA_USED_SLIP).
  -- Retrieval uses the same list since v0.8.1 (Alex's ruling after the
  -- family-expanded table pulled Slip 03 accessories for RNG); parking must NOT
  -- protect a set-mate the job does not actually field (that was the
  -- Arc. Socks bug in reverse, caught by the v0.3.3 harness, 2026-11-08).
  local used = LUA_USED_SLIP[job] or {}
  local used_set = {}
  for _, nm in ipairs(used) do used_set[nm] = true end
  local protected_present, retrieve = {}, {}
  for _, nm in ipairs(used) do
    if found[nm] then protected_present[#protected_present + 1] = nm
    else retrieve[#retrieve + 1] = nm end
  end
  KK_LAST_CHECK = {protected = #protected_present, retrieve = #retrieve, missing = nil}
  local cand_names, cand_set, equipped_left = {}, {}, 0
  local unstorable_names = {}
  for nm in pairs(SLIP_OF) do
    if not used_set[nm] and UNSTORABLE_SET[nm] and found[nm] then
      unstorable_names[#unstorable_names + 1] = nm
    end
    if not used_set[nm] and not NEVER_SET[nm] and not UNSTORABLE_SET[nm] and found[nm] then
      local has_unequipped = false
      for _, c in ipairs(found[nm]) do
        if c.equipped then equipped_left = equipped_left + 1 else has_unequipped = true end
      end
      if has_unequipped and not cand_set[nm] then
        cand_set[nm] = true
        cand_names[#cand_names + 1] = nm
      end
    end
  end
  local groups, slips_needed = {}, {}
  for _, nm in ipairs(cand_names) do
    local s = SLIP_OF[nm]
    if s then  -- v2.0.8: a slip-less piece cannot be parked; it is not a group
      groups[s] = (groups[s] or 0) + 1
      slips_needed[s] = true
    end
  end
  chat(string.format('--- Active job: %s ---', job))
  if job == 'NONE' then
    chat('No active job: nothing is protected - every mapped piece in bags will be parked.')
  else
    chat(string.format('Protected (%s uses these, they stay): %d piece(s) in bags.', job, #protected_present))
  end
  if #retrieve > 0 then
    local by_slip, noslip = {}, {}
    for _, nm in ipairs(retrieve) do
      local s = SLIP_OF[nm]
      if s then
        by_slip[s] = by_slip[s] or {}
        by_slip[s][#by_slip[s] + 1] = nm
      else
        noslip[#noslip + 1] = nm  -- v2.0.8: not on any slip (wardrobe / equipped / elsewhere)
      end
    end
    chat('Retrieve queue - ' .. job .. ' pieces not in any bag (presumed on slips):')
    local ss = {}
    for s in pairs(by_slip) do ss[#ss + 1] = s end
    table.sort(ss)
    for _, s in ipairs(ss) do
      chat(string.format('   Slip %02d: %s', s, table.concat(by_slip[s], ', ')))
    end
    if #noslip > 0 then
      chat('   Not on any slip (in a wardrobe, equipped, or elsewhere): ' .. table.concat(noslip, ', '))
    end
  else
    if job == 'NONE' then
      chat('Retrieve queue: none (no active job).')
    else
      chat('Retrieve queue: empty - everything ' .. job .. ' uses is already in your bags.')
    end
  end
  if equipped_left > 0 then
    chat(equipped_left .. ' candidate copy(ies) are EQUIPPED and will be left alone - unequip and re-run if you want them parked.')
  end
  if #cand_names == 0 then
    chat('Deposit queue: empty - nothing mapped to park.')
  else
    local ss = {}
    for s in pairs(groups) do ss[#ss + 1] = s end
    table.sort(ss)
    local parts = {}
    for _, s in ipairs(ss) do parts[#parts + 1] = string.format('%02d x%d', s, groups[s]) end
    chat(string.format('Deposit queue: %d piece(s) across %d slip(s): %s', #cand_names, #ss, table.concat(parts, ', ')))
  end
  if #unstorable_names > 0 then
    table.sort(unstorable_names)
    chat('Cannot be stored (the Moogle will not take them) - left in bags: ' .. table.concat(unstorable_names, ', ') .. '. //kk clearskips forgets this list.')
  end
  if report_only then
    -- //kk check (1.8.1): the model above is the whole answer.
    ensure_derivation()
    if job ~= 'NONE' and deriv.char and not job_approved(job) then
      chat('Note: ' .. job .. ' has no approved list for ' .. deriv.char .. ' yet, so //kk active would only print this report too - //kk review ' .. job .. ' then //kk approve ' .. job .. ' to arm it.')
    end
    local cmissing = missing_slips(found)
    if KK_LAST_CHECK then KK_LAST_CHECK.missing = cmissing end
    if #cmissing > 0 then
      local cparts = {}
      for _, n in ipairs(cmissing) do cparts[#cparts + 1] = string.format('%02d', n) end
      chat(string.format('Slip check: %d storage slip(s) are not in any bag (%s). Run //kk buy at a Porter Moogle to buy the missing ones (1,000 gil each); kits for missing slips cannot run until then.', #cmissing, table.concat(cparts, ' ')))
    else
      chat('Slip check: every storage slip is in your bags.')
    end
    space_warn(found, true)
    chat('Check only - nothing was moved and nothing will start.')
    return
  end
  -- v0.9.0 draft-and-approve gate: with a character scanned, an
  -- unapproved job's chain never starts - the model printed above is
  -- the whole run. (No character context = legacy embedded behavior.)
  ensure_derivation()
  if deriv.char and not job_approved(job) then
    if job == 'NONE' then
      chat('Report only (v0.9.0): lists are not fully approved for ' .. deriv.char .. ' yet - //kk review <JOB> to check the derived lists, then //kk approve all. Nothing was moved.')
    else
      chat('Report only (v0.9.0): ' .. job .. ' has no approved list for ' .. deriv.char .. ' yet - //kk review ' .. job .. ' then //kk approve ' .. job .. '. Nothing was moved.')
    end
    return
  end
  -- v0.8.0: from here the Active chain runs the model hands-free.
  if chain then chat('An active chain is already running - //kk stop first.') return end
  if staging or depositing or retrieving or tucking or probing then
    chat('Report only: another KupoKit engine is running - the chain starts once it finishes.')
    return
  end
  local ok_pk = pcall(require, 'packets')
  local mob = find_moogle()
  if not ok_pk or not mob or not mob.id then
    chat('Report only: the chain needs the packets library and a Porter Moogle nearby (a Pilgrim Moogle works too) - nothing was started.')
    return
  end
  if moogle_too_far(mob) then
    chat('Report only: the Porter Moogle is too far away - stand right next to it first. (Talking to it from here would make the game walk you over to it.)')
    return
  end
  local missing = missing_slips(found)
  if KK_LAST_CHECK then KK_LAST_CHECK.missing = missing end
  if #missing > 0 then
    local parts = {}
    for _, n in ipairs(missing) do parts[#parts + 1] = string.format('%02d', n) end
    chat(string.format('Slip check: %d storage slip(s) are not in any bag (%s). Run //kk buy at a Porter Moogle to buy the missing ones (1,000 gil each); kits for missing slips cannot run until then.',
      #missing, table.concat(parts, ' ')))
  end
  space_warn(found, false)
  if cmd_chain_start then cmd_chain_start(job) end
end


-- ===== Automatic deposits (v0.4.0) =====
-- //slip deposit sends the last staged kit (from //slip stage slip <NN> or
-- //slip active <JOB>) to the Porter Moogle itself: one trade packet per
-- batch (the slip + up to 7 pieces - the trade window holds 8), built with
-- the packets library. The 0x036 item fields are ONE-based ('Item Count 1'
-- .. 'Item Count 9', 'Item Index 1' .. 'Item Index 9'); v0.4.0's zero-based
-- labels silently dropped the first offered item (proven live 2026-11-08:
-- the Moogle answered for the piece but never saw the slip in the trade). After each
-- batch it verifies the pieces actually left Inventory and the slip stayed;
-- any mismatch stops the run cold. Nothing is ever retried automatically.
local depositing = nil
local dep_last = 0
-- v0.8.2: timestamp (os.clock) of the last time the Porter Moogle said it
-- is already taking care of an item - the server's refusal of a second
-- copy of a piece already stored on its slip. Set by the 'incoming text'
-- handler below; read only by the deposit verify-fail path, and only a
-- line that arrived AFTER the current batch was sent counts (a stale line
-- from an earlier attempt is recorded in d.line_at_send and ignored).

local function inv_index_of(all, name)
  local bt = all and all['inventory']
  if type(bt) ~= 'table' then return nil end
  for idx, e in pairs(bt) do
    if type(e) == 'table' and e.id and e.id ~= 0 and item_name(e.id) == name then
      return idx
    end
  end
  return nil
end

local function cmd_deposit()
  if retrieving then chat('A retrieval is running - wait for it to finish first.') return end
  if depositing then chat('A deposit is already running - //kk stop halts it.') return end
  if staging then chat('Staging is still running - wait for Staging done, then //kk deposit.') return end
  if not pending_kit then
    chat('No kit is staged. Run //kk stage slip <NN> or //kk active <JOB> first, then //kk deposit.')
    return
  end
  local ok_pk, packets = pcall(require, 'packets')
  if not ok_pk or not packets then
    chat('Deposit unavailable: the packets library could not be loaded. Trade the kit by hand instead.')
    return
  end
  local mob = find_moogle()
  if not mob or not mob.id then
    chat('No Porter Moogle nearby (a Pilgrim Moogle works too) - stand next to one and try again.')
    return
  end
  if moogle_too_far(mob) then
    chat('The Porter Moogle is too far away - stand right next to it first.')
    return
  end
  local all = all_items()
  if not all then chat('Could not read your bags - deposit not started.') return end
  local sname = slip_name(pending_kit.slip)
  if not inv_index_of(all, sname) then
    chat(sname .. ' is not in your Inventory - stage the kit first (//kk stage slip ' .. pending_kit.slip .. ').')
    return
  end
  local pieces, missing, held = {}, {}, {}
  for _, nm in ipairs(pending_kit.items) do
    if nm ~= sname then
      if UNSTORABLE_SET[nm] then held[#held + 1] = nm
      elseif inv_index_of(all, nm) then pieces[#pieces + 1] = nm
      else missing[#missing + 1] = nm end
    end
  end
  if #held > 0 then
    chat('Cannot be stored (remembered from an earlier refusal), skipped: ' .. table.concat(held, ', '))
  end
  if #pieces == 0 then
    chat('Nothing to deposit for the Slip ' .. string.format('%02d', pending_kit.slip) .. ' kit - none of its pieces are in Inventory (already on the slip?).')
    return
  end
  if #missing > 0 then
    chat('Not in Inventory (already on the slip, skipped): ' .. table.concat(missing, ', '))
  end
  local batches, cur = {}, {}
  for _, nm in ipairs(pieces) do
    cur[#cur + 1] = nm
    if #cur == 7 then batches[#batches + 1] = cur cur = {} end
  end
  if #cur > 0 then batches[#batches + 1] = cur end
  depositing = {slip = pending_kit.slip, sname = sname, packets = packets,
    mob_id = mob.id, mob_index = mob.index, batches = batches, bi = 1,
    phase = 'send', tries = 0, sent = {}, total_sent = 0, cancelled = false,
    line_at_send = nil, already_stored = nil}
  dep_last = 0
  chat(string.format('Depositing Slip %02d kit: %d piece(s) in %d trade(s). Stay next to the Porter Moogle - //kk stop halts it.',
    pending_kit.slip, #pieces, #batches))
end

local function deposit_tick()
  if not depositing then return end
  if depositing.cancelled then
    chat(string.format('Deposit stopped (Slip %02d): %d piece(s) confirmed deposited before the stop.', depositing.slip, depositing.total_sent))
    depositing = nil
    return
  end
  if os.clock() - dep_last < MOVE_GAP then return end
  dep_last = os.clock()
  local d = depositing
  if d.phase == 'send' then
    local batch = d.batches[d.bi]
    if not batch then
      chat(string.format('Deposit done (Slip %02d): %d piece(s) deposited. The slip is back in your Inventory.', d.slip, d.total_sent))
      d.outcome = 'done'
      if pending_kit and pending_kit.slip == d.slip then pending_kit = nil end
      depositing = nil
      return
    end
    local all = all_items()
    if not all then chat('Deposit aborted - could not read your bags.') depositing = nil return end
    local data = {['Target'] = d.mob_id, ['Target Index'] = d.mob_index}
    for i = 1, 9 do data['Item Count ' .. i] = 0 data['Item Index ' .. i] = 0 end
    local sent = {}
    local slot = 0
    local function offer(name)
      local idx = inv_index_of(all, name)
      if not idx then return false end
      slot = slot + 1
      data['Item Count ' .. slot] = 1
      data['Item Index ' .. slot] = idx
      sent[#sent + 1] = {name = name, idx = idx}
      return true
    end
    if not offer(d.sname) then
      chat('Deposit STOPPED - ' .. d.sname .. ' left Inventory before the trade. Nothing more will be sent.')
      depositing = nil
      return
    end
    for _, nm in ipairs(batch) do
      if not offer(nm) then
        chat('Deposit STOPPED - ' .. nm .. ' is no longer in Inventory, so this trade was NOT sent. Re-stage the kit and try again.')
        depositing = nil
        return
      end
    end
    data['Number of Items'] = slot
    local pkt = d.packets.new('outgoing', 0x036, data)
    d.packets.inject(pkt)
    d.sent = sent
    d.tries = 0
    d.line_at_send = moogle_already_at
    d.phase = 'verify'
    return
  end
  -- phase 'verify': every traded piece must be gone, the slip must remain
  local all = all_items()
  if not all then chat('Deposit aborted - could not read your bags.') depositing = nil return end
  local ok = true
  for _, s in ipairs(d.sent) do
    local idx = inv_index_of(all, s.name)
    if s.name == d.sname then
      if not idx then ok = false end
    else
      if idx then ok = false end
    end
  end
  if ok then
    d.total_sent = d.total_sent + (#d.sent - 1)
    chat(string.format('  deposited: %d piece(s) onto Slip %02d (trade %d of %d)', #d.sent - 1, d.slip, d.bi, #d.batches))
    d.bi = d.bi + 1
    d.phase = 'send'
    return
  end
  d.tries = d.tries + 1
  if d.tries < 5 then return end
  -- v0.8.2: the Moogle refuses a second copy of a piece already stored on
  -- the slip ("Kupo? I'm already taking care of that item for you."). If
  -- that line arrived after this batch was sent AND the batch held exactly
  -- one piece, the piece is already parked: note it, leave the extra copy
  -- in Inventory, and finish the deposit as done so the chain can move on
  -- to the next kit. A multi-piece batch cannot identify the refused piece,
  -- and no line at all means an unknown failure - both still stop cold.
  local line_after_send = moogle_already_at ~= nil and moogle_already_at ~= d.line_at_send
  if line_after_send and #d.sent == 2 then
    local only = d.sent[2].name
    chat(string.format('Deposit note (Slip %02d): %s is already on the slip - the Porter Moogle refused a second copy. Left in Inventory and skipped for this run.', d.slip, only))
    d.already_stored = {only}
    d.outcome = 'done'
    if pending_kit and pending_kit.slip == d.slip then pending_kit = nil end
    depositing = nil
    return
  end
  -- v0.9.8: a trade refused CLEAN - the slip is still in
  -- Inventory and every piece of the batch is still there, so
  -- nothing was taken and nothing is half-moved. One piece in
  -- the batch is something the Moogle will not store (on a
  -- trial, augmented, or a copy already stored whose refusal
  -- line did not arrive). Isolate instead of stopping: a
  -- multi-piece batch is retried one piece at a time, and a
  -- piece that fails alone is named, left in Inventory,
  -- remembered in the cannot-be-stored list, and skipped -
  -- the deposit (and the chain) moves on. A failure that is
  -- NOT clean (the slip gone, or some pieces moved and
  -- others not) still stops cold below.
  local slip_present = inv_index_of(all, d.sname) ~= nil
  local batch_now = d.batches[d.bi] or {}
  local any_gone = false
  for _, nm in ipairs(batch_now) do
    if not inv_index_of(all, nm) then any_gone = true end
  end
  if slip_present and not any_gone and #batch_now > 1 then
    local nb = {}
    for i = 1, d.bi - 1 do nb[#nb + 1] = d.batches[i] end
    for _, nm in ipairs(batch_now) do nb[#nb + 1] = {nm} end
    for i = d.bi + 1, #d.batches do nb[#nb + 1] = d.batches[i] end
    d.batches = nb
    chat(string.format('Deposit note (Slip %02d): that trade did not land and nothing moved - one piece in it cannot be stored. Retrying the pieces one at a time to find it.', d.slip))
    d.tries = 0
    d.phase = 'send'
    return
  end
  if slip_present and not any_gone and #batch_now == 1 then
    local nm = batch_now[1]
    d.unstorable = d.unstorable or {}
    d.unstorable[#d.unstorable + 1] = nm
    UNSTORABLE_SET[nm] = true
    if deriv.char then
      deriv.unstorable[nm] = true
      save_deriv()
    end
    chat(string.format('Deposit note (Slip %02d): %s cannot be stored - the Moogle will not take it (on a trial, or augmented). Left in your bags and remembered; //kk clearskips forgets it once it can be stored.', d.slip, nm))
    d.bi = d.bi + 1
    d.tries = 0
    d.phase = 'send'
    return
  end
  if line_after_send then
    chat('Deposit note: the Porter Moogle said it is already taking care of an item in this kit - check which piece is already on the slip before re-running.')
  end
  chat('Deposit STOPPED - the trade did not land as expected (pieces still in Inventory, or the slip is missing). Check the kit by hand; nothing more will be sent.')
  depositing = nil
end


-- ===== Trade/menu packet recorder =====
-- While armed (//slip record), prints outgoing trade packets (0x036/0x037)
-- and NPC menu packets (outgoing 0x05B/0x05C, incoming 0x034) as hex, each
-- with the packets library's own parsed field labels where it has them.
-- Deposits were built from the 2026-11-08 deposit captures; retrieval needs
-- ONE manual retrieval captured the same way (trade a slip alone, pick a
-- piece, finish) - the menu-selection packet has never been captured yet.
local record_armed = false
local record_count = 0
local function to_hex(data)
  local out = {}
  for i = 1, #data do out[#out + 1] = string.format('%02X', data:byte(i)) end
  return table.concat(out, ' ')
end
local function dump_parsed(dir, data)
  local ok_pk, packets = pcall(require, 'packets')
  if not ok_pk or not packets or not packets.parse then return end
  local ok, parsed = pcall(packets.parse, dir, data)
  if not ok or type(parsed) ~= 'table' then return end
  local keys = {}
  for k in pairs(parsed) do keys[#keys + 1] = k end
  table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  for _, k in ipairs(keys) do
    local v = parsed[k]
    if type(v) == 'number' or type(v) == 'boolean' then
      chat(string.format('    %s = %s', tostring(k), tostring(v)))
    elseif type(v) == 'string' and #v > 0 and #v <= 48 then
      chat(string.format('    %s = "%s"', tostring(k), v))
    end
  end
end
local function dump_packet(dir, id, data)
  record_count = record_count + 1
  local hex = to_hex(data)
  chat(string.format('CAPTURE %s 0x%03X (%d bytes):', dir, id, #data))
  for i = 1, #hex, 96 do chat('  ' .. hex:sub(i, i + 95)) end
  dump_parsed(dir, data)
end
local function cmd_record()
  record_armed = not record_armed
  if record_armed then
    record_count = 0
    chat('Recorder ARMED (wide). Now do ONE manual Porter Moogle RETRIEVAL: trade a slip ALONE, pick ONE piece to retrieve, then finish the menu. Then //kk record again to disarm, and send screenshots of the CAPTURE and PKT lines.')
  else
    chat(string.format('Recorder disarmed - %d packet(s) captured this session.', record_count))
  end
end
windower.register_event('outgoing chunk', function(id, data, modified, injected, blocked)
  if not record_armed then return end
  if id == 0x036 or id == 0x037 or id == 0x05B or id == 0x05C then
    dump_packet('out', id, data)
  elseif id ~= 0x015 then
    -- v0.6.3 wide mode: log every other outgoing packet ID, so a manual
    -- retrieval shows the FULL conversation (any packet the client sends
    -- that the narrow filter never looked for will appear here).
    record_count = record_count + 1
    chat(string.format('PKT out 0x%03X (%d bytes)', id, #data))
  end
end)
-- (the recorder's 0x034 capture lives in the Retrieval section's single
-- incoming-chunk handler, end of file)

windower.register_event('addon command', function(cmd, ...)
  local args = {...}
  local sub = (cmd or ''):lower()
  if chain and (sub == 'stage' or sub == 'deposit' or sub == 'retrieve' or sub == 'active' or sub == 'check' or sub == 'slipdump' or sub == 'buy' or sub == 'makespace' or sub == 'tuck') then
    chat('An active chain is running - //kk stop first if you want manual control.')
  elseif sub:match('^%a+/%a+$') then
    local mj, sj = sub:upper():match('^(%a+)/(%a+)$')
    if (ALL_JOBS[mj] or mj == 'BLM') and (ALL_JOBS[sj] or sj == 'BLM') then
      if cmd_jobchange then cmd_jobchange(mj, sj) end
    else
      chat('Usage: //kk <MAIN>/<SUB> with real job abbreviations - e.g. //kk WAR/SAM.')
    end
  elseif ALL_JOBS[sub:upper()] or sub:upper() == 'BLM' then
    chat('Name both jobs: //kk ' .. sub:upper() .. '/<SUB> changes main and sub together, then runs the gear chain for the main job - e.g. //kk WAR/SAM.')
  elseif sub == 'plan' then
    cmd_plan((args[1] or 'all'):upper(), scan())
  elseif sub == 'active' then
    local j = (args[1] or ''):upper()
    if ALL_JOBS[j] or j == 'BLM' or j == 'NONE' then cmd_active(j, scan()) else chat('Usage: //kk active <JOB|none> - any of the 22 jobs, or none to park everything') end
  elseif sub == 'check' then
    local j = (args[1] or ''):upper()
    if ALL_JOBS[j] or j == 'BLM' or j == 'NONE' then cmd_active(j, scan(), true) else chat('Usage: //kk check <JOB|none> - see what //kk active would park and pull, without moving anything') end
  elseif sub == 'review' then
    cmd_review((args[1] or ''):upper())
  elseif sub == 'approve' then
    cmd_approve((args[1] or ''):upper())
  elseif sub == 'refresh' then
    cmd_refresh((args[1] or ''):upper())
  elseif sub == 'add' then
    cmd_add((args[1] or ''):upper(), table.concat(args, ' ', 2))
  elseif sub == 'never' then
    cmd_never(args)
  elseif sub == 'deposit' then
    cmd_deposit()
  elseif sub == 'retrieve' then
    cmd_retrieve((args[1] or ''):upper(), args[2])
  elseif sub == 'tuck' then
    cmd_tuck(false)
  elseif sub == 'pullslips' then
    if cmd_pullslips then cmd_pullslips(false) else chat('The slip pull is unavailable in this build.') end
  elseif sub == 'record' then
    cmd_record()
  elseif sub == 'stage' then
    cmd_stage((args[1] or ''):upper(), args[2])
  elseif sub == 'stop' then
    local any = false
    if chain then chain.cancelled = true any = true chat('Stopping the active chain after the current step...') end
    if retrieving then retrieving.cancelled = true any = true chat('Stopping the retrieval after the current check...')
    elseif depositing then depositing.cancelled = true any = true chat('Stopping the deposit after the current check...')
    elseif staging then staging.cancelled = true any = true chat('Stopping staging after the current move...')
    elseif tucking then tucking.cancelled = true any = true chat('Stopping the tuck after the current move...')
    elseif pulling then pulling.cancelled = true any = true chat('Stopping the slip pull after the current move...')
    elseif probing then probing.cancelled = true any = true chat('Stopping the probe after the current check...') end
    if jobchanging then jobchanging.cancelled = true any = true chat('Stopping the job change after the current check...') end
    if dumping then dumping.cancelled = true any = true chat('Stopping the slip dump after the current slip...') end
    if BUY.state then BUY.state.cancelled = true any = true chat('Stopping the buy after the current slip...') end
    if BUY.space then BUY.space.cancelled = true any = true chat('Stopping makespace after the current move...') end
    if not any then chat('Nothing is running.') end
  elseif sub == 'panel' then
    if _panel_toggle_impl then _panel_toggle_impl() else chat('The on-screen picker is unavailable in this build.') end
  elseif sub == 'mouselog' then
    MOUSELOG = not MOUSELOG
    chat('Mouse logging is ' .. (MOUSELOG and 'ON - click a panel button once, then read the [kkmouse] lines.' or 'OFF.'))
  elseif sub == 'menulog' then
    menu_log_on = not menu_log_on
    chat('Menu logging is now ' .. (menu_log_on and 'ON - menu packets will be printed while an engine runs.' or 'OFF.'))
  elseif sub == 'clearskips' then
    cmd_clearskips()
  elseif sub == 'slips' then
    cmd_slips(scan())
  elseif sub == 'slipdump' then
    if cmd_slipdump then cmd_slipdump() else chat('The slip dump is unavailable in this build.') end
  elseif sub == 'buy' then
    if BUY.cmd then BUY.cmd(args[1]) else chat('Buying slips is unavailable in this build.') end
  elseif sub == 'makespace' then
    if BUY.makespace then BUY.makespace(args[1]) else chat('Makespace is unavailable in this build.') end
  elseif sub == 'itemtypes' then
    if BUY.itemtypes then BUY.itemtypes() else chat('The item-types list is unavailable in this build.') end
  elseif sub == 'help' or sub == '' then
    chat('KupoKit v' .. _addon.version .. ' - one-stop job change + inventory: park every other job\'s gear on storage slips, pull the active job\'s gear off them.')
    chat('//kk <MAIN>/<SUB> - change jobs (e.g. //kk WAR/SAM) at a Moogle, confirm the change landed, then run the gear chain for MAIN')
    chat('//kk active <JOB> - run the full Active chain without changing jobs: park everything else first, then pull JOB gear off its slips, hands-free')
    chat('//kk active none - park EVERYTHING mapped (no job protected, nothing retrieved) | //kk deposit - send the staged kit to the Porter Moogle')
    chat('//kk check <JOB> - dry-run: print what //kk active would protect, park and pull for that job, without moving anything (no Moogle needed)')
    chat('//kk plan <JOB> - per-slip deposit plan for one non-focus job (dry-run)')
    chat('//kk plan all - summary counts | //kk plan unused - the unused pool | //kk slips - slips you carry')
    chat('//kk slipdump - at a Porter Moogle: read every slip you carry (taking nothing off them) and save the full contents list to data/<your name>_slipdump.txt')
    chat('//kk buy [NN] - at a Porter Moogle: buy every storage slip you are missing (1,000 gil each), or just slip NN')
    chat('//kk makespace [NN|any] - move consumables (food, medicines, tools, stackable non-gear) from Inventory to your Sack/Satchel until there is room for a run (or NN free slots; any moves every movable one out, Mog Case too)')
    chat('//kk itemtypes - list your Inventory with the item facts makespace reads (type, stack, slots) and what it would move')
    chat('//kk stage <JOB|all|unused> - gather that gear into Inventory, one piece at a time')
    chat('//kk stage slip <NN> - gather one slip + its pieces | //kk stop - halt a staging run or a job change')
    chat('//kk retrieve <JOB> - pull that job\'s pieces off their slips | //kk retrieve slip <NN> - pull everything off one slip')
    chat('//kk tuck - move equipment sitting in Inventory into your wardrobes, storage slips back into your Case, and Trump Cards/cases into Inventory; Shihei/toolbags come into Inventory on /NIN and go back to your Sack on any other sub (the Active chain tucks last, on its own)')
    chat('//kk pullslips - pull every storage slip from your Case into Inventory (the Active chain does this first, on its own)')
    chat('//kk clearskips - forget the cannot-be-stored list (pieces the Moogle refused - on a trial, or augmented) so they are tried again')
    chat('//kk panel - open or close the on-screen job picker: click a main job, click a sub job, click CHANGE')
    chat('//kk menulog - turn the menu diary on or off (default off; the menu sensor always runs, this only toggles the printing)')
    chat('//kk record - arm/disarm the trade-packet recorder (do one manual Moogle trade while armed)')
    chat('//kk review <JOB> - the derived list for a job (source, count, draft or approved) | //kk approve <JOB|all> - approve derived lists (saved per character)')
    chat('//kk refresh <JOB> - re-scan the GearSwap file for a fresh draft | //kk add <JOB> <item name> - hand-add a piece the scan cannot see')
    chat('//kk never <item name> - never park a piece | //kk never list | //kk never remove <item name>')
  else
    chat('Unknown command. //kk help for usage.')
  end
end)

windower.register_event('prerender', function() stage_tick() deposit_tick() if _probe_tick_impl then _probe_tick_impl() end if _dump_tick_impl then _dump_tick_impl() end if BUY.tick then BUY.tick() end if BUY.space_tick then BUY.space_tick() end if _retrieve_tick_impl then _retrieve_tick_impl() end if _tuck_tick_impl then _tuck_tick_impl() end if _pull_tick_impl then _pull_tick_impl() end if _jobchange_tick_impl then _jobchange_tick_impl() end if _chain_tick_impl then _chain_tick_impl() end end)

windower.register_event('load', function()
  chat('v' .. _addon.version .. ' loaded - //kk WAR/SAM changes jobs + gear | //kk active <JOB> | //kk help.')
  ensure_derivation()
end)

-- ===== Retrieval (v0.5.0) =====
-- //slip retrieve <JOB> | //slip retrieve slip <NN>: trade the slip alone to
-- the Porter Moogle (the proven 0x036 builder, one item), read the menu
-- packet (incoming 0x034) for its Zone/Menu ID, then answer with 0x05B
-- selections. Menu order is the game's own storage order: job (WAR..RUN),
-- then slot (head, body, hands, legs, feet) - proven on Slips 27/30/33,
-- 2026-11-08. Order keys come from Windower item data (the jobs/slots
-- bitmasks) at runtime. Every selection is verified by what actually
-- arrives in Inventory. v0.8.5: once the menu packet lands, the modeled
-- contents are replaced by the slip's real contents read from the
-- packet's stored-item bitmask, and a surprise arrival ABORTS the run
-- (the pre-v0.8.5 adapt-and-continue behaviour is what cascaded into
-- unlisted pieces in the 2026-11-14 SAM run).
local ret_last = 0

local function res_by_name()
  local m = {}
  if res_items then
    for id, e in pairs(res_items) do
      local nm = e and (e.en or e.english or e.name)
      if nm and not m[nm] then m[nm] = e end
    end
  end
  return m
end

local function bit_is_set(v, b) return math.floor((v or 0) / 2^b) % 2 == 1 end

local function order_key(e)
  if not e then return nil end
  local jb, count = nil, 0
  for b = 0, 30 do if bit_is_set(e.jobs, b) then jb = b count = count + 1 end end
  if count ~= 1 then return nil end
  for b = 4, 8 do if bit_is_set(e.slots, b) then return jb * 100 + b end end
  return nil
end

local function inv_counts()
  local counts = {}
  local all = all_items()
  if not all then return counts end
  local bt = all['inventory']
  if type(bt) == 'table' then
    for idx, e in pairs(bt) do
      if type(e) == 'table' and e.id and e.id ~= 0 then
        local nm = item_name(e.id)
        if nm then counts[nm] = (counts[nm] or 0) + (e.count or 1) end
      end
    end
  end
  return counts
end

-- v0.8.5: the slip's ACTUAL stored contents, read from the menu
-- packet's stored-item bitmask (the PorterPacker pattern,
-- source-verified 2026-11-13): raw bytes at 0-based offsets 8..31
-- of the 0x034 carry one bit per item in the slip's full list -
-- bit i corresponds to the item at ORDER_IN_SLIP i, and a set bit
-- means that item is really stored. A stored piece's menu option
-- index is the number of set bits before its position, which is
-- exactly its rank in the list this returns. Bit tests are
-- arithmetic (bit_is_set above), so there is no bit-library
-- dependency to guard; a packet too short to hold the mask
-- returns nil and the caller keeps the modeled contents as a
-- fallback.
local function bitmask_contents(slip, data)
  if type(data) ~= 'string' or #data < 32 then return nil end
  local bypos = {}
  for nm, s in pairs(SLIP_OF) do
    if s == slip and ORDER_IN_SLIP[nm] then bypos[ORDER_IN_SLIP[nm]] = nm end
  end
  local out = {}
  for i = 0, 191 do
    local byte = data:byte(9 + math.floor(i / 8))
    if byte and bit_is_set(byte, i % 8) and bypos[i] then
      out[#out + 1] = {name = bypos[i], key = i}
    end
  end
  return out
end

-- Menu answers (0x05B), field signatures per the working public addons on
-- this same library (sparks / Voidslacker): a SELECTION carries
-- _unknown1 = 0; the EXIT answer is Option Index 0 with _unknown1 = 16384
-- (the 2016 Windower-forum cancel signature). v0.5.0/v0.6.0 sent
-- _unknown1 = 1 on selections - a misread of the manual capture (that 1 is
-- the _unknown2 byte) - and the server silently ignored every answer
-- (proven live 2026-11-13: trade + menu fine, nothing ever arrived).
local function send_menu_answer(d, option, unknown1, auto)
  local m = d.menu or {}
  local data = {
    ['Target'] = m['Target'] or m['NPC'] or d.mob_id,
    ['Target Index'] = m['Target Index'] or m['NPC Index'] or d.mob_index,
    ['Option Index'] = option,
    ['_unknown1'] = unknown1,
    ['Automated Message'] = auto,
    ['_unknown2'] = 0,
  }
  if m['Menu ID'] then data['Menu ID'] = m['Menu ID'] end
  if m['Zone'] then data['Zone'] = m['Zone'] end
  d.packets.inject(d.packets.new('outgoing', 0x05B, data))
end

local function ret_abort(msg)
  local d = retrieving
  if d and d.menu_seen and d.packets then
    -- v0.7.0: the session menu packet was blocked from the client,
    -- so there is no on-screen menu to cancel by hand - close the
    -- server session with the exit answer before dropping the run.
    pcall(send_menu_answer, d, 0, 16384, false)
  end
  chat('Retrieve STOPPED - ' .. msg)
  retrieving = nil
end

cmd_retrieve = function(arg, arg2, skip_slips)
  ret_status = 'error'
  if retrieving then chat('A retrieval is already running - //kk stop halts it.') return end
  if depositing then chat('A deposit is running - wait for it to finish first.') return end
  if staging then chat('Staging is running - wait for Staging done first.') return end
  local ok_pk, packets = pcall(require, 'packets')
  if not ok_pk or not packets then
    chat('Retrieve unavailable: the packets library could not be loaded.')
    return
  end
  local mob = find_moogle()
  if not mob or not mob.id then
    chat('No Porter Moogle nearby (a Pilgrim Moogle works too) - stand next to one and try again.')
    return
  end
  if moogle_too_far(mob) then
    chat('The Porter Moogle is too far away - stand right next to it first.')
    return
  end
  local found = scan()
  local want_set, want_slips = {}, {}
  if arg == 'SLIP' then
    local n = tonumber(arg2 or '')
    if not n or n < 1 or n > 33 then chat('Usage: //kk retrieve slip <1-33>') return end
    want_slips[n] = true
  elseif ALL_JOBS[arg] then
    for _, nm in ipairs(LUA_USED_SLIP[arg] or {}) do
      want_set[nm] = nm
      local s = SLIP_OF[nm]
      if s then want_slips[s] = true end
    end
  else
    chat('Usage: //kk retrieve <JOB> | //kk retrieve slip <NN>')
    return
  end
  -- a slip qualifies only if it holds a wanted piece that is NOT in bags
  -- (for 'slip NN' runs, wanted = the whole slip, so it always qualifies).
  -- v0.8.5: the Active chain passes skip_slips - slips whose bitmask
  -- already showed none of the wanted pieces stored this chain. Their
  -- modeled work never changes (the pieces stay out of bags), so
  -- without the skip the chain would re-trade the same slip forever.
  local function slip_has_work(s)
    if skip_slips and skip_slips[s] then return false end
    if arg == 'SLIP' then return true end
    for nm, ws in pairs(want_set) do
      if SLIP_OF[nm] == s and ws and not found[nm] then return true end
    end
    return false
  end
  local slips = {}
  for s in pairs(want_slips) do if slip_has_work(s) then slips[#slips + 1] = s end end
  table.sort(slips)
  if #slips == 0 then
    ret_status = 'none'
    chat('Nothing to retrieve - every piece in question is already in your bags.')
    return
  end
  local n = slips[1]
  local sname = slip_name(n)
  local byname = res_by_name()
  local contents = {}
  for nm, s in pairs(SLIP_OF) do
    if s == n and not found[nm] then
      -- a piece already in ANY bag (wardrobes included) is not on the
      -- slip - v0.7.0 required it to also be un-wanted, which for slip
      -- runs (empty want_set) modeled every mapped piece as stored
      contents[#contents + 1] = {name = nm, key = ORDER_IN_SLIP[nm] or (100000 + (order_key(byname[nm]) or 999999))}
    end
  end
  table.sort(contents, function(a, b)
    if a.key ~= b.key then return a.key < b.key end
    return a.name < b.name
  end)
  local wanted = {}
  for _, c in ipairs(contents) do
    if arg == 'SLIP' or want_set[c.name] then wanted[c.name] = true end
  end
  local nw = 0
  for _ in pairs(wanted) do nw = nw + 1 end
  if nw == 0 then
    ret_status = 'none'
    chat('Nothing to retrieve from Slip ' .. string.format('%02d', n) .. ' - the wanted pieces are already in your bags.')
    return
  end
  local free = inv_free()
  if free ~= nil and free < nw then
    chat(string.format('Not started: Inventory has %d free slot(s) but retrieving needs %d. Free up space first.', free, nw))
    return
  end
  retrieving = {slip = n, sname = sname, packets = packets, mob_id = mob.id,
    mob_index = mob.index, contents = contents, wanted = wanted, got = {},
    extras = {}, phase = 'pull', ticks = 0, menu = nil, menu_seen = false,
    answers = 0, last_answer = 0, menu_clock = 0,
    cur = nil, before = nil, cancelled = false, slips_left = #slips - 1,
    job = (arg ~= 'SLIP') and arg or nil, want_set = want_set,
    bitmask = false, nothing = false,
    label = (arg == 'SLIP') and ('Slip ' .. string.format('%02d', n)) or arg}
  ret_last = 0
  ret_status = 'started'
  chat(string.format('Retrieving from Slip %02d (%s): %d wanted piece(s), %d stored on the slip. Stay next to the Porter Moogle - //kk stop halts it.',
    n, retrieving.label, nw, #contents))
end

local function retrieve_tick_impl()
  if not retrieving then return end
  local d = retrieving
  if d.cancelled then
    if d.menu_seen and d.packets then pcall(send_menu_answer, d, 0, 16384, false) end
    chat(string.format('Retrieve stopped (Slip %02d): %d piece(s) retrieved before the stop. The Moogle session was closed by the addon.', d.slip, #d.got))
    retrieving = nil
    return
  end
  if os.clock() - ret_last < MOVE_GAP then return end
  ret_last = os.clock()
  if d.phase == 'pull' then
    local all = all_items()
    if not all then ret_abort('could not read your bags.') return end
    if inv_index_of(all, d.sname) then d.phase = 'trade' return end
    for _, bag in ipairs(BAGS) do
      local bt = all[bag]
      if type(bt) == 'table' then
        for idx, e in pairs(bt) do
          if type(e) == 'table' and e.id and e.id ~= 0 and item_name(e.id) == d.sname then
            pcall(windower.ffxi.get_item, BAG_ID[bag], idx, 1)
            d.phase = 'pull_verify' d.ticks = 0
            return
          end
        end
      end
    end
    ret_abort(d.sname .. ' is not in any bag.')
  elseif d.phase == 'pull_verify' then
    d.ticks = d.ticks + 1
    local all = all_items()
    if all and inv_index_of(all, d.sname) then d.phase = 'trade' return end
    if d.ticks > 4 then ret_abort('could not pull ' .. d.sname .. ' into Inventory.') end
  elseif d.phase == 'trade' then
    local all = all_items()
    if not all then ret_abort('could not read your bags.') return end
    local idx = inv_index_of(all, d.sname)
    if not idx then ret_abort(d.sname .. ' left Inventory before the trade.') return end
    local data = {['Target'] = d.mob_id, ['Target Index'] = d.mob_index}
    for i = 1, 9 do data['Item Count ' .. i] = 0 data['Item Index ' .. i] = 0 end
    data['Item Count 1'] = 1
    data['Item Index 1'] = idx
    data['Number of Items'] = 1
    d.packets.inject(d.packets.new('outgoing', 0x036, data))
    d.phase = 'wait_menu' d.ticks = 0
  elseif d.phase == 'wait_menu' then
    if d.menu_seen then d.phase = 'select' return end
    d.ticks = d.ticks + 1
    if d.ticks > 8 then ret_abort('the Moogle menu did not answer.') end
  elseif d.phase == 'select' then
    local cur, cur_idx = nil, nil
    for i, c in ipairs(d.contents) do
      if d.wanted[c.name] then cur, cur_idx = c.name, i - 1 break end
    end
    if not cur then
      -- v0.8.5: with bitmask contents and nothing picked yet, an
      -- empty wanted set means the slip really holds none of the
      -- wanted pieces - the finish path exits the session cleanly
      -- and verify_fin reports it as nothing-to-retrieve.
      if d.bitmask and d.answers == 0 then d.nothing = true end
      d.phase = 'finish' return
    end
    -- v0.7.0: the menu packet was blocked from the client, so the
    -- session belongs to the addon alone (the PorterPacker pattern) -
    -- answer promptly, like every working automation does.
    local ref = (d.answers == 0) and (d.menu_clock or 0) or (d.last_answer or 0)
    local wait = (d.answers == 0) and 0.3 or 2.0
    if os.clock() - ref < wait then return end
    d.cur = cur
    d.before = inv_counts()
    send_menu_answer(d, cur_idx, 0, true)
    d.answers = d.answers + 1
    d.last_answer = os.clock()
    chat(string.format('  answer sent (menu +%.1fs): %s', os.clock() - (d.menu_clock or 0), cur))
    d.phase = 'verify' d.ticks = 0
  elseif d.phase == 'verify' then
    d.ticks = d.ticks + 1
    local counts = inv_counts()
    if (counts[d.cur] or 0) > (d.before[d.cur] or 0) then
      -- the selected piece arrived: retire it from the session
      -- contents (later picks re-rank against what remains) and
      -- move on to the next wanted piece
      for i, c in ipairs(d.contents) do
        if c.name == d.cur then table.remove(d.contents, i) break end
      end
      d.got[#d.got + 1] = d.cur
      chat('  retrieved: ' .. d.cur)
      d.phase = 'select'
      return
    end
    -- v0.8.5: any OTHER arrival means the menu's real contents did
    -- not match what was read from the bitmask - stop instead of
    -- adapting. The pre-v0.8.5 adapt-and-continue path is what
    -- cascaded into unlisted pieces in the 2026-11-14 SAM run:
    -- every surprise arrival shifted the modeled order and the
    -- next pick landed on another neighbour.
    local arrived = nil
    for nm, ct in pairs(counts) do
      if nm ~= d.sname and ct > (d.before[nm] or 0) then arrived = nm break end
    end
    if arrived then
      ret_abort('a different piece arrived than the one selected (' .. arrived .. ' instead of ' .. tostring(d.cur) .. ') - the slip contents cannot be trusted, so the run stops here. The Moogle session was closed by the addon.')
      return
    end
    if d.ticks > 5 then
      ret_abort('the last selection did not arrive (' .. tostring(d.cur) .. '). The Moogle session was closed by the addon.')
    end
  elseif d.phase == 'finish' then
    if d.answers > 0 and os.clock() - (d.last_answer or 0) < 2.0 then return end
    send_menu_answer(d, 0, 16384, false)
    d.phase = 'verify_fin' d.ticks = 0
  elseif d.phase == 'verify_fin' then
    d.ticks = d.ticks + 1
    local all = all_items()
    if all and inv_index_of(all, d.sname) then
      d.outcome = 'done'
      if d.nothing then
        -- v0.8.5: the bitmask showed none of the wanted pieces on
        -- this slip - a clean, successful run that retrieved zero,
        -- reported as such (the chain counts it as handled, not as
        -- a slip pulled from, and does not retry it this chain)
        chat(string.format('Nothing to retrieve from Slip %02d - none of the wanted pieces are stored on it.', d.slip))
      else
        local line = string.format('Retrieve done (Slip %02d): %d piece(s) back in your bags.', d.slip, #d.got)
        if #d.extras > 0 then line = line .. ' Plus ' .. #d.extras .. ' unlisted piece(s): ' .. table.concat(d.extras, ', ') end
        chat(line)
      end
      if d.slips_left > 0 then
        chat(d.slips_left .. ' more slip(s) hold wanted pieces - run //kk retrieve ' .. d.label .. ' again for the next one.')
      end
      retrieving = nil
      return
    end
    if d.ticks > 6 then
      chat('Retrieve finished (Slip ' .. string.format('%02d', d.slip) .. '): ' .. #d.got .. ' piece(s) retrieved, but the slip return was not confirmed - check the Moogle menu is closed.')
      retrieving = nil
    end
  end
end

windower.register_event('incoming chunk', function(id, data, modified, injected, blocked)
  -- v1.1.0: swallow the interaction reply to KupoKit's own
  -- Moogle poke during a native job change, so the Moogle's
  -- menu never opens.
  if id == 0x02E and jobchanging and jobchanging.block_poke then
    jobchanging.block_poke = false
    return true
  end
  if record_armed and id == 0x034 then dump_packet('in', id, data) end
  if record_armed and id >= 0x030 and id <= 0x05F and id ~= 0x034 and id ~= 0x038 then
    record_count = record_count + 1
    chat(string.format('PKT in 0x%03X (%d bytes)', id, #data))
  end
  -- Menu diary (the v0.8.9 diagnostic, kept in 1.0 behind the
  -- //kk menulog toggle, default OFF): print every menu packet
  -- (0x034) that arrives while any engine or the Active chain
  -- is running - menu id, target, and what was running. Print
  -- only: this block never returns and never touches state;
  -- the claim branches below behave exactly as before.
  if menu_log_on and id == 0x034 and (chain or depositing or probing or retrieving or staging) then
    local menu_txt, tgt_txt = 'unparsed', 'unparsed'
    local ok_pk, pk = pcall(require, 'packets')
    if ok_pk and pk and pk.parse then
      local ok, parsed = pcall(pk.parse, 'incoming', data)
      if ok and type(parsed) == 'table' then
        menu_txt = tostring(parsed['Menu ID'])
        tgt_txt = tostring(parsed['Target'])
      end
    end
    local during = 'chain ' .. tostring(chain and chain.job) .. ' ' ..
      tostring(chain and chain.phase) .. '/' .. tostring(chain and chain.sub)
    if depositing then
      during = 'deposit slip ' .. string.format('%02d', depositing.slip or 0) ..
        ' (engine target ' .. tostring(depositing.mob_id) .. ')'
    elseif probing then
      during = 'probe slip ' .. string.format('%02d', probing.slip or 0) ..
        ' (engine target ' .. tostring(probing.mob_id) .. ')'
    elseif retrieving then
      during = 'retrieve slip ' .. string.format('%02d', retrieving.slip or 0) ..
        ' (engine target ' .. tostring(retrieving.mob_id) .. ')'
    elseif staging then
      during = 'staging'
    end
    chat('menu log: 0x034 menu=' .. menu_txt .. ' target=' .. tgt_txt .. ' during ' .. during)
  end
  -- v0.8.7: a probe session (the chain reading a kit slip's real
  -- contents before depositing) claims its menu the same way a
  -- retrieval does - same single handler, keyed by which engine is
  -- running; the two never run at once. The probe reads the stored
  -- set from the bitmask and picks nothing.
  if probing and id == 0x034 and not probing.menu_seen then
    local ok_pk, pk = pcall(require, 'packets')
    if ok_pk and pk and pk.parse then
      local ok, parsed = pcall(pk.parse, 'incoming', data)
      if ok and type(parsed) == 'table'
        and (not parsed['Target'] or not probing.mob_id or parsed['Target'] == probing.mob_id) then
        probing.menu = parsed
        probing.menu_seen = true
        probing.menu_clock = os.clock()
        local bm = bitmask_contents(probing.slip, data)
        if bm then
          local set = {}
          for _, c in ipairs(bm) do set[c.name] = true end
          probing.stored = set
        end
        return true
      end
    end
  end
  -- v1.8.2: a slip-dump session claims its menu exactly like
  -- a probe does - same single handler, keyed by which engine
  -- is running; the two never run at once. The dump records
  -- the slip's real contents from the bitmask, picks nothing.
  if dumping and id == 0x034 and not dumping.menu_seen then
    local ok_pk, pk = pcall(require, 'packets')
    if ok_pk and pk and pk.parse then
      local ok, parsed = pcall(pk.parse, 'incoming', data)
      if ok and type(parsed) == 'table'
        and (not parsed['Target'] or not dumping.mob_id or parsed['Target'] == dumping.mob_id) then
        dumping.menu = parsed
        dumping.menu_seen = true
        dumping.menu_clock = os.clock()
        dumping.contents = bitmask_contents(dumping.slip, data)
        return true
      end
    end
  end
  -- v1.9.0: a buy session claims its menu the same way -
  -- one poke, one menu, one pick answer, nothing rendered.
  if BUY.state and id == 0x034 and not BUY.state.menu_seen then
    local ok_pk, pk = pcall(require, 'packets')
    if ok_pk and pk and pk.parse then
      local ok, parsed = pcall(pk.parse, 'incoming', data)
      if ok and type(parsed) == 'table'
        and (not parsed['Target'] or not BUY.state.mob_id or parsed['Target'] == BUY.state.mob_id) then
        BUY.state.menu = parsed
        BUY.state.menu_seen = true
        BUY.state.menu_clock = os.clock()
        return true
      end
    end
  end
  -- v0.8.8: a deposit claims its store menu the same way a
  -- retrieval claims its menu. Menu IDs are zone-scoped
  -- (Mhaura 337/338, Sheol Gaol 14/13 - live 2026-11-18), so
  -- the branches claim by session and target, not by number:
  -- probe/retrieve take the first menu their session
  -- produces; deposit latches onto the first menu number of
  -- the run and claims only that number afterwards. The deposit engine sends no 0x05B at all -
  -- it injects the 0x036 trade and verifies by bag scans, and the
  -- deposit completes server-side with the menu un-answered - but
  -- the un-claimed 337 still reaches the client and opens the
  -- Moogle's event/dialogue state, which then sits in front of the
  -- next kit (live, 2026-11-15, BRD -> WAR: three stalls at kit
  -- transitions right after a "Deposit done", each cleared by Alex
  -- pressing Enter by hand). Claim it while a deposit is running
  -- and nothing renders; no answer is sent and no deposit state
  -- changes - the verify logic is untouched.
  if depositing and id == 0x034 then
    local ok_pk, pk = pcall(require, 'packets')
    if ok_pk and pk and pk.parse then
      local ok, parsed = pcall(pk.parse, 'incoming', data)
      if ok and type(parsed) == 'table'
        and (not parsed['Target'] or not depositing.mob_id or parsed['Target'] == depositing.mob_id)
        and (not depositing.menu_id or parsed['Menu ID'] == depositing.menu_id) then
        -- v0.9.1 (= v0.8.10 on the Stef line): claim AND close.
        -- Store the parsed menu and send the standard exit answer
        -- (the same call retrieve/probe use) so the server-side
        -- conversation ends here; claiming the menu without
        -- answering it left the session half-open - the next kit's
        -- trades were ignored and the player was held in the event
        -- afterwards (live-proven and fixed on v0.8.10, 2026-11-16).
        -- One exit per claimed menu.
        depositing.menu_id = parsed['Menu ID']
        depositing.menu = parsed
        if depositing.packets then pcall(send_menu_answer, depositing, 0, 16384, false) end
        return true
      end
    end
  end
  if not retrieving then return end
  if id == 0x034 and not retrieving.menu_seen then
    local ok_pk, pk = pcall(require, 'packets')
    if ok_pk and pk and pk.parse then
      local ok, parsed = pcall(pk.parse, 'incoming', data)
      if ok and type(parsed) == 'table'
        and (not parsed['Target'] or not retrieving.mob_id or parsed['Target'] == retrieving.mob_id) then
        retrieving.menu = parsed
        retrieving.menu_seen = true
        retrieving.menu_clock = os.clock()
        -- v0.8.5: replace the modeled contents with the slip's real
        -- contents from this packet's stored-item bitmask, and
        -- re-derive the wanted set from that truth under the same
        -- want rules cmd_retrieve started with: job runs take their
        -- fielded pieces, slip runs take everything stored, and a
        -- piece already in any bag is never picked (a duplicate can
        -- be both stored and bagged - the bagged copy wins). A nil
        -- mask (short packet) leaves the modeled contents in place.
        local bm = bitmask_contents(retrieving.slip, data)
        if bm then
          retrieving.contents = bm
          retrieving.bitmask = true
          local found_now = scan()
          local w = {}
          for _, c in ipairs(bm) do
            if not found_now[c.name]
              and (not retrieving.job or retrieving.want_set[c.name]) then
              w[c.name] = true
            end
          end
          retrieving.wanted = w
        end
        -- v0.7.0: BLOCK the event packet from the game client (the
        -- PorterPacker pattern). When the client renders its own
        -- menu session, injected answers get discarded whatever
        -- their bytes or timing - proven live across v0.5.0-v0.6.4.
        -- With the packet blocked, the addon answers in the
        -- client's place and nothing appears on screen.
        return true
      end
    end
  end
end)

-- v0.8.2: watch the chat log for the Porter Moogle's already-stored
-- refusal. The line arrives as ordinary incoming text (the same event the
-- JobHUDs proc parsers use); match on the phrase only, whatever window or
-- colour it prints in, and stamp it - the deposit verify-fail path decides
-- whether it belongs to the batch in flight. Never blocks or rewrites text.
windower.register_event('incoming text', function(old, new)
  local text = ((old or '') .. ' ' .. (new or '')):lower()
  if text:find('already taking care of that item', 1, true) then
    moogle_already_at = os.clock()
  end
end)

_retrieve_tick_impl = retrieve_tick_impl

-- ===== Slip probe (v0.8.7) =====
-- Before the Active chain stages a kit, it probes the kit's slip:
-- pull the slip into Inventory if it sits in another bag, trade it
-- ALONE to the Porter Moogle, read the retrieve menu's stored-item
-- bitmask (the v0.8.5 bitmask_contents logic, claimed by the single
-- incoming-chunk handler above), then exit the session with the
-- exit answer WITHOUT picking anything. The chain filters the kit
-- against the stored set the probe read: pieces already on the slip
-- are left out, so the deposit trade that follows holds no
-- duplicate for the Moogle to stop at (the duplicate-poisoning
-- stops of 2026-11-14: the Moogle processes a trade in order and
-- never reaches the pieces behind a duplicate). The probe is a
-- chain-only step - manual //slip stage and //slip deposit keep
-- their v0.8.6 behaviour - and it is strictly best-effort: any
-- failure to complete (the slip cannot be pulled, the menu never
-- answers, the bitmask is unreadable) ends the probe as 'fallback'
-- and the chain deposits the kit unfiltered, exactly as v0.8.6
-- did, with the v0.8.2 already-stored note/stop as the backstop.
local probe_last = 0

local function start_probe(slip)
  local ok_pk, packets = pcall(require, 'packets')
  if not ok_pk or not packets then return false end
  local mob = find_moogle()
  if not mob or not mob.id then return false end
  probing = {slip = slip, sname = slip_name(slip), packets = packets,
    mob_id = mob.id, mob_index = mob.index, phase = 'pull', ticks = 0,
    tries = 0, retried = false, pending = nil, wait_until = 0,
    menu = nil, menu_seen = false, menu_clock = 0, stored = nil,
    outcome = nil, cancelled = false}
  probe_last = 0
  return true
end

local function probe_fallback()
  -- close any session the probe opened, then hand the kit back to
  -- the chain unread: it deposits unfiltered, as v0.8.6 did. The
  -- state clears on the NEXT probe tick (phase 'finishing'), never
  -- immediately: the chain learns an engine finished by watching it
  -- exist and then vanish, and a probe that failed on its very
  -- first tick (the kit slip is in no bag, say) would otherwise die
  -- between two chain ticks, leaving the chain waiting on a run it
  -- never saw.
  local d = probing
  if not d then return end
  if d.menu_seen and d.packets then
    pcall(send_menu_answer, d, 0, 16384, false)
  end
  d.outcome = 'fallback'
  d.phase = 'finishing'
end

local function probe_tick_impl()
  if not probing then return end
  local d = probing
  if d.cancelled or (chain and chain.cancelled) then
    if d.menu_seen and d.packets then pcall(send_menu_answer, d, 0, 16384, false) end
    probing = nil
    return
  end
  if d.phase == 'finishing' then probing = nil return end
  if os.clock() - probe_last < MOVE_GAP then return end
  probe_last = os.clock()
  if d.phase == 'pull' then
    local all = all_items()
    if not all then probe_fallback() return end
    if inv_index_of(all, d.sname) then d.phase = 'trade' return end
    local bag, idx = find_copy_outside(all, d.sname)
    if not bag then
      -- the slip is in no bag at all: staging will hit the same
      -- wall and stop the chain with its own message, as it did
      -- before the probe existed - the probe just steps aside.
      probe_fallback()
      return
    end
    d.pending = {inv_before = in_bag_count(all, d.sname, 'inventory')}
    local ok = pcall(windower.ffxi.get_item, BAG_ID[bag], idx, 1)
    if not ok then probe_fallback() return end
    d.phase = 'verify'
    d.tries = 0
  elseif d.phase == 'verify' or d.phase == 'verify2' then
    local all = all_items()
    if all and in_bag_count(all, d.sname, 'inventory') > d.pending.inv_before then
      d.pending = nil
      d.phase = 'trade'
      return
    end
    d.tries = d.tries + 1
    if d.tries < 4 then return end
    if d.phase == 'verify' and not d.retried then
      -- the v0.8.4 staging pattern: pause ~2s, re-scan, retry the
      -- move once before giving up on the pull.
      d.retried = true
      d.phase = 'retrywait'
      d.wait_until = os.clock() + 2
      return
    end
    probe_fallback()
  elseif d.phase == 'retrywait' then
    if os.clock() < d.wait_until then return end
    local all = all_items()
    if not all then probe_fallback() return end
    if in_bag_count(all, d.sname, 'inventory') > d.pending.inv_before then
      d.pending = nil
      d.phase = 'trade'
      return
    end
    local bag, idx = find_copy_outside(all, d.sname)
    if not bag then probe_fallback() return end
    d.pending = {inv_before = in_bag_count(all, d.sname, 'inventory')}
    local ok = pcall(windower.ffxi.get_item, BAG_ID[bag], idx, 1)
    if not ok then probe_fallback() return end
    d.phase = 'verify2'
    d.tries = 0
  elseif d.phase == 'trade' then
    local all = all_items()
    if not all then probe_fallback() return end
    local idx = inv_index_of(all, d.sname)
    if not idx then probe_fallback() return end
    local data = {['Target'] = d.mob_id, ['Target Index'] = d.mob_index}
    for i = 1, 9 do data['Item Count ' .. i] = 0 data['Item Index ' .. i] = 0 end
    data['Item Count 1'] = 1
    data['Item Index 1'] = idx
    data['Number of Items'] = 1
    d.packets.inject(d.packets.new('outgoing', 0x036, data))
    d.phase = 'wait_menu'
    d.ticks = 0
  elseif d.phase == 'wait_menu' then
    if d.menu_seen then d.phase = 'finish' return end
    d.ticks = d.ticks + 1
    if d.ticks > 8 then probe_fallback() end
  elseif d.phase == 'finish' then
    send_menu_answer(d, 0, 16384, false)
    d.phase = 'verify_fin'
    d.ticks = 0
  elseif d.phase == 'verify_fin' then
    d.ticks = d.ticks + 1
    local all = all_items()
    if all and inv_index_of(all, d.sname) then
      -- the read stands only if the bitmask was readable; a short
      -- packet leaves stored nil and the kit deposits unfiltered.
      d.outcome = d.stored and 'done' or 'fallback'
      probing = nil
      return
    end
    if d.ticks > 6 then
      chat(string.format('Probe note (Slip %02d): the slip return was not confirmed - check the Moogle menu is closed.', d.slip))
      d.outcome = d.stored and 'done' or 'fallback'
      probing = nil
    end
  end
end

_probe_tick_impl = probe_tick_impl

-- ===== Slip dump (v1.8.2) =====
-- //kk slipdump: read what is actually ON every storage slip
-- you carry and save the list to a file. No export can see
-- inside a slip - the game only shows the contents in the
-- Porter Moogle's menu - so the dump walks the carried slips
-- one at a time exactly like the probe does: pull the slip
-- into Inventory if it sits in another bag, trade it ALONE,
-- read the menu's stored-item bitmask, exit WITHOUT picking
-- anything, then move to the next slip. Strictly read-only:
-- a slip that cannot be read is noted and skipped, never
-- forced. The full list lands in data/<name>_slipdump.txt;
-- chat gets one short line per slip.
local dump_last = 0

local function dump_setup_next(d)
  d.qi = d.qi + 1
  local n = d.queue[d.qi]
  if not n then return false end
  d.slip = n
  d.sname = slip_name(n)
  d.phase = 'pull'
  d.ticks = 0
  d.tries = 0
  d.retried = false
  d.pending = nil
  d.menu = nil
  d.menu_seen = false
  d.menu_clock = 0
  d.contents = nil
  return true
end

local function dump_finish(d)
  local lines = {}
  lines[#lines + 1] = 'KupoKit slip dump - ' .. d.char .. ' - ' .. os.date('%Y-%m-%d %H:%M')
  lines[#lines + 1] = 'What is stored on each slip (read at the Porter Moogle).'
  local total = 0
  for _, r in ipairs(d.results) do
    if r.error then
      lines[#lines + 1] = string.format('Slip %02d: could not read (%s)', r.slip, r.error)
    elseif r.contents and #r.contents > 0 then
      lines[#lines + 1] = string.format('Slip %02d: %d piece(s)', r.slip, #r.contents)
      for _, c in ipairs(r.contents) do
        lines[#lines + 1] = '  ' .. c.name
        total = total + 1
      end
    else
      lines[#lines + 1] = string.format('Slip %02d: (empty)', r.slip)
    end
  end
  lines[#lines + 1] = string.format('Total: %d piece(s) on %d slip(s).', total, #d.results)
  local path = (windower.addon_path or '') .. 'data/' .. d.char .. '_slipdump.txt'
  local f = io.open(path, 'w')
  if not f then
    ensure_data_dir()
    f = io.open(path, 'w')
  end
  if f then
    f:write(table.concat(lines, '\n') .. '\n')
    f:close()
    chat(string.format('Slip dump done: %d slip(s), %d piece(s) - the full list is saved to data/%s_slipdump.txt. Send that file to see inside your slips.', #d.results, total, d.char))
  else
    chat('Slip dump done, but the list could not be saved to ' .. path .. ' - the per-slip counts above are all that was kept.')
  end
  dumping = nil
end

local function dump_record(d, contents, err)
  if err then
    d.results[#d.results + 1] = {slip = d.slip, error = err}
    chat(string.format('Slip %02d: could not read it (%s) - moving on.', d.slip, err))
  elseif contents and #contents > 0 then
    d.results[#d.results + 1] = {slip = d.slip, contents = contents}
    chat(string.format('Slip %02d: %d piece(s).', d.slip, #contents))
  else
    d.results[#d.results + 1] = {slip = d.slip, contents = {}}
    chat(string.format('Slip %02d: empty.', d.slip))
  end
end

local function dump_skip(d, err)
  -- close any session this slip opened, note it unread, and
  -- step to the next slip on the next tick (phase 'next') -
  -- the run only stops early on cancel.
  if d.menu_seen and d.packets then
    pcall(send_menu_answer, d, 0, 16384, false)
  end
  dump_record(d, nil, err)
  d.phase = 'next'
  d.wait_until = os.clock() + 1
end

local function dump_tick_impl()
  if not dumping then return end
  local d = dumping
  if d.cancelled then
    if d.menu_seen and d.packets then pcall(send_menu_answer, d, 0, 16384, false) end
    chat('Slip dump stopped - ' .. #d.results .. ' of ' .. #d.queue .. ' slip(s) were read; no file was saved.')
    dumping = nil
    return
  end
  if d.phase == 'next' then
    if os.clock() < d.wait_until then return end
    if dump_setup_next(d) then return end
    dump_finish(d)
    return
  end
  if os.clock() - dump_last < MOVE_GAP then return end
  dump_last = os.clock()
  if d.phase == 'pull' then
    local all = all_items()
    if not all then dump_skip(d, 'your bags could not be read') return end
    if inv_index_of(all, d.sname) then d.phase = 'trade' return end
    local bag, idx = find_copy_outside(all, d.sname)
    if not bag then dump_skip(d, 'the slip is in no bag') return end
    d.pending = {inv_before = in_bag_count(all, d.sname, 'inventory')}
    local ok = pcall(windower.ffxi.get_item, BAG_ID[bag], idx, 1)
    if not ok then dump_skip(d, 'the slip would not come to Inventory') return end
    d.phase = 'verify'
    d.tries = 0
  elseif d.phase == 'verify' or d.phase == 'verify2' then
    local all = all_items()
    if all and d.pending and in_bag_count(all, d.sname, 'inventory') > d.pending.inv_before then
      d.pending = nil
      d.phase = 'trade'
      return
    end
    d.tries = d.tries + 1
    if d.tries < 4 then return end
    if d.phase == 'verify' and not d.retried then
      -- the probe/staging pattern: pause ~2s, re-scan, retry once.
      d.retried = true
      d.phase = 'retrywait'
      d.wait_until = os.clock() + 2
      return
    end
    dump_skip(d, 'the slip would not come to Inventory')
  elseif d.phase == 'retrywait' then
    if os.clock() < d.wait_until then return end
    local all = all_items()
    if not all then dump_skip(d, 'your bags could not be read') return end
    if d.pending and in_bag_count(all, d.sname, 'inventory') > d.pending.inv_before then
      d.pending = nil
      d.phase = 'trade'
      return
    end
    local bag, idx = find_copy_outside(all, d.sname)
    if not bag then dump_skip(d, 'the slip is in no bag') return end
    d.pending = {inv_before = in_bag_count(all, d.sname, 'inventory')}
    local ok = pcall(windower.ffxi.get_item, BAG_ID[bag], idx, 1)
    if not ok then dump_skip(d, 'the slip would not come to Inventory') return end
    d.phase = 'verify2'
    d.tries = 0
  elseif d.phase == 'trade' then
    local all = all_items()
    if not all then dump_skip(d, 'your bags could not be read') return end
    local idx = inv_index_of(all, d.sname)
    if not idx then dump_skip(d, 'the slip is in no bag') return end
    local data = {['Target'] = d.mob_id, ['Target Index'] = d.mob_index}
    for i = 1, 9 do data['Item Count ' .. i] = 0 data['Item Index ' .. i] = 0 end
    data['Item Count 1'] = 1
    data['Item Index 1'] = idx
    data['Number of Items'] = 1
    d.packets.inject(d.packets.new('outgoing', 0x036, data))
    d.phase = 'wait_menu'
    d.ticks = 0
  elseif d.phase == 'wait_menu' then
    if d.menu_seen then d.phase = 'finish' return end
    d.ticks = d.ticks + 1
    if d.ticks > 8 then dump_skip(d, 'the Moogle menu never answered') end
  elseif d.phase == 'finish' then
    send_menu_answer(d, 0, 16384, false)
    d.phase = 'verify_fin'
    d.ticks = 0
  elseif d.phase == 'verify_fin' then
    d.ticks = d.ticks + 1
    local all = all_items()
    if all and inv_index_of(all, d.sname) then
      -- the read stands only if the bitmask was readable; a
      -- short packet leaves contents nil and the slip is
      -- honestly reported as unread.
      if d.contents then dump_record(d, d.contents)
      else dump_record(d, nil, 'the contents could not be read from the menu') end
      d.phase = 'next'
      d.wait_until = os.clock() + 1
      return
    end
    if d.ticks > 6 then
      chat(string.format('Slip dump note (Slip %02d): the slip return was not confirmed - check the Moogle menu is closed.', d.slip))
      if d.contents then dump_record(d, d.contents)
      else dump_record(d, nil, 'the contents could not be read from the menu') end
      d.phase = 'next'
      d.wait_until = os.clock() + 1
    end
  end
end

_dump_tick_impl = dump_tick_impl

cmd_slipdump = function()
  if dumping then chat('A slip dump is already running - //kk stop halts it.') return end
  if chain or staging or depositing or retrieving or probing or pulling or tucking or jobchanging then
    chat('Another run is in progress - wait for it to finish, then //kk slipdump.')
    return
  end
  local ok_pk, packets = pcall(require, 'packets')
  if not ok_pk or not packets then
    chat('Slip dump unavailable: the packets library could not be loaded.')
    return
  end
  local mob = find_moogle()
  if not mob or not mob.id then
    chat('No Porter Moogle nearby (a Pilgrim Moogle works too) - stand next to one and try again.')
    return
  end
  if moogle_too_far(mob) then
    chat('The Porter Moogle is too far away - stand right next to it first.')
    return
  end
  local found = scan()
  if not found then chat('Could not read your bags - slip dump not started.') return end
  local queue = {}
  for n = 1, 33 do
    if found[slip_name(n)] then queue[#queue + 1] = n end
  end
  if #queue == 0 then
    chat('No storage slips in any bag - nothing to dump.')
    return
  end
  local char = 'character'
  if windower.ffxi and windower.ffxi.get_player then
    local okp, p = pcall(windower.ffxi.get_player)
    if okp and p and p.name then char = p.name end
  end
  dumping = {queue = queue, qi = 0, results = {}, char = char,
    packets = packets, mob_id = mob.id, mob_index = mob.index,
    phase = 'next', wait_until = 0, cancelled = false,
    slip = nil, sname = nil, ticks = 0, tries = 0, retried = false,
    pending = nil, menu = nil, menu_seen = false, menu_clock = 0,
    contents = nil}
  dump_last = 0
  chat(string.format('Slip dump: reading %d slip(s) at the Porter Moogle - hands off the Moogle until it finishes. Nothing will be taken off any slip.', #queue))
end


-- ===== Slip buy (v1.9.0) =====
-- //kk buy [NN]: buy missing storage slips at the Porter
-- Moogle, hands-free. The pick encoding was cracked from
-- Alex's live captures (2026-11-20, Mhaura, menu 336):
-- slips 01/05/09 bought by hand answered Option Index
-- 1 / 65 / 129, and the older slip-19 point (289) fits the
-- same line - Option Index = (slip - 1) * 16 + 1, a pure
-- function of the slip number, not of what you own. One
-- conversation per slip: poke the Moogle (0x01A, the
-- JobChange pattern), claim the menu, send the ONE pick
-- answer, then verify by bag scan - the server closes the
-- event itself when the sale lands (Alex's captures show
-- no exit answer after a hand buy). A slip that does not
-- arrive stops the run with the menu closed behind it
-- (most likely gil - 1,000 per slip - or Inventory space).
-- All state and helpers live in the BUY table: the main
-- chunk is at Lua's 200-local limit.
BUY.setup_next = function(d)
  d.qi = d.qi + 1
  local n = d.queue[d.qi]
  if not n then return false end
  d.slip = n
  d.sname = slip_name(n)
  d.phase = 'poke'
  d.ticks = 0
  d.menu = nil
  d.menu_seen = false
  d.menu_clock = 0
  return true
end

BUY.finish = function(d)
  local parts = {}
  for _, n in ipairs(d.bought) do parts[#parts + 1] = string.format('%02d', n) end
  chat(string.format('Buy done: %d slip(s) bought (%s) for %d gil.', #d.bought, table.concat(parts, ' '), #d.bought * 1000))
  BUY.state = nil
end

BUY.fail = function(d, why)
  if d.menu_seen and d.packets then
    pcall(send_menu_answer, d, 0, 16384, false)
  end
  chat(string.format('Buy STOPPED at Slip %02d - %s. %d slip(s) were bought before it.', d.slip, why, #d.bought))
  BUY.state = nil
end

BUY.tick = function()
  local d = BUY.state
  if not d then return end
  if d.cancelled then
    if d.menu_seen and d.packets then pcall(send_menu_answer, d, 0, 16384, false) end
    chat('Buy stopped - ' .. #d.bought .. ' slip(s) were bought.')
    BUY.state = nil
    return
  end
  if d.phase == 'next' then
    if os.clock() < d.wait_until then return end
    if BUY.setup_next(d) then return end
    BUY.finish(d)
    return
  end
  if os.clock() - (BUY.last or 0) < MOVE_GAP then return end
  BUY.last = os.clock()
  if d.phase == 'poke' then
    d.packets.inject(d.packets.new('outgoing', 0x01A,
      {['Target'] = d.mob_id, ['Target Index'] = d.mob_index, ['Category'] = 0}))
    d.phase = 'wait_menu'
    d.ticks = 0
  elseif d.phase == 'wait_menu' then
    if d.menu_seen then d.phase = 'answer' return end
    d.ticks = d.ticks + 1
    if d.ticks > 8 then BUY.fail(d, 'the Moogle menu never answered') end
  elseif d.phase == 'answer' then
    send_menu_answer(d, (d.slip - 1) * 16 + 1, 0, false)
    d.phase = 'verify'
    d.ticks = 0
  elseif d.phase == 'verify' then
    d.ticks = d.ticks + 1
    local all = all_items()
    if all and inv_index_of(all, d.sname) then
      d.bought[#d.bought + 1] = d.slip
      chat(string.format('Bought Slip %02d (1,000 gil).', d.slip))
      d.phase = 'next'
      d.wait_until = os.clock() + 2
      return
    end
    if d.ticks > 10 then
      BUY.fail(d, 'the slip did not arrive - check your gil (1,000 per slip) and Inventory space, and that the Moogle menu is closed')
    end
  end
end

BUY.cmd = function(arg)
  if BUY.state then chat('A buy run is already going - //kk stop halts it.') return end
  if chain or staging or depositing or retrieving or probing or pulling or tucking or jobchanging or dumping then
    chat('Another run is in progress - wait for it to finish, then //kk buy.')
    return
  end
  local ok_pk, packets = pcall(require, 'packets')
  if not ok_pk or not packets then
    chat('Buy unavailable: the packets library could not be loaded.')
    return
  end
  local mob = find_moogle()
  if not mob or not mob.id then
    chat('No Porter Moogle nearby (a Pilgrim Moogle works too) - stand next to one and try again.')
    return
  end
  if moogle_too_far(mob) then
    chat('The Porter Moogle is too far away - stand right next to it first.')
    return
  end
  local found = scan()
  if not found then chat('Could not read your bags - buy not started.') return end
  local queue = {}
  if arg ~= nil and arg ~= '' then
    local n = tonumber(arg)
    if not n or n < 1 or n > 33 or n ~= math.floor(n) then
      chat('Usage: //kk buy [NN] - no number buys every missing slip; a number buys just that slip (01-33).')
      return
    end
    if found[slip_name(n)] then
      chat(string.format('You already carry Slip %02d - nothing to buy.', n))
      return
    end
    queue = {n}
  else
    queue = missing_slips(found)
    if #queue == 0 then
      chat('You already carry every storage slip - nothing to buy.')
      return
    end
  end
  BUY.state = {queue = queue, qi = 0, bought = {}, packets = packets,
    mob_id = mob.id, mob_index = mob.index, phase = 'next',
    wait_until = 0, cancelled = false, slip = nil, sname = nil,
    ticks = 0, menu = nil, menu_seen = false, menu_clock = 0}
  BUY.last = 0
  chat(string.format('Buy: getting %d slip(s) from the Porter Moogle (%d gil total) - hands off the Moogle until it finishes.', #queue, #queue * 1000))
end


-- ===== Makespace (v1.9.1) =====
-- //kk makespace [NN|any]: free Inventory room by moving
-- consumables to the Sack, then the Satchel. A candidate
-- is an Inventory entry that is NOT equipment (its
-- resource entry equips in no slot - the tuck's slot test
-- read backwards), NOT a storage slip, NOT on the
-- never-park list, and either usable (resource type
-- 'Usable') or stackable (stack size over 1): food,
-- medicines, ninja tools, crystals and the like. Gear,
-- slips and ammo (ammo has the ammo slot) are never
-- touched. The goal is room for a run - free slots for
-- every slip a chain must pull in, plus 10 working slots -
-- or NN free slots when a number is given. Moves ride the
-- tuck's verified mechanism; a move that will not land is
-- retried once, then that item is skipped with a note.
BUY.space_dest = function(sp)
  local list = (sp and sp.any) and {'sack', 'satchel', 'case'} or {'sack', 'satchel'}
  for _, bag in ipairs(list) do
    local free = BUY.tuck_bag_free and BUY.tuck_bag_free(bag)
    if free and free > 0 then return bag end
  end
  return nil
end

BUY.is_consumable = function(e)
  if not e or not e.id or e.id == 0 then return false end
  -- is_slip_entry lives in the Tuck section, far BELOW this
  -- one - test the slip inline (id range + name pattern,
  -- the same two tests the tuck's helper makes).
  if e.id >= 29312 and e.id <= 29344 then return false end
  local nm = item_name(e.id)
  if nm and nm:match('^Storage Slip %d%d$') then return false end
  if not nm then return false end
  if deriv and deriv.never and deriv.never[nm] then return false end
  local r = res_items and res_items[e.id]
  if not r then return false end
  -- 1.9.8: the fields as the live game reports them
  -- (see the header): slots absent = equips nowhere =
  -- the pass case; 'Usable' is read from category.
  local slots = r.slots
  if type(slots) == 'number' then
    if slots ~= 0 then return false end
  elseif type(slots) == 'table' then
    for k, val in pairs(slots) do
      if val == true or (type(val) == 'number' and val ~= 0) then return false end
    end
  end
  if r.category == 'Usable' then return true end
  return (r.stack or 1) > 1
end

BUY.space_candidates = function()
  local all = all_items()
  if not all then return nil end
  local out = {}
  local bt = all['inventory']
  if type(bt) == 'table' then
    local idxs = {}
    for idx in pairs(bt) do
      if type(idx) == 'number' then idxs[#idxs + 1] = idx end
    end
    table.sort(idxs)
    for _, idx in ipairs(idxs) do
      local e = bt[idx]
      if type(e) == 'table' and BUY.is_consumable(e) then
        out[#out + 1] = {name = item_name(e.id), idx = idx, count = e.count or 1}
      end
    end
  end
  return out
end

-- 1.9.6 diagnostic: //kk itemtypes - makespace's view of
-- the Inventory, one line per entry, so a 'nothing to
-- move' report can be read off the item data directly.
BUY.itemtypes = function()
  local all = all_items()
  if not all then chat('Could not read your bags.') return end
  local bt = all['inventory']
  chat('Makespace view of your Inventory (type / category / stack / slots -> verdict):')
  local moves = 0
  if type(bt) == 'table' then
    local idxs = {}
    for idx in pairs(bt) do if type(idx) == 'number' then idxs[#idxs + 1] = idx end end
    table.sort(idxs)
    for _, idx in ipairs(idxs) do
      local e = bt[idx]
      if type(e) == 'table' and e.id and e.id ~= 0 then
        local nm = item_name(e.id) or ('#' .. e.id)
        local r = res_items and res_items[e.id]
        local verdict, why
        if BUY.is_consumable(e) then
          verdict = 'MOVES' moves = moves + 1
        else
          verdict = 'skip'
          if e.id >= 29312 and e.id <= 29344 then why = 'storage slip'
          elseif not r then why = 'no resource entry'
          elseif deriv and deriv.never and deriv.never[nm] then why = 'on the never-move list'
          else
            local sl = r.slots
            local equips = false
            if type(sl) == 'number' then equips = sl ~= 0
            elseif type(sl) == 'table' then
              for k, val in pairs(sl) do
                if val == true or (type(val) == 'number' and val ~= 0) then equips = true end
              end
            end
            if equips then why = 'equips in a slot (gear/ammo)'
            else why = 'not a usable item and stack is 1' end
          end
        end
        local sls = '?'
        if r then sls = type(r.slots) == 'table' and 'set' or tostring(r.slots) end
        chat(string.format('  %s - type %s, category %s, stack %s, slots %s -> %s%s', nm,
          r and tostring(r.type) or '?', r and tostring(r.category) or '?',
          r and tostring(r.stack) or '?', sls,
          verdict, why and (' (' .. why .. ')') or ''))
      end
    end
  end
  chat(string.format('Makespace would move %d item(s) right now.', moves))
end

BUY.space_do_move = function(sp, pend)
  -- 1.9.8: pend.count is the whole stack - the count is
  -- an item count, so 1 moved a single item per move.
  if sp.mech == 'api' then
    return pcall(windower.ffxi.move_item, 0, BAG_ID[pend.dest], pend.idx, pend.count or 1)
  end
  local ok, pkt = pcall(sp.packets.new, 'outgoing', 0x029,
    {['Count'] = pend.count or 1, ['Bag'] = 0, ['Target Bag'] = BAG_ID[pend.dest],
     ['Current Index'] = pend.idx, ['Target Index'] = 0x52})
  if not ok or not pkt then return false end
  return pcall(sp.packets.inject, pkt)
end

BUY.space_finish = function(sp)
  local free = inv_free()
  if sp.on_done then
    local cb = sp.on_done
    sp.on_done = nil
    pcall(cb, sp.moved, free)
  end
  if sp.moved > 0 then
    chat(string.format('Makespace done: moved %d item(s) to your %s - Inventory now has %s free slot(s).', sp.moved, sp.any and 'Sack/Satchel/Case' or 'Sack/Satchel', free and tostring(free) or 'an unreadable number of'))
  else
    chat('Makespace done: nothing was moved.')
  end
  if sp.left > 0 then
    chat(string.format('%d consumable(s) would not move and stayed in Inventory (see the notes above).', sp.left))
  end
  if free and not sp.any and free < sp.goal then
    chat(string.format('Still short of the goal (%d free slot(s) wanted) - the rest of your Inventory is gear, slips and things makespace will not move.', sp.goal))
  end
  BUY.space = nil
end

BUY.space_tick = function()
  local sp = BUY.space
  if not sp then return end
  if sp.cancelled then
    chat(string.format('Makespace stopped: %d item(s) moved before the stop.', sp.moved))
    BUY.space = nil
    return
  end
  if os.clock() - (BUY.space_last or 0) < MOVE_GAP then return end
  if sp.phase == 'verify' then
    local pend = sp.pending
    local all = all_items()
    if not all then
      chat('Makespace aborted - could not read your bags.')
      BUY.space_finish(sp)
      return
    end
    if in_bag_count(all, pend.name, 'inventory') < pend.inv_before then
      sp.moved = sp.moved + 1
      sp.pending = nil
      sp.phase = 'move'
      sp.qi = sp.qi + 1
      BUY.space_last = os.clock()
      return
    end
    sp.tries = sp.tries + 1
    if sp.tries < 4 then BUY.space_last = os.clock() return end
    if not pend.retried then
      pend.retried = true
      local idx = inv_index_of(all, pend.name)
      local dest = BUY.space_dest(sp)
      if idx and dest then
        pend.idx = idx
        pend.dest = dest
        pend.inv_before = in_bag_count(all, pend.name, 'inventory')
        BUY.space_do_move(sp, pend)
        sp.tries = 0
        BUY.space_last = os.clock()
        return
      end
    end
    chat('  makespace note: ' .. pend.name .. ' would not move - left in Inventory.')
    sp.left = sp.left + 1
    sp.pending = nil
    sp.phase = 'move'
    sp.qi = sp.qi + 1
    BUY.space_last = os.clock()
    return
  end
  -- phase 'move'
  local free = inv_free()
  if free and free >= sp.goal then BUY.space_finish(sp) return end
  if sp.qi > #sp.queue then BUY.space_finish(sp) return end
  local cand = sp.queue[sp.qi]
  local all = all_items()
  if not all then
    chat('Makespace aborted - could not read your bags.')
    BUY.space_finish(sp)
    return
  end
  local idx = inv_index_of(all, cand.name)
  if not idx then sp.qi = sp.qi + 1 return end
  local dest = BUY.space_dest(sp)
  if not dest then
    if sp.any then chat('Makespace: your Sack, Satchel and Mog Case are all full - nothing more can be moved out.')
    else chat('Makespace: your Sack and Satchel are both full - nothing more can be moved out.') end
    BUY.space_finish(sp)
    return
  end
  sp.pending = {name = cand.name, idx = idx, dest = dest, count = cand.count or 1,
    inv_before = in_bag_count(all, cand.name, 'inventory'), retried = false}
  if not BUY.space_do_move(sp, sp.pending) then sp.tries = 3 else sp.tries = 0 end
  sp.phase = 'verify'
  BUY.space_last = os.clock()
end

BUY.makespace = function(arg, on_done)
  if BUY.space then chat('Makespace is already running - //kk stop halts it.') return 'busy' end
  if BUY.state or chain or staging or depositing or retrieving or probing or pulling or tucking or jobchanging or dumping then
    chat('Another run is in progress - wait for it to finish, then //kk makespace.')
    return 'busy'
  end
  local goal, any = nil, false
  if arg ~= nil and arg ~= '' then
    if tostring(arg):lower() == 'any' then
      any = true
      goal = math.huge
    else
      local n = tonumber(arg)
      if not n or n < 1 or n ~= math.floor(n) then
        chat('Usage: //kk makespace [NN|any] - no number frees room for a run; a number frees until NN Inventory slots are open; any moves every movable consumable out.')
        return
      end
      goal = n
    end
  else
    local found = scan()
    local short, free, need = space_shortfall(found)
    if short == nil then
      chat('Could not read your Inventory space - makespace not started.')
      return 'fail'
    end
    goal = need + 10
  end
  local free0 = inv_free()
  if not free0 then
    chat('Could not read your Inventory space - makespace not started.')
    return 'fail'
  end
  if free0 >= goal then
    chat(string.format('Inventory already has %d free slot(s) - that is room enough (goal %d). Nothing to move.', free0, goal))
    if on_done then pcall(on_done, 0, free0) end
    return 'done'
  end
  local cand = BUY.space_candidates()
  if not cand then chat('Could not read your bags - makespace not started.') return 'fail' end
  if #cand == 0 then
    chat('No consumables in Inventory to move out - food, medicines, tools and other stackable non-gear are what makespace moves. The rest needs moving by hand.')
    return 'none'
  end
  local mech, packets = BUY.tuck_mechanism and BUY.tuck_mechanism() or nil, nil
  if not mech then
    chat('Makespace unavailable: this Windower offers neither windower.ffxi.move_item nor a packets library with the 0x029 move packet defined.')
    return 'fail'
  end
  BUY.space = {queue = cand, qi = 1, moved = 0, left = 0, goal = goal, any = any,
    phase = 'move', pending = nil, tries = 0, cancelled = false,
    mech = mech, packets = packets, on_done = on_done}
  BUY.space_last = 0
  if any then
    chat('Makespace (any): moving every movable consumable out of Inventory to your Sack, Satchel and Mog Case. //kk stop halts it.')
  else
    chat(string.format('Makespace: moving consumables to your Sack/Satchel until %d Inventory slot(s) are free. //kk stop halts it.', goal))
  end
end


-- ===== Active chain (v0.8.0) =====
-- //slip active <JOB|none> runs the whole Active Job model end to end:
-- park everything the job does not use kit by kit (v0.8.7: probe the
-- kit's slip, then stage + deposit per kit), then pull every piece the job uses off its slips (one retrieval
-- per slip), until the bags reach the job's resting state. (v0.8.0/
-- v0.8.4 retrieved first; v0.8.5 parks first - Alex's direction after
-- the SAM retrieval flood starved the deposit phase of Inventory
-- space. chain.got_names below is kept as a guard but is moot in
-- this order: nothing has been retrieved yet when deposits run.)
-- active none only parks. The engines keep their own state machines untouched - the
-- chain just starts the next step when the previous engine reports
-- done through its outcome flag, and any engine stop ends the chain
-- with a summary. Kit candidates are recomputed from live bags
-- whenever a new kit starts, so re-running //slip active after a stop
-- simply continues the work. v0.8.3: within a kit, the chain stages
-- and deposits one trade batch at a time (the kit's remaining list
-- lives on the chain state between batches).
local chain_obs = {}

local function chain_deposit_candidates()
  local found = scan()
  local used_set = {}
  for _, nm in ipairs(LUA_USED_SLIP[chain.job] or {}) do used_set[nm] = true end
  local cand = {}
  for nm in pairs(SLIP_OF) do
    if not used_set[nm] and not NEVER_SET[nm] and not UNSTORABLE_SET[nm] and not chain.got_names[nm] and not chain.skip_names[nm] and found[nm] then
      for _, c in ipairs(found[nm]) do
        if not c.equipped then cand[#cand + 1] = nm break end
      end
    end
  end
  return cand
end

-- The one done-summary, printed from whichever phase runs last
-- (v0.8.6: the tuck phase for every chain). Wording unchanged
-- since v0.8.0.
local function chain_finish()
  chat(string.format('Active chain done (%s): %d slip(s) pulled from (%d piece(s)), %d kit(s) parked (%d piece(s)). Bags are at the %s resting state.', chain.job, chain.ret_slips, chain.pulled, chain.kits, chain.parked, chain.job))
  if #chain.skipped > 0 then
    chat('Skipped - already on their slips (extra copy left in Inventory): ' .. table.concat(chain.skipped, ', '))
  end
  if #chain.unstored > 0 then
    chat('Cannot be stored (the Moogle will not take them) - left in your bags: ' .. table.concat(chain.unstored, ', '))
  end
  chain = nil
end

local function chain_tick()
  if not chain then return end
  -- watch the engines: a finish while the chain waits on that engine
  -- becomes the chain's signal for this step
  local cur = {stage = staging or false, deposit = depositing or false, retrieve = retrieving or false, tuck = tucking or false, probe = probing or false, pull = pulling or false}
  for kind, c in pairs(cur) do
    if chain_obs[kind] and not c then
      if chain.waiting == kind then
        chain.signal = {kind = kind, ok = (chain_obs[kind].outcome == 'done'),
          already_stored = chain_obs[kind].already_stored,
          unstorable = chain_obs[kind].unstorable,
          total_sent = chain_obs[kind].total_sent,
          stored = chain_obs[kind].stored,
          nothing = chain_obs[kind].nothing, slip = chain_obs[kind].slip}
        if kind == 'retrieve' and chain_obs[kind].got then
          chain.pulled = chain.pulled + #chain_obs[kind].got
          for _, nm in ipairs(chain_obs[kind].got) do chain.got_names[nm] = true end
        end
        if kind == 'deposit' and chain_obs[kind].total_sent then
          chain.parked = chain.parked + chain_obs[kind].total_sent
        end
      end
      chain_obs[kind] = nil
    elseif c then
      chain_obs[kind] = c
    end
  end
  if chain.cancelled then
    if not (staging or depositing or retrieving or tucking or probing or pulling) then
      chat(string.format('Active chain stopped (%s): %d piece(s) pulled, %d kit(s) parked so far. Re-run //kk active %s to continue.', chain.job, chain.pulled, chain.kits, chain.job))
      chain = nil
    end
    return
  end
  if staging or depositing or retrieving or tucking or probing or pulling then return end
  if chain.signal then
    local sig = chain.signal
    chain.signal = nil
    chain.waiting = nil
    if sig.kind == 'probe' then
      -- v0.8.7: the probe read the kit slip's real contents before
      -- anything was staged. Pieces already stored are left out of
      -- the kit - named here, and carried in the same skip
      -- accounting the v0.8.2 refusal path uses, so the done
      -- summary's Skipped line covers them and the candidates scan
      -- never re-queues them; a kit emptied by the filter is not a
      -- parked kit, and a kit partly filtered keeps its skip_hit so
      -- it does not count as parked either (the v0.8.2 rule), while
      -- its deposited pieces still count. A probe that could not
      -- read (sig not ok) changes nothing: the kit deposits
      -- unfiltered, exactly as v0.8.6 did.
      if chain.kit then
        chain.kit.probed = true
        if sig.ok and sig.stored then
          local kept, dropped = {}, {}
          for _, nm in ipairs(chain.kit.remaining) do
            if sig.stored[nm] then dropped[#dropped + 1] = nm
            else kept[#kept + 1] = nm end
          end
          if #dropped > 0 then
            chat(string.format('Deposit note (Slip %02d): %s already on the slip - left out of this kit.', chain.kit.slip, table.concat(dropped, ', ')))
            for _, nm in ipairs(dropped) do
              chain.skip_names[nm] = true
              chain.skipped[#chain.skipped + 1] = nm
            end
            chain.kit.skip_hit = true
            chain.kit.remaining = kept
            if #kept == 0 then chain.kit = nil end
          end
        end
      end
      return
    end
    if not sig.ok then
      chat(string.format('Active chain STOPPED (%s): the %s step did not finish - see above. Progress: %d piece(s) pulled, %d kit(s) parked. Re-run //kk active %s to continue from here.', chain.job, sig.kind, chain.pulled, chain.kits, chain.job))
      chain = nil
      return
    end
    if sig.kind == 'tuck' then
      -- v0.8.6: the tuck is the chain's last phase - its finish
      -- (however much it moved) is the chain's finish.
      chain_finish()
      return
    end
    if sig.kind == 'retrieve' then
      -- v0.8.5: a nothing run (bitmask showed none of the wanted
      -- pieces on that slip) is handled, not a slip pulled from -
      -- and the slip joins ret_tried so the retrieve loop moves on
      -- instead of re-trading it forever.
      if sig.nothing then
        if sig.slip then chain.ret_tried[sig.slip] = true end
      else
        chain.ret_slips = chain.ret_slips + 1
      end
    elseif sig.kind == 'stage' then chain.sub = 'deposit'
    elseif sig.kind == 'deposit' then
      if sig.already_stored then
        -- v0.8.2: the batch's piece was already on its slip - remember
        -- it for the rest of this chain so it is never re-queued.
        for _, nm in ipairs(sig.already_stored) do
          chain.skip_names[nm] = true
          chain.skipped[#chain.skipped + 1] = nm
        end
        if chain.kit then chain.kit.skip_hit = true end
      end
      if sig.unstorable then
        -- v0.9.8: pieces the Moogle will not store (on a trial,
        -- or augmented) - the same skip accounting as the
        -- already-stored path, reported on their own line at
        -- the finish.
        for _, nm in ipairs(sig.unstorable) do
          chain.skip_names[nm] = true
          chain.unstored[#chain.unstored + 1] = nm
        end
        if chain.kit then chain.kit.skip_hit = true end
      end
      -- v0.8.3: the finished deposit covered ONE batch of the current
      -- kit. Retire that batch from the kit's remaining list; the kit
      -- counts as parked only when its last batch finishes, and (the
      -- v0.8.2 rule, kept) a kit touched by an already-stored refusal
      -- does not count as parked even if other batches deposited.
      if chain.kit then
        if sig.total_sent and sig.total_sent > 0 then
          chain.kit.deposited_any = true
        end
        local done = {}
        for _, nm in ipairs(chain.kit.batch or {}) do done[nm] = true end
        local rem = {}
        for _, nm in ipairs(chain.kit.remaining) do
          if not done[nm] then rem[#rem + 1] = nm end
        end
        chain.kit.remaining = rem
        chain.kit.batch = nil
        if #rem == 0 then
          if chain.kit.deposited_any and not chain.kit.skip_hit then
            chain.kits = chain.kits + 1
          end
          chain.kit = nil
        end
      elseif not sig.already_stored then
        chain.kits = chain.kits + 1
      end
      chain.sub = 'stage'
    end
    return
  end
  -- start the next step
  if chain.phase == 'pull' then
    -- v1.7.0: opening phase - every storage slip in the Mog
    -- Case moves into Inventory before anything else runs
    -- (Alex: "the open pulls all slips"). A pull that cannot
    -- start (no slips in the Case, or no move mechanism)
    -- falls through to the deposit phase; kit staging still
    -- fetches any slip left behind, exactly as before.
    if cmd_pullslips then cmd_pullslips(true) end
    if pulling then return end
    chain.phase = 'deposit'
    chain.sub = 'stage'
    return
  end
  if chain.phase == 'retrieve' then
    -- v0.8.5: retrieval runs after the deposit phase, so a 'none'
    -- here - every modeled slip retrieved or bitmask-tried - moves
    -- the chain to its last phase (v0.8.6: the tuck). active none
    -- never reaches this phase.
    if chain.job == 'NONE' then chain.phase = 'tuck' return end
    cmd_retrieve(chain.job, nil, chain.ret_tried)
    if retrieving then
      chain.waiting = 'retrieve'
      -- 1.9.5: register the watcher NOW, not whenever the
      -- tick next sees the engine. A retrieve whose slip is
      -- in no bag aborts on its first tick - and the
      -- retrieve tick runs BEFORE the chain tick in every
      -- prerender pass, so the watcher never saw it alive,
      -- no signal ever fired, and the phase re-started it
      -- forever.
      chain_obs.retrieve = retrieving
      return
    end
    if ret_status == 'none' then chain.phase = 'tuck' return end
    chat('Active chain STOPPED (' .. chain.job .. '): retrieval could not start - see above.')
    chain = nil
    return
  end
  if chain.phase == 'tuck' then
    -- v0.8.6: final phase - tuck whatever the run left in Inventory
    -- into the wardrobes, then the chain is done. A tuck that
    -- cannot start (nothing to move, or no move mechanism on this
    -- Windower) still completes the chain normally.
    if cmd_tuck then cmd_tuck(true) end
    if tucking then chain.waiting = 'tuck' return end
    chain_finish()
    return
  end
  if chain.sub == 'stage' then
    if not chain.kit then
      local cand = chain_deposit_candidates()
      if #cand == 0 then
        -- v0.8.5: deposits are exhausted - a job chain moves on to
        -- the retrieve phase; active none goes straight to the
        -- tuck (v0.8.6), the chain's last phase either way.
        if chain.job ~= 'NONE' then chain.phase = 'retrieve' return end
        chain.phase = 'tuck'
        return
      end
      local first = nil
      for _, nm in ipairs(cand) do
        local s = SLIP_OF[nm]
        if not first or s < first then first = s end
      end
      local kit = {}
      for _, nm in ipairs(cand) do
        if SLIP_OF[nm] == first then kit[#kit + 1] = nm end
      end
      chain.kit = {slip = first, remaining = kit, batch = nil,
        deposited_any = false, skip_hit = false, probed = false}
      chat(string.format('Chain: parking the Slip %02d kit (%d piece(s))...', first, #kit))
    end
    -- v0.8.7: probe the kit's slip before staging any of it - the
    -- probe signal (handled above) filters pieces the slip already
    -- holds out of the kit, so the deposit trades below never carry
    -- a duplicate for the Moogle to stop at. One exception: when
    -- the first batch cannot fit in Inventory, staging is about to
    -- refuse and stop the chain exactly as it did before the probe
    -- existed - probing first would only add a trade the run never
    -- uses, so the probe is skipped and the refusal happens as-is.
    if not chain.kit.probed then
      local peek = {}
      for i = 1, math.min(7, #chain.kit.remaining) do peek[i] = chain.kit.remaining[i] end
      peek[#peek + 1] = slip_name(chain.kit.slip)
      local allp = all_items()
      local outsidep = 0
      if allp then
        for _, nm in ipairs(peek) do
          for _, bag in ipairs(BAGS) do
            if bag ~= 'inventory' then outsidep = outsidep + in_bag_count(allp, nm, bag, true) end
          end
        end
      end
      local freep = inv_free()
      if freep ~= nil and freep < outsidep then
        chain.kit.probed = true
      elseif start_probe(chain.kit.slip) then
        chain.waiting = 'probe'
        return
      else
        chain.kit.probed = true  -- could not start: deposit unfiltered
      end
    end
    -- v0.8.3: work the kit one trade batch at a time - stage only the
    -- next up-to-7 remaining pieces (plus the slip itself), deposit
    -- them, then loop back here for the rest of the kit. A kit of any
    -- size now fits in ~8 free Inventory slots.
    local batch = {}
    for i = 1, math.min(7, #chain.kit.remaining) do batch[i] = chain.kit.remaining[i] end
    chain.kit.batch = batch
    local items = {}
    for _, nm in ipairs(batch) do items[#items + 1] = nm end
    items[#items + 1] = slip_name(chain.kit.slip)
    pending_kit = {slip = chain.kit.slip, items = items}
    -- Count the moves staging this batch would make (copies sitting
    -- outside Inventory), mirroring start_stage's own accounting. If
    -- staging then does not start while moves were needed, it refused
    -- on space - the per-batch guard - and the chain stops here,
    -- before anything was moved.
    local all0 = all_items()
    local outside = 0
    if all0 then
      for _, nm in ipairs(items) do
        for _, bag in ipairs(BAGS) do
          if bag ~= 'inventory' then outside = outside + in_bag_count(all0, nm, bag, true) end
        end
      end
    end
    start_stage(string.format('active %s - Slip %02d kit', chain.job, chain.kit.slip), items)
    if staging then chain.waiting = 'stage' return end
    if outside == 0 then
      -- nothing to move: if the batch is already in hand (slip + at
      -- least one piece in Inventory), go straight to the deposit
      local all = all_items()
      local inhand = 0
      if all then
        for _, nm in ipairs(items) do
          if inv_index_of(all, nm) then inhand = inhand + 1 end
        end
      end
      if inhand >= 2 then chain.sub = 'deposit' return end
    end
    chat('Active chain STOPPED (' .. chain.job .. '): the Slip ' .. string.format('%02d', chain.kit.slip) .. ' kit could not be staged - see above.')
    chain = nil
    return
  end
  -- sub == 'deposit'
  cmd_deposit()
  if depositing then chain.waiting = 'deposit' return end
  chat('Active chain STOPPED (' .. chain.job .. '): a deposit could not start - see above.')
  chain = nil
end

cmd_chain_start = function(job)
  chain_obs = {}
  chain = {job = job, phase = 'pull', sub = 'stage', waiting = nil, signal = nil,
    cancelled = false, got_names = {}, skip_names = {}, skipped = {}, unstored = {}, kit = nil,
    ret_tried = {}, pulled = 0, ret_slips = 0, kits = 0, parked = 0}
  if job == 'NONE' then
    chat('Active chain started (none): parking every mapped piece in your bags, one kit at a time. //kk stop halts it.')
  else
    chat(string.format('Active chain started (%s): parking everything else first, then pulling %s gear off its slips. //kk stop halts it.', job, job))
  end
end

_chain_tick_impl = chain_tick

-- ===== Wardrobe tuck (v0.8.6) =====
-- //slip tuck, and the Active chain's final phase: equipment that a
-- run (or the player) left sitting in Inventory is tucked into the
-- wardrobes - Wardrobe 1 (bag 8) through Wardrobe 8 (bag 16), first
-- with free space - one move at a time, each verified by re-scan.
-- v2.0.2 adds a third pass at the END of the queue: supply
-- items found in the wardrobes, Sack, Satchel or Case move
-- INTO Inventory, whole stacks. They ride last so the gear
-- pass has already freed the room they need.
-- v2.0.3: the pass carries Trump Cards and Trump Card
-- Cases - Quick Draw spends cards from Inventory only.
-- v2.0.4: pouches and quivers no longer ride it (Alex) -
-- the bullet pouches are belts that pour worn straight
-- from a wardrobe; pulling them in was pointless.
-- v2.0.6: ninja supplies ride it too, gated on the subjob
-- (Alex): on /NIN, Shihei and Toolbag (Shihe) stacks are
-- gathered into Inventory with the cards; on any other
-- sub, whatever Shihei/toolbags sit in Inventory are
-- stored back into the Mog Sack.
-- Candidate rule (conservative - when in doubt, do not move): an
-- Inventory entry with count 1, not equipped (status 5), whose
-- resource entry is equippable in at least one slot OTHER than the
-- ammo slot (res.items slots bitmask: 0 main, 1 sub, 2 range,
-- 3 ammo, 4 head, 5 body, 6 hands, 7 legs, 8 feet, 9 neck,
-- 10 waist, 11/12 ears, 13/14 rings, 15 back; a slots table in
-- array or set form is read the same way). Storage slips never
-- move (the name pattern and the item-id range 29312..29344 are
-- both excluded), ammo-only pieces stay put, and anything without
-- slot data stays put. Move mechanism, feature-detected once per
-- run: windower.ffxi.move_item where the client offers it, else an
-- outgoing 0x029 built with the packets library (the move packet
-- Organizer uses; fields per the library's own definitions:
-- Count / Bag / Target Bag / Current Index / Target Index, with
-- 0x52 as the Target Index for a cross-bag move) - verified by
-- building a probe packet to the library's 12-byte layout before
-- anything is injected; if neither exists the tuck says so and
-- the chain completes anyway. A move that fails its verify is
-- retried once, then the piece is left with a note and the tuck
-- moves on - tuck failures never fail the chain.
local TUCK_WARDROBES = {'wardrobe','wardrobe2','wardrobe3','wardrobe4',
  'wardrobe5','wardrobe6','wardrobe7','wardrobe8'}
local tuck_last = 0

local function tuck_bag_free(bag)
  if type(windower.ffxi.get_bag_info) ~= 'function' then return nil end
  local ok, info = pcall(windower.ffxi.get_bag_info, BAG_ID[bag])
  if ok and type(info) == 'table' and info.max and info.count then
    return info.max - info.count
  end
  return nil
end

local function tuck_dest()
  for _, bag in ipairs(TUCK_WARDROBES) do
    local free = tuck_bag_free(bag)
    if free and free > 0 then return bag end
  end
  return nil
end

local function is_slip_entry(e)
  if not e or not e.id or e.id == 0 then return false end
  if e.id >= 29312 and e.id <= 29344 then return true end
  local nm = item_name(e.id)
  return nm ~= nil and nm:match('^Storage Slip %d%d$') ~= nil
end

local function is_tuckable(e)
  if not e or not e.id or e.id == 0 then return false end
  if (e.count or 1) ~= 1 then return false end
  if e.status == 5 then return false end
  if is_slip_entry(e) then return false end  -- storage slips: the slip pass below handles them
  local nm = item_name(e.id)
  if not nm then return false end
  if nm == 'Perfect Lucky Egg' then return true end  -- Alex: the Egg tucks too (ammo-slot gear, not a bullet stack)
  if NEVER_SET[nm] then return false end  -- v2.0.17: the never-park list also blocks the tuck
  local r = res_items and res_items[e.id]
  if not r then return false end
  if r.category == 'Usable' then return false end  -- v2.0.17: usable gear (Warp Ring et al.) stays in Inventory
  local slots = r.slots
  if type(slots) == 'number' then
    local v = slots
    if bit_is_set(v, 3) then v = v - 8 end  -- the ammo slot alone does not count
    return v > 0
  elseif type(slots) == 'table' then
    for k, val in pairs(slots) do
      local s = nil
      if type(val) == 'number' then s = val
      elseif val == true and type(k) == 'number' then s = k end
      if s and s ~= 3 then return true end
    end
  end
  return false
end

local function tuck_candidates()
  local all = all_items()
  if not all then return nil end
  local out = {}
  local bt = all['inventory']
  if type(bt) == 'table' then
    local idxs = {}
    for idx in pairs(bt) do
      if type(idx) == 'number' then idxs[#idxs + 1] = idx end
    end
    table.sort(idxs)
    for _, idx in ipairs(idxs) do
      local e = bt[idx]
      if type(e) == 'table' and is_tuckable(e) then
        out[#out + 1] = {name = item_name(e.id), idx = idx}
      end
    end
    -- v1.7.0: storage slips ride at the END of the queue,
    -- bound for the Mog Case (Alex: "the close stores all
    -- slips") - previously the one thing never tucked.
    for _, idx in ipairs(idxs) do
      local e = bt[idx]
      if type(e) == 'table' and is_slip_entry(e) then
        local nm = item_name(e.id)
        if nm then out[#out + 1] = {name = nm, idx = idx, slip = true} end
      end
    end
  end
  -- v2.0.2: supply items ride at the very END, bound for
  -- Inventory from the wardrobes, Sack, Satchel and Case.
  -- v2.0.4: Trump Cards/cases only. The pouch/quiver pull
  -- is gone (Alex): the bullet pouches are waist belts that
  -- pour WORN, and GearSwap equips them straight from a
  -- wardrobe, so pulling them into Inventory was pointless.
  -- (The old matcher never matched in game anyway - it
  -- wanted the full words 'Bullet Pouch' while the game's
  -- names are abbreviated: 'Chr. Bul. Pouch'.)
  -- v2.0.6: ninja supplies ride this pass, gated on the
  -- subjob (Alex): /NIN gathers Shihei and toolbags into
  -- Inventory with the cards; any other sub sends whatever
  -- is sitting in Inventory back to the Sack (below).
  local sub_nin = false
  if windower.ffxi.get_player then
    local pl = windower.ffxi.get_player()
    if pl and pl.sub_job == 'NIN' then sub_nin = true end
  end
  local pouch_srcs = {'wardrobe','wardrobe2','wardrobe3','wardrobe4',
    'wardrobe5','wardrobe6','wardrobe7','wardrobe8','sack','satchel','case'}
  for _, bag in ipairs(pouch_srcs) do
    local sbt = all[bag]
    if type(sbt) == 'table' then
      local sidxs = {}
      for idx in pairs(sbt) do
        if type(idx) == 'number' then sidxs[#sidxs + 1] = idx end
      end
      table.sort(sidxs)
      for _, idx in ipairs(sidxs) do
        local e = sbt[idx]
        if type(e) == 'table' and e.id and e.id ~= 0 and e.status ~= 5 then
          local nm = item_name(e.id)
          if nm and (nm == 'Trump Card' or nm == 'Trump Card Case') then
            out[#out + 1] = {name = nm, idx = idx, pouch = true, src = bag, count = e.count or 1}
          elseif sub_nin and nm and (nm == 'Shihei' or nm == 'Toolbag (Shihe)' or nm == 'Toolbag (Shihei)') then
            out[#out + 1] = {name = nm, idx = idx, pouch = true, nin = true, src = bag, count = e.count or 1}
          end
        end
      end
    end
  end
  if not sub_nin then
    local ibt = all['inventory']
    if type(ibt) == 'table' then
      local iidxs = {}
      for idx in pairs(ibt) do
        if type(idx) == 'number' then iidxs[#iidxs + 1] = idx end
      end
      table.sort(iidxs)
      for _, idx in ipairs(iidxs) do
        local e = ibt[idx]
        if type(e) == 'table' and e.id and e.id ~= 0 and e.status ~= 5 then
          local nm = item_name(e.id)
          if nm and (nm == 'Shihei' or nm == 'Toolbag (Shihe)' or nm == 'Toolbag (Shihei)') then
            out[#out + 1] = {name = nm, idx = idx, pouch = true, nin = true, stash = true, src = 'inventory', count = e.count or 1}
          end
        end
      end
    end
  end
  return out
end

-- Where one queued item goes: gear to the first wardrobe
-- with space (tuck_dest), a storage slip to the Mog Case.
local function dest_for(item)
  if item and item.stash then
    local free = tuck_bag_free('sack')
    if free and free > 0 then return 'sack' end
    return nil
  end
  if item and item.pouch then
    local free = tuck_bag_free('inventory')
    if free and free > 0 then return 'inventory' end
    return nil
  end
  if item and item.slip then
    local free = tuck_bag_free('case')
    if free and free > 0 then return 'case' end
    return nil
  end
  return tuck_dest()
end

local function tuck_mechanism_impl()
  if type(windower.ffxi.move_item) == 'function' then
    return 'api', nil
  end
  local ok_pk, packets = pcall(require, 'packets')
  if ok_pk and type(packets) == 'table' and type(packets.new) == 'function'
    and type(packets.build) == 'function' and type(packets.inject) == 'function' then
    -- built the same way the deposit/retrieval engines build
    -- 0x036/0x05B: the library only constructs a packet whose
    -- fields it actually defines, and 0x029's defined layout
    -- (Count/Bag/Target Bag/Current Index/Target Index) is 12
    -- bytes - a probe build proves the fields exist on this
    -- Windower before any real move is injected.
    local ok, pkt = pcall(packets.new, 'outgoing', 0x029,
      {['Count'] = 0, ['Bag'] = 0, ['Target Bag'] = 0, ['Current Index'] = 0, ['Target Index'] = 0x52})
    if ok and pkt then
      local okb, raw = pcall(packets.build, pkt)
      if okb and type(raw) == 'string' and #raw == 12 then
        return 'packet', packets
      end
    end
  end
  return nil, nil
end

BUY.tuck_bag_free = tuck_bag_free
BUY.tuck_mechanism = tuck_mechanism_impl
local function tuck_do_move(t, p)
  if t.mech == 'api' then
    return pcall(windower.ffxi.move_item, p.src_id or 0, BAG_ID[p.dest], p.idx, p.count or 1)
  end
  local ok, pkt = pcall(t.packets.new, 'outgoing', 0x029,
    {['Count'] = p.count or 1, ['Bag'] = p.src_id or 0, ['Target Bag'] = BAG_ID[p.dest],
     ['Current Index'] = p.idx, ['Target Index'] = 0x52})
  if not ok or not pkt then return false end
  return pcall(t.packets.inject, pkt)
end

local function tuck_finish(t)
  -- the outcome is always 'done': a tuck that moved little or
  -- nothing still completes (a chain treats it as its finish
  -- either way - tuck failures never fail the chain)
  if t.moved > 0 then
    chat(string.format('Tucked %d piece(s) into your wardrobes.', t.moved))
  end
  if (t.slips_moved or 0) > 0 then
    chat(string.format('Stored %d storage slip(s) back into your Case.', t.slips_moved))
  end
  if (t.slips_left or 0) > 0 then
    chat(string.format('%d storage slip(s) remain in Inventory - the Case is full or they would not move.', t.slips_left))
  end
  if (t.pouches_moved or 0) > 0 then
    chat(string.format('Gathered %d supply item(s) into Inventory (Trump Cards/cases).', t.pouches_moved))
  end
  if (t.pouches_left or 0) > 0 then
    chat(string.format('%d supply item(s) could not be gathered into Inventory - it is full, or they would not move.', t.pouches_left))
  end
  if (t.nin_moved or 0) > 0 then
    chat(string.format('Gathered %d ninja supply item(s) into Inventory (Shihei/toolbags).', t.nin_moved))
  end
  if (t.nin_stored or 0) > 0 then
    chat(string.format('Stored %d ninja supply item(s) back into your Sack (Shihei/toolbags).', t.nin_stored))
  end
  if (t.nin_left or 0) > 0 then
    chat(string.format('%d ninja supply item(s) could not be moved - the destination bag is full, or they would not move.', t.nin_left))
  end
  if t.left > 0 then
    if t.full_stop then
      chat(string.format('%d piece(s) remain in Inventory - every wardrobe is full.', t.left))
    else
      chat(string.format('%d piece(s) could not be tucked and remain in Inventory (see the notes above).', t.left))
    end
  end
  t.outcome = 'done'
  tucking = nil
end

local function tuck_tick()
  if not tucking then return end
  local t = tucking
  if t.cancelled then
    chat(string.format('Tuck stopped: %d piece(s) tucked before the stop.', t.moved))
    t.outcome = 'done'
    tucking = nil
    return
  end
  if os.clock() - tuck_last < MOVE_GAP then return end
  if t.phase == 'verify' then
    local p = t.pending
    local all = all_items()
    if not all then
      chat('Tuck aborted - could not read your bags; the rest stays in Inventory.')
      t.left = t.left + (#t.queue - t.qi + 1)
      tuck_finish(t)
      return
    end
    if p.pouch then
      if in_bag_count(all, p.name, p.src) < p.src_before
        and in_bag_count(all, p.name, p.dest) > p.dst_before then
        if p.nin then
          if p.stash then t.nin_stored = (t.nin_stored or 0) + 1
          else t.nin_moved = (t.nin_moved or 0) + 1 end
        else t.pouches_moved = (t.pouches_moved or 0) + 1 end
        chat(string.format('  tucked: %s -> %s', p.name, BAG_LABEL[p.dest] or p.dest))
        t.pending = nil
        t.phase = 'move'
        t.qi = t.qi + 1
        tuck_last = os.clock()
        return
      end
      t.tries = t.tries + 1
      if t.tries < 4 then tuck_last = os.clock() return end
      if not p.retried then
        p.retried = true
        local sbt = all[p.src]
        local sidx = nil
        if type(sbt) == 'table' then
          for i2, e2 in pairs(sbt) do
            if type(i2) == 'number' and type(e2) == 'table' and e2.id and e2.id ~= 0
              and item_name(e2.id) == p.name then sidx = i2 break end
          end
        end
        local dest2 = dest_for(p)
        if sidx and dest2 then
          p.idx = sidx
          p.count = sbt[sidx].count or 1
          p.src_before = in_bag_count(all, p.name, p.src)
          p.dst_before = in_bag_count(all, p.name, dest2)
          tuck_do_move(t, p)
          t.tries = 0
          tuck_last = os.clock()
          return
        end
      end
      chat('  tuck note: ' .. p.name .. ' would not move - left in ' .. (BAG_LABEL[p.src] or p.src) .. '.')
      if p.nin then t.nin_left = (t.nin_left or 0) + 1
      else t.pouches_left = (t.pouches_left or 0) + 1 end
      t.pending = nil
      t.phase = 'move'
      t.qi = t.qi + 1
      tuck_last = os.clock()
      return
    end
    if in_bag_count(all, p.name, 'inventory') < p.inv_before
      and in_bag_count(all, p.name, p.dest) > p.dst_before then
      if p.slip then t.slips_moved = t.slips_moved + 1 else t.moved = t.moved + 1 end
      chat(string.format('  tucked: %s -> %s', p.name, BAG_LABEL[p.dest] or p.dest))
      t.pending = nil
      t.phase = 'move'
      t.qi = t.qi + 1
      tuck_last = os.clock()
      return
    end
    t.tries = t.tries + 1
    if t.tries < 4 then tuck_last = os.clock() return end
    if not p.retried then
      -- one retry: re-find the piece (its Inventory index may have
      -- shifted) and a destination with space, then move again
      p.retried = true
      local idx = inv_index_of(all, p.name)
      local dest = dest_for(p)
      if idx and dest then
        p.idx = idx
        p.dest = dest
        p.inv_before = in_bag_count(all, p.name, 'inventory')
        p.dst_before = in_bag_count(all, p.name, dest)
        tuck_do_move(t, p)
        t.tries = 0
        tuck_last = os.clock()
        return
      end
    end
    chat('  tuck note: ' .. p.name .. ' would not move - left in Inventory.')
    if p.slip then t.slips_left = t.slips_left + 1 else t.left = t.left + 1 end
    t.pending = nil
    t.phase = 'move'
    t.qi = t.qi + 1
    tuck_last = os.clock()
    return
  end
  -- phase 'move': work the queue in order
  if t.qi > #t.queue then tuck_finish(t) return end
  local cand = t.queue[t.qi]
  local all = all_items()
  if not all then
    chat('Tuck aborted - could not read your bags; the rest stays in Inventory.')
    t.left = t.left + (#t.queue - t.qi + 1)
    tuck_finish(t)
    return
  end
  if cand.pouch then
    -- re-validate against the live source bag, then move the
    -- whole stack into Inventory
    local sbt = all[cand.src]
    local sidx = nil
    if type(sbt) == 'table' then
      for i2, e2 in pairs(sbt) do
        if type(i2) == 'number' and type(e2) == 'table' and e2.id and e2.id ~= 0
          and item_name(e2.id) == cand.name then sidx = i2 break end
      end
    end
    if not sidx then
      t.qi = t.qi + 1
      return
    end
    local dest = dest_for(cand)
    if not dest then
      local left, nleft = 0, 0
      for j = t.qi, #t.queue do
        if t.queue[j].pouch then
          if t.queue[j].nin then nleft = nleft + 1 else left = left + 1 end
        end
      end
      t.pouches_left = (t.pouches_left or 0) + left
      t.nin_left = (t.nin_left or 0) + nleft
      tuck_finish(t)
      return
    end
    t.pending = {name = cand.name, idx = sidx, dest = dest, pouch = true, src = cand.src,
      src_id = BAG_ID[cand.src], count = sbt[sidx].count or 1, nin = cand.nin, stash = cand.stash,
      src_before = in_bag_count(all, cand.name, cand.src),
      dst_before = in_bag_count(all, cand.name, dest), retried = false}
    if not tuck_do_move(t, t.pending) then
      t.tries = 3
    else
      t.tries = 0
    end
    t.phase = 'verify'
    tuck_last = os.clock()
    return
  end
  -- re-validate against live bags: the piece may have been moved
  -- or equipped by hand since the queue was built
  local idx = inv_index_of(all, cand.name)
  if not idx then
    t.qi = t.qi + 1
    return
  end
  local e = all['inventory'][idx]
  if cand.slip then
    if not is_slip_entry(e) then t.qi = t.qi + 1 return end
  elseif not is_tuckable(e) then
    t.qi = t.qi + 1
    return
  end
  local dest = dest_for(cand)
  if not dest then
    if cand.slip then
      t.slips_left = t.slips_left + (#t.queue - t.qi + 1)
    else
      t.left = t.left + (#t.queue - t.qi + 1)
      t.full_stop = true
    end
    tuck_finish(t)
    return
  end
  t.pending = {name = cand.name, idx = idx, dest = dest, slip = cand.slip,
    inv_before = in_bag_count(all, cand.name, 'inventory'),
    dst_before = in_bag_count(all, cand.name, dest), retried = false}
  if not tuck_do_move(t, t.pending) then
    -- the move call itself failed: enter verify with the try count
    -- nearly spent, so the retry decision comes quickly
    t.tries = 3
  else
    t.tries = 0
  end
  t.phase = 'verify'
  tuck_last = os.clock()
end

cmd_tuck = function(in_chain)
  if tucking then chat('A tuck is already running - //kk stop halts it.') return end
  if staging then chat('Staging is running - wait for it to finish first.') return end
  if depositing then chat('A deposit is running - wait for it to finish first.') return end
  if retrieving then chat('A retrieval is running - wait for it to finish first.') return end
  local cand = tuck_candidates()
  if not cand then chat('Could not read your bags - tuck not started.') return end
  if #cand == 0 then
    if not in_chain then chat('Nothing to tuck - no equipment is sitting in Inventory.') end
    return
  end
  local mech, packets = tuck_mechanism_impl()
  if not mech then
    chat('Tuck unavailable: this Windower offers neither windower.ffxi.move_item nor a packets library with the 0x029 move packet defined - the gear stays in Inventory.')
    return
  end
  tucking = {queue = cand, qi = 1, moved = 0, left = 0, slips_moved = 0, slips_left = 0,
    pouches_moved = 0, pouches_left = 0, phase = 'move',
    pending = nil, tries = 0, cancelled = false, outcome = nil,
    full_stop = false, mech = mech, packets = packets}
  tuck_last = 0
  if not in_chain then
    chat(string.format('Tucking %d item(s) (gear to wardrobes, slips to your Case, supplies into Inventory or back to your Sack), one at a time. //kk stop halts it.', #cand))
  end
end

_tuck_tick_impl = tuck_tick

-- ===== Slip pull (v1.7.0) =====
-- The chain's opening phase, and //kk pullslips: every
-- storage slip sitting in the Mog Case moves into
-- Inventory, one at a time, each verified by re-scan -
-- the mirror of the tuck's closing slip pass, on the same
-- move mechanism (move_item where offered, else the 0x029
-- packet, Bag = Case / Target Bag = Inventory). A full
-- Inventory stops the pull with the rest left in the Case;
-- kit staging still fetches those on demand, as before.
-- A pull failure never fails the chain.
local pull_last = 0

local function pull_candidates()
  local all = all_items()
  if not all then return nil end
  local out = {}
  local bt = all['case']
  if type(bt) == 'table' then
    local idxs = {}
    for idx in pairs(bt) do
      if type(idx) == 'number' then idxs[#idxs + 1] = idx end
    end
    table.sort(idxs)
    for _, idx in ipairs(idxs) do
      local e = bt[idx]
      if type(e) == 'table' and is_slip_entry(e) then
        local nm = item_name(e.id)
        if nm then out[#out + 1] = {name = nm, idx = idx} end
      end
    end
  end
  return out
end

local function pull_do_move(p, pend)
  if p.mech == 'api' then
    return pcall(windower.ffxi.move_item, BAG_ID['case'], 0, pend.idx, 1)
  end
  local ok, pkt = pcall(p.packets.new, 'outgoing', 0x029,
    {['Count'] = 1, ['Bag'] = BAG_ID['case'], ['Target Bag'] = 0,
     ['Current Index'] = pend.idx, ['Target Index'] = 0x52})
  if not ok or not pkt then return false end
  return pcall(p.packets.inject, pkt)
end

local function pull_finish(p)
  if p.moved > 0 then
    chat(string.format('Pulled %d storage slip(s) from your Case into Inventory.', p.moved))
  end
  if p.left > 0 then
    if p.full_stop then
      chat(string.format('%d storage slip(s) stayed in your Case - Inventory is full.', p.left))
    else
      chat(string.format('%d storage slip(s) could not be pulled and stayed in your Case.', p.left))
    end
  end
  p.outcome = 'done'
  pulling = nil
end

local function case_index_of(all, name)
  local bt = all['case']
  if type(bt) ~= 'table' then return nil end
  for i, e in pairs(bt) do
    if type(i) == 'number' and type(e) == 'table' and is_slip_entry(e) and item_name(e.id) == name then
      return i
    end
  end
  return nil
end

local function pull_tick()
  if not pulling then return end
  local p = pulling
  if p.cancelled then
    chat(string.format('Slip pull stopped: %d slip(s) pulled before the stop.', p.moved))
    p.outcome = 'done'
    pulling = nil
    return
  end
  if os.clock() - pull_last < MOVE_GAP then return end
  if p.phase == 'verify' then
    local pend = p.pending
    local all = all_items()
    if not all then
      chat('Slip pull aborted - could not read your bags; the rest stays in your Case.')
      p.left = p.left + (#p.queue - p.qi + 1)
      pull_finish(p)
      return
    end
    if in_bag_count(all, pend.name, 'case') < pend.case_before
      and in_bag_count(all, pend.name, 'inventory') > pend.inv_before then
      p.moved = p.moved + 1
      p.pending = nil
      p.phase = 'move'
      p.qi = p.qi + 1
      pull_last = os.clock()
      return
    end
    p.tries = p.tries + 1
    if p.tries < 4 then pull_last = os.clock() return end
    if not pend.retried then
      pend.retried = true
      local idx = case_index_of(all, pend.name)
      if idx then
        pend.idx = idx
        pend.case_before = in_bag_count(all, pend.name, 'case')
        pend.inv_before = in_bag_count(all, pend.name, 'inventory')
        pull_do_move(p, pend)
        p.tries = 0
        pull_last = os.clock()
        return
      end
    end
    chat('  pull note: ' .. pend.name .. ' would not move - left in your Case.')
    p.left = p.left + 1
    p.pending = nil
    p.phase = 'move'
    p.qi = p.qi + 1
    pull_last = os.clock()
    return
  end
  -- phase 'move'
  if p.qi > #p.queue then pull_finish(p) return end
  local cand = p.queue[p.qi]
  local all = all_items()
  if not all then
    chat('Slip pull aborted - could not read your bags; the rest stays in your Case.')
    p.left = p.left + (#p.queue - p.qi + 1)
    pull_finish(p)
    return
  end
  local free = tuck_bag_free('inventory')
  if free and free <= 0 then
    p.left = p.left + (#p.queue - p.qi + 1)
    p.full_stop = true
    pull_finish(p)
    return
  end
  local idx = case_index_of(all, cand.name)
  if not idx then p.qi = p.qi + 1 return end
  p.pending = {name = cand.name, idx = idx,
    case_before = in_bag_count(all, cand.name, 'case'),
    inv_before = in_bag_count(all, cand.name, 'inventory'), retried = false}
  if not pull_do_move(p, p.pending) then p.tries = 3 else p.tries = 0 end
  p.phase = 'verify'
  pull_last = os.clock()
end

cmd_pullslips = function(in_chain)
  if pulling then
    if not in_chain then chat('A slip pull is already running - //kk stop halts it.') end
    return
  end
  if staging or depositing or retrieving or tucking then
    if not in_chain then chat('Another run is going - wait for it to finish first.') end
    return
  end
  local cand = pull_candidates()
  if not cand then
    if not in_chain then chat('Could not read your bags - slip pull not started.') end
    return
  end
  if #cand == 0 then
    if not in_chain then chat('No storage slips are sitting in your Case.') end
    return
  end
  local mech, packets = tuck_mechanism_impl()
  if not mech then
    chat('Slip pull unavailable: this Windower offers neither windower.ffxi.move_item nor a packets library with the 0x029 move packet defined - the slips stay in your Case.')
    return
  end
  pulling = {queue = cand, qi = 1, moved = 0, left = 0, phase = 'move',
    pending = nil, tries = 0, cancelled = false, outcome = nil,
    full_stop = false, mech = mech, packets = packets}
  pull_last = 0
  if not in_chain then
    chat(string.format('Pulling %d storage slip(s) from your Case into Inventory, one at a time. //kk stop halts it.', #cand))
  end
end

_pull_tick_impl = pull_tick

-- ===== Job change (v1.1.0: native - no JobChange addon) =====
-- //kk MAIN/SUB: the one-stop command. v1.0 delegated the
-- change to the JobChange addon; v1.1 does it inside KupoKit
-- using the packet recipe from the 2026-11-15 dissection of
-- JobChange 1.0.4 (implemented here, not copied): at a Nomad
-- or Pilgrim Moogle, poke it with an outgoing 0x01A and
-- swallow the 0x02E interaction reply so no menu opens (Mog
-- House Moogles need no poke); then send one outgoing 0x100
-- per step of a solved change list, 0.5s apart. The solver
-- sees BOTH target slots at once - the only safe form: it
-- skips slots that already match, and where a target job is
-- sitting in the other slot it first moves that slot to a
-- temp starter job (the first unlocked of NIN, DNC, WAR,
-- MNK, WHM, BLM, RDM, THF that clashes with neither current
-- job), so a full swap never strands a job. After the last
-- packet, poll get_player() until both jobs show the targets
-- (12s without a match = the change was refused) and only
-- then - after a 2s settle for GearSwap's own job-change
-- swaps - start the Active chain for the MAIN job. A refused
-- or timed-out change moves NO gear. Job ids are the game's
-- canonical order (WAR=1 .. RUN=22, the same order the slips
-- library uses).
local JC_JOB_IDS = {WAR = 1, MNK = 2, WHM = 3, BLM = 4, RDM = 5, THF = 6,
  PLD = 7, DRK = 8, BST = 9, BRD = 10, RNG = 11, SAM = 12, NIN = 13,
  DRG = 14, SMN = 15, BLU = 16, COR = 17, PUP = 18, DNC = 19, SCH = 20,
  GEO = 21, RUN = 22}
local JC_ZONES = {['Selbina'] = true, ['Mhaura'] = true,
  ['Tavnazian Safehold'] = true, ['Nashmau'] = true,
  ['Rabao'] = true, ['Kazham'] = true, ['Norg'] = true}
local JC_MOOGLES = {'Moogle', 'Nomad Moogle', 'Green Thumb Moogle', 'Pilgrim Moogle'}
local JC_TEMP_ORDER = {13, 19, 1, 2, 3, 4, 5, 6}  -- NIN DNC WAR MNK WHM BLM RDM THF

local function jc_zone_name()
  local info = windower.ffxi.get_info()
  if not info then return nil, false end
  if info.mog_house then return nil, true end
  local ok, res = pcall(require, 'resources')
  if ok and type(res) == 'table' and res.zones and info.zone and res.zones[info.zone] then
    return res.zones[info.zone].en, false
  end
  return nil, false
end

local function jc_find_moogle()
  -- Scan the whole mob array and take the NEAREST change
  -- Moogle in reach: towns can hold several same-name
  -- Moogles (Rabao has two Nomad Moogles), and a by-name
  -- lookup returns an arbitrary one - in Alex's usual Rabao
  -- spot it returned the far one and v1.1.1 refused a change
  -- that should have run (live, 2026-11-19). Mob distance
  -- is squared; < 36 is the ~6-yalm talk range (1.7.7:
  -- restored from 1.7.4's ~3-yalm tightening).
  local want = {}
  for _, nm in ipairs(JC_MOOGLES) do want[nm] = true end
  local ok, arr = pcall(windower.ffxi.get_mob_array)
  if ok and type(arr) == 'table' then
    local best, best_name, best_d = nil, nil, nil
    for _, m in pairs(arr) do
      if type(m) == 'table' and m.name and want[m.name] and m.id then
        local d = m.distance or 0
        if d < 36 and (not best_d or d < best_d) then
          best, best_name, best_d = m, m.name, d
        end
      end
    end
    if best then return best, best_name end
    return nil, nil
  end
  for _, nm in ipairs(JC_MOOGLES) do
    local ok2, m = pcall(windower.ffxi.get_mob_by_name, nm)
    if ok2 and m and m.id and (not m.distance or m.distance < 36) then return m, nm end
  end
  return nil, nil
end

local JC_JOB_ABBR = {[1] = 'WAR', [2] = 'MNK', [3] = 'WHM', [4] = 'BLM',
  [5] = 'RDM', [6] = 'THF', [7] = 'PLD', [8] = 'DRK', [9] = 'BST', [10] = 'BRD',
  [11] = 'RNG', [12] = 'SAM', [13] = 'NIN', [14] = 'DRG', [15] = 'SMN',
  [16] = 'BLU', [17] = 'COR', [18] = 'PUP', [19] = 'DNC', [20] = 'SCH',
  [21] = 'GEO', [22] = 'RUN'}

-- Windower keys player.jobs by ABBREVIATION (player.jobs.THF
-- is the level) - NOT by numeric id. (v1.1.0 read it by id,
-- got nil for everything, and refused every job as locked;
-- caught on the first live test, 2026-11-19.) Returns the
-- level, or nil when the table has no usable entry - and nil
-- must never be read as 'locked'.
local function jc_job_level(player, abbr, id)
  if type(player.jobs) ~= 'table' then return nil end
  local v = player.jobs[abbr]
  if type(v) ~= 'number' and id then v = player.jobs[id] end
  if type(v) == 'number' then return v end
  return nil
end

local function jc_temp_job(player)
  for _, tid in ipairs(JC_TEMP_ORDER) do
    if tid ~= player.main_job_id and tid ~= player.sub_job_id then
      local lvl = jc_job_level(player, JC_JOB_ABBR[tid], tid)
      -- usable when its level is known-positive, or when the
      -- jobs table says nothing usable about it (unproven is
      -- not locked; the confirm poll judges the result)
      if lvl == nil or lvl > 0 then return tid end
    end
  end
  return nil
end

-- Solve the change into an ordered step list of
-- {slot = 'Main Job'|'Sub Job', id = job id}; nil when a
-- needed temp job is unavailable.
local function jc_solve(player, mid, sid)
  local curM, curS = player.main_job_id, player.sub_job_id
  local wantM = (mid ~= curM) and mid or nil
  local wantS = (sid ~= curS) and sid or nil
  if not wantM and not wantS then return {} end
  local steps = {}
  local function add(slot, id) steps[#steps + 1] = {slot = slot, id = id} end
  if wantM and wantS then
    if wantM == curS then
      local t = jc_temp_job(player)
      if not t then return nil end
      add('Sub Job', t) add('Main Job', wantM) add('Sub Job', wantS)
    elseif wantS == curM then
      add('Main Job', wantM) add('Sub Job', wantS)
    else
      add('Main Job', wantM) add('Sub Job', wantS)
    end
  elseif wantM then
    if wantM == curS then
      local t = jc_temp_job(player)
      if not t then return nil end
      add('Sub Job', t) add('Main Job', wantM)
    else
      add('Main Job', wantM)
    end
  else
    if wantS == curM then
      local t = jc_temp_job(player)
      if not t then return nil end
      add('Main Job', t) add('Sub Job', wantS)
    else
      add('Sub Job', wantS)
    end
  end
  return steps
end

cmd_jobchange = function(main_job, sub_job)
  if jobchanging then chat('A job change is already running - //kk stop halts it.') return end
  if chain or staging or depositing or retrieving or tucking or probing then
    chat('Another KupoKit engine is running - the job change starts once it finishes.')
    return
  end
  -- Approval gate FIRST (same rule as //kk active): never
  -- change the player's job and then refuse the gear chain.
  ensure_derivation()
  if deriv.char and not job_approved(main_job) then
    chat('Report only: ' .. main_job .. ' has no approved list for ' .. deriv.char .. ' yet - //kk review ' .. main_job .. ' then //kk approve ' .. main_job .. '. No job change was sent.')
    return
  end
  local player = windower.ffxi.get_player()
  if not player then chat('Could not read the player - job change not started.') return end
  local mid, sid = JC_JOB_IDS[main_job], JC_JOB_IDS[sub_job]
  if mid and sid and mid == sid then
    chat('Main and sub cannot be the same job - //kk ' .. main_job .. '/<a different sub>. Nothing was sent.') return
  end
  -- Unlocked checks: refuse ONLY on a positively read level
  -- of 0. An absent entry proves nothing (see jc_job_level).
  local mlvl = jc_job_level(player, main_job, mid)
  if mlvl ~= nil and mlvl <= 0 then
    chat(main_job .. ' is not unlocked on this character - job change not sent.') return
  end
  local slvl = jc_job_level(player, sub_job, sid)
  if slvl ~= nil and slvl <= 0 then
    chat(sub_job .. ' is not unlocked on this character - job change not sent.') return
  end
  -- Zone pre-flight: only a POSITIVE failure refuses here;
  -- anything unverifiable falls through to the confirm poll.
  local zname, in_mog = jc_zone_name()
  if not in_mog and zname and not JC_ZONES[zname] and zname:sub(1, 13) ~= 'Walk of Echoes' then
    chat('Job changes are not possible in ' .. zname .. ' - use a Mog House or a town with a Nomad Moogle (Mhaura, Selbina, Nashmau, Rabao, Kazham, Norg, Tavnazian Safehold). Nothing was sent.')
    return
  end
  local mob, mob_name = jc_find_moogle()
  if not mob then
    chat('No Moogle within reach (6 yalms) - stand next to a Moogle or Nomad Moogle. Nothing was sent.')
    return
  end
  if player.main_job_id == mid and player.sub_job_id == sid then
    chat('Already ' .. main_job .. '/' .. sub_job .. ' - going straight to the gear chain.')
    jobchanging = {main = main_job, sub = sub_job, mid = mid, sid = sid,
      phase = 'settle', since = os.clock(), cancelled = false}
    return
  end
  local ok_pk, pk = pcall(require, 'packets')
  if not ok_pk or not pk then
    chat('The job change needs the packets library, which could not be loaded. Nothing was sent.') return
  end
  local steps = jc_solve(player, mid, sid)
  if not steps then
    chat('No temp starter job is available for that swap (all of NIN/DNC/WAR/MNK/WHM/BLM/RDM/THF are locked or in use). Nothing was sent.') return
  end
  if #steps == 0 then
    chat('Already ' .. main_job .. '/' .. sub_job .. ' - going straight to the gear chain.')
    jobchanging = {main = main_job, sub = sub_job, mid = mid, sid = sid,
      phase = 'settle', since = os.clock(), cancelled = false}
    return
  end
  -- Nomad/Pilgrim Moogles get poked so their menu stays shut;
  -- Mog House Moogles need no poke.
  local need_poke = (not in_mog) and (mob_name == 'Nomad Moogle' or mob_name == 'Pilgrim Moogle')
  if need_poke then
    pk.inject(pk.new('outgoing', 0x01A,
      {['Target'] = mob.id, ['Target Index'] = mob.index, ['Category'] = 0}))
  end
  chat('Changing to ' .. main_job .. '/' .. sub_job .. ' - confirming the change lands before any gear moves...')
  jobchanging = {main = main_job, sub = sub_job, mid = mid, sid = sid,
    phase = 'send', steps = steps, idx = 1,
    next_at = os.clock() + (need_poke and 1 or 0),
    block_poke = need_poke or nil, packets = pk, cancelled = false}
end

local jc_last = 0
local function jobchange_tick_impl()
  if not jobchanging then return end
  local j = jobchanging
  if j.cancelled then
    chat('Job change stopped - it moved no gear.')
    jobchanging = nil
    return
  end
  if os.clock() - jc_last < 0.25 then return end
  jc_last = os.clock()
  if j.phase == 'send' then
    if os.clock() >= (j.next_at or 0) then
      local st = j.steps[j.idx]
      if st then
        local data = {}
        data[st.slot] = st.id
        pcall(j.packets.inject, j.packets.new('outgoing', 0x100, data))
        j.idx = j.idx + 1
        j.next_at = os.clock() + 0.5
      end
      if j.idx > #j.steps then
        j.phase = 'confirm'
        j.since = os.clock()
      end
    end
  elseif j.phase == 'confirm' then
    local p = windower.ffxi.get_player()
    if p and p.main_job_id == j.mid and p.sub_job_id == j.sid then
      chat('Now ' .. j.main .. '/' .. j.sub .. ' - letting GearSwap settle, then the gear chain starts.')
      j.phase = 'settle'
      j.since = os.clock()
    elseif os.clock() - j.since > 12 then
      chat('The job change did not land within 12s - NO gear was moved. Were you standing at a Moogle, out of menus and cutscenes? Then try //kk ' .. j.main .. '/' .. j.sub .. ' again.')
      jobchanging = nil
    end
  elseif j.phase == 'settle' then
    if os.clock() - j.since >= 2 then
      local mj = j.main
      jobchanging = nil
      cmd_active(mj, scan())
    end
  end
end
_jobchange_tick_impl = jobchange_tick_impl

-- ============================================================
-- On-screen job picker (v1.2.0, Alex's pick 2026-11-19).
-- //kk panel toggles a clickable grid: click a job for MAIN,
-- click another for SUB, click CHANGE - the same native
-- change + gear chain as //kk MAIN/SUB. GEAR runs the chain
-- for the job you are already on. Built on the texts lib
-- (lazy pcall require, like packets). Hit tests use this
-- section's own layout constants - never the text objects'
-- rendered size - and clicks are claimed by hit test BEFORE
-- the blocked flag is consulted (the JobHUDs mouse lesson:
-- clicks over parts of the screen can arrive blocked).
-- Mouse types (official Windower wiki): 0 move, 1 left
-- DOWN, 2 left UP. The header strip drags the panel.
-- ============================================================
local PANEL = {x = 560, y = 200, cols = 6, cw = 116, ch = 54, gap = 4,
  head_h = 24, stat_h = 20, foot_h = 26,
  goals = {10, 20, 30, 40, 50, 'ANY'}, drop_h = 20, goal_w = 150}
local panel = nil
local ID2ABBR = {}
local ABBR2ID = {}
for id, ab in ipairs(JC_JOB_ABBR) do ID2ABBR[id] = ab ABBR2ID[ab] = id end

local function panel_w() return PANEL.cols * PANEL.cw + (PANEL.cols - 1) * PANEL.gap end
local function panel_grid_y() return PANEL.y + PANEL.head_h + PANEL.stat_h + 6 end
local function panel_grid_h()
  local rows = math.ceil(#JOBS22 / PANEL.cols)
  return rows * PANEL.ch + (rows - 1) * PANEL.gap
end
local function panel_foot_y() return panel_grid_y() + panel_grid_h() + 6 end

-- A job cell is either a picture (prim) or, when its
-- button file is missing, the plain text cell.
local function job_pos(job, x, y)
  if panel.prims[job] then
    windower.prim.set_position('kk_btn_' .. job, x, y)
    windower.prim.set_size('kk_btn_' .. job, PANEL.cw, PANEL.ch)
  else panel.objs.jobs[job]:pos(x, y) end
end
local function job_show(job, vis)
  if panel.prims[job] then windower.prim.set_visibility('kk_btn_' .. job, vis)
  elseif vis then panel.objs.jobs[job]:show() else panel.objs.jobs[job]:hide() end
end

-- CHANGE / GEAR / STOP are picture buttons when their
-- PNGs are present (buttons/UI_*.png), flat texts otherwise.
local UI_W = {go = 150, gear = 120, stop = 110, check = 130, space = 190, goal = 150}
local function ui_pos(key, x, y)
  if panel.uip[key] then
    windower.prim.set_position('kk_ui_' .. key, x, y)
    windower.prim.set_size('kk_ui_' .. key, UI_W[key], PANEL.foot_h)
  else panel.objs[key]:pos(x, y) end
end
local function ui_show(key, vis)
  if panel.uip[key] then windower.prim.set_visibility('kk_ui_' .. key, vis)
  elseif vis then panel.objs[key]:show() else panel.objs[key]:hide() end
end

local function panel_layout()
  if not panel then return end
  panel.objs.head:pos(PANEL.x, PANEL.y)
  panel.objs.stat:pos(PANEL.x, PANEL.y + PANEL.head_h + 2)
  for i, job in ipairs(JOBS22) do
    local col = (i - 1) % PANEL.cols
    local row = math.floor((i - 1) / PANEL.cols)
    job_pos(job, PANEL.x + col * (PANEL.cw + PANEL.gap),
      panel_grid_y() + row * (PANEL.ch + PANEL.gap))
  end
  ui_pos('go', PANEL.x, panel_foot_y())
  ui_pos('gear', PANEL.x + 170, panel_foot_y())
  ui_pos('stop', PANEL.x + panel_w() - UI_W.stop, panel_foot_y())
  local f2 = panel_foot_y() + PANEL.foot_h + 4
  ui_pos('check', PANEL.x, f2)
  ui_pos('space', PANEL.x + 170, f2)
  ui_pos('goal', PANEL.x + panel_w() - PANEL.goal_w, f2)
  for i, gv in ipairs(PANEL.goals) do
    local dx = PANEL.x + panel_w() - PANEL.goal_w
    local dy = f2 + PANEL.foot_h + 2 + (i - 1) * PANEL.drop_h
    if panel.dropp and panel.dropp[gv] then
      windower.prim.set_position('kk_drop_' .. gv, dx, dy)
      windower.prim.set_size('kk_drop_' .. gv, PANEL.goal_w, PANEL.drop_h)
    else
      panel.objs.drop[i]:pos(dx, dy)
    end
  end
  local title = ' KupoKit - click MAIN, click SUB'
  local pad = math.max(2, math.floor(panel_w() / 7.3) - #title - 2)
  panel.objs.head:text(title .. string.rep(' ', pad) .. 'X ')
end

local function panel_refresh()
  if not panel then return end
  local p = windower.ffxi.get_player()
  for _, job in ipairs(JOBS22) do
    local locked = p and jc_job_level(p, job, ABBR2ID[job]) == 0
    if panel.prims[job] then
      local nm = 'kk_btn_' .. job
      if job == panel.main then windower.prim.set_color(nm, 255, 255, 215, 130)
      elseif job == panel.sub then windower.prim.set_color(nm, 255, 150, 195, 255)
      elseif locked then windower.prim.set_color(nm, 140, 80, 80, 85)
      else windower.prim.set_color(nm, 255, 255, 255, 255) end
    else
      local o = panel.objs.jobs[job]
      if job == panel.main then
        o:bg_color(255, 198, 158, 24) o:color(24, 18, 0)
      elseif job == panel.sub then
        o:bg_color(255, 36, 110, 180) o:color(255, 255, 255)
      elseif locked then
        o:bg_color(170, 22, 24, 30) o:color(100, 100, 108)
      else
        o:bg_color(225, 30, 34, 46) o:color(198, 224, 245)
      end
    end
  end
  if panel.uip.goal then
    local gf = 'UI_GOAL' .. panel.space_goal .. '.png'
    if panel.goal_tex ~= gf then
      windower.prim.set_texture('kk_ui_goal', panel.btn_base .. 'buttons/' .. gf)
      panel.goal_tex = gf
    end
  else
    panel.objs.goal:text('  ' .. panel.space_goal .. ' v  ')
  end
  for i, gv in ipairs(PANEL.goals) do
    if panel.dropp and panel.dropp[gv] then
      if gv == panel.space_goal then windower.prim.set_color('kk_drop_' .. gv, 255, 255, 215, 130)
      else windower.prim.set_color('kk_drop_' .. gv, 255, 255, 255, 255) end
    elseif PANEL.goals[i] == panel.space_goal then
      panel.objs.drop[i]:bg_color(255, 198, 158, 24) panel.objs.drop[i]:color(24, 18, 0)
    else
      panel.objs.drop[i]:bg_color(255, 38, 40, 52) panel.objs.drop[i]:color(226, 229, 236)
    end
  end
  local now = '-'
  if p then now = (ID2ABBR[p.main_job_id] or '?') .. '/' .. (ID2ABBR[p.sub_job_id] or '?') end
  panel.objs.stat:text(' Now: ' .. now .. '    Main: ' .. (panel.main or '-')
    .. '    Sub: ' .. (panel.sub or '-'))
  if panel.uip.go then
    if panel.main and panel.sub then windower.prim.set_color('kk_ui_go', 255, 255, 255, 255)
    else windower.prim.set_color('kk_ui_go', 150, 105, 105, 108) end
  elseif panel.main and panel.sub then
    panel.objs.go:bg_color(255, 34, 128, 54) panel.objs.go:color(255, 255, 255)
  else
    panel.objs.go:bg_color(190, 26, 26, 30) panel.objs.go:color(120, 120, 125)
  end
end

local function panel_build()
  local ok, texts = pcall(require, 'texts')
  if not ok or not texts then return false end
  panel = {texts = texts, objs = {jobs = {}}, prims = {}, uip = {}, visible = false, drag = nil, pressed = false, main = nil, sub = nil, space_goal = 30, drop_open = false}
  local function new_obj(label)
    local o = texts.new('', {
      pos = {x = PANEL.x, y = PANEL.y},
      text = {font = 'Consolas', size = 11, alpha = 255, red = 226, green = 229, blue = 236},
      bg = {alpha = 215, red = 38, green = 40, blue = 52, visible = true},
      flags = {draggable = false},
      padding = 5,
    })
    o:text(label)
    o:hide()
    return o
  end
  panel.objs.head = new_obj(' KupoKit - click MAIN, click SUB')
  panel.objs.head:color(245, 205, 95)
  panel.objs.stat = new_obj(' ')
  local base = windower.addon_path
  if base:sub(-1) ~= '/' then base = base .. '/' end
  for _, job in ipairs(JOBS22) do
    local path = base .. 'buttons/' .. job .. '.png'
    local fh = io.open(path, 'rb')
    if fh then
      fh:close()
      local nm = 'kk_btn_' .. job
      local okp = pcall(function()
        windower.prim.create(nm)
        windower.prim.set_fit_to_texture(nm, false)
        windower.prim.set_texture(nm, path)
        windower.prim.set_size(nm, PANEL.cw, PANEL.ch)
        windower.prim.set_visibility(nm, false)
      end)
      if okp then panel.prims[job] = true end
    end
    if not panel.prims[job] then
      panel.objs.jobs[job] = new_obj('  ' .. job .. '  ')
    end
  end
  panel.btn_base = base
  panel.objs.stat:color(165, 200, 225)
  panel.objs.go = new_obj('  CHANGE  ')
  panel.objs.gear = new_obj('  GEAR  ')
  panel.objs.gear:bg_color(255, 36, 92, 138) panel.objs.gear:color(235, 245, 255)
  panel.objs.stop = new_obj('  STOP  ')
  panel.objs.stop:bg_color(255, 168, 46, 36) panel.objs.stop:color(255, 240, 235)
  -- 1.9.3: the second footer row - CHECK, MAKESPACE and
  -- the goal pulldown field - plus the pulldown's rows.
  panel.objs.check = new_obj('  CHECK  ')
  panel.objs.check:bg_color(255, 54, 96, 146) panel.objs.check:color(235, 245, 255)
  panel.objs.space = new_obj('  MAKESPACE  ')
  panel.objs.space:bg_color(255, 58, 110, 62) panel.objs.space:color(235, 250, 235)
  panel.objs.goal = new_obj('  30 v  ')
  panel.objs.goal:bg_color(255, 38, 40, 52) panel.objs.goal:color(245, 205, 95)
  panel.objs.drop = {}
  for i, gv in ipairs(PANEL.goals) do
    local o = new_obj('  ' .. gv .. '  ')
    o:bg_color(255, 38, 40, 52) o:color(226, 229, 236)
    panel.objs.drop[i] = o
  end
  for key, fname in pairs({go = 'UI_CHANGE', gear = 'UI_GEAR', stop = 'UI_STOP',
      check = 'UI_CHECK', space = 'UI_MAKESPACE', goal = 'UI_GOAL30'}) do
    local path = base .. 'buttons/' .. fname .. '.png'
    local fh = io.open(path, 'rb')
    if fh then
      fh:close()
      local nm = 'kk_ui_' .. key
      local okp = pcall(function()
        windower.prim.create(nm)
        windower.prim.set_fit_to_texture(nm, false)
        windower.prim.set_texture(nm, path)
        windower.prim.set_visibility(nm, false)
      end)
      if okp then panel.uip[key] = true end
    end
  end
  panel.dropp = {}
  for _, gv in ipairs(PANEL.goals) do
    local path = base .. 'buttons/UI_DROP' .. gv .. '.png'
    local fh = io.open(path, 'rb')
    if fh then
      fh:close()
      local nm = 'kk_drop_' .. gv
      local okp = pcall(function()
        windower.prim.create(nm)
        windower.prim.set_fit_to_texture(nm, false)
        windower.prim.set_texture(nm, path)
        windower.prim.set_size(nm, PANEL.goal_w, PANEL.drop_h)
        windower.prim.set_visibility(nm, false)
      end)
      if okp then panel.dropp[gv] = true end
    end
  end
  panel_layout()
  return true
end

local function panel_show()
  if not panel then
    if not panel_build() then
      chat('The picker needs the texts library, which this Windower does not have.')
      return
    end
  end
  panel.main = nil
  panel.sub = nil
  panel.drop_open = false
  panel.visible = true
  panel.objs.head:show() panel.objs.stat:show() ui_show('go', true) ui_show('gear', true) ui_show('stop', true)
  ui_show('check', true) ui_show('space', true) ui_show('goal', true)
  for _, job in ipairs(JOBS22) do job_show(job, true) end
  panel_refresh()
end

local function panel_hide()
  if not panel then return end
  panel.visible = false
  -- 1.7.6: pressed/drag are NOT cleared here. The mouse
  -- handler's release branch owns them, so the release
  -- that completes a click is still claimed after the
  -- panel hides on the press (the orphaned release was
  -- the running-off bug).
  panel.drop_open = false
  panel.objs.head:hide() panel.objs.stat:hide() ui_show('go', false) ui_show('gear', false) ui_show('stop', false)
  ui_show('check', false) ui_show('space', false) ui_show('goal', false)
  for i, gv in ipairs(PANEL.goals) do
    if panel.dropp and panel.dropp[gv] then windower.prim.set_visibility('kk_drop_' .. gv, false)
    else panel.objs.drop[i]:hide() end
  end
  for _, job in ipairs(JOBS22) do job_show(job, false) end
end

_panel_toggle_impl = function()
  if panel and panel.visible then panel_hide() else panel_show() end
end

local function panel_pick(job)
  local p = windower.ffxi.get_player()
  if p and jc_job_level(p, job, ABBR2ID[job]) == 0 then
    chat(job .. ' is locked on this character.')
    return
  end
  if job == panel.main then
    panel.main, panel.sub = nil, nil
  elseif job == panel.sub then
    panel.sub = nil
  elseif not panel.main then
    panel.main = job
  elseif not panel.sub then
    panel.sub = job
  else
    panel.sub = job
  end
  panel_refresh()
end

-- Same cancellations as //kk stop, on a button.
local function panel_stop()
  local any = false
  if chain then chain.cancelled = true any = true end
  if retrieving then retrieving.cancelled = true any = true
  elseif depositing then depositing.cancelled = true any = true
  elseif staging then staging.cancelled = true any = true
  elseif tucking then tucking.cancelled = true any = true
  elseif pulling then pulling.cancelled = true any = true
  elseif probing then probing.cancelled = true any = true end
  if jobchanging then jobchanging.cancelled = true any = true end
  if BUY.state then BUY.state.cancelled = true any = true end
  if BUY.space then BUY.space.cancelled = true any = true end
  if dumping then dumping.cancelled = true any = true end
  chat(any and 'Stopping the current run...' or 'Nothing is running.')
end

local function panel_go()
  if not (panel.main and panel.sub) then return end
  local m, s = panel.main, panel.sub
  panel_hide()
  cmd_jobchange(m, s)
end

local function panel_gear()
  local p = windower.ffxi.get_player()
  local cur = p and ID2ABBR[p.main_job_id]
  if not cur then chat('Cannot read your current job.') return end
  panel_hide()
  cmd_active(cur, scan())
end

-- 1.9.3 panel actions. CHECK dry-runs the picked MAIN job
-- (or the job you are on); MAKESPACE runs the shuffle at
-- the pulldown's goal. Both hide the panel first, like
-- GEAR, so the chat report is readable. Globals on
-- purpose: the main chunk is at Lua's 200-local limit.
panel_check = function()
  local job = panel.main
  if not job then
    local p = windower.ffxi.get_player()
    job = p and ID2ABBR[p.main_job_id]
  end
  if not job then chat('Cannot read a job to check.') return end
  panel_hide()
  cmd_active(job, scan(), true)
end
panel_space = function()
  local goal = panel.space_goal
  panel_hide()
  BUY.makespace(tostring(goal))
end
panel_drop = function(open)
  panel.drop_open = open
  for i, gv in ipairs(PANEL.goals) do
    if panel.dropp and panel.dropp[gv] then
      windower.prim.set_visibility('kk_drop_' .. gv, open)
    elseif open then panel.objs.drop[i]:show()
    else panel.objs.drop[i]:hide() end
  end
  if open then panel_refresh() end
end

-- Returns a hit kind for a point, or nil when the point is
-- not on the panel. Kinds: close, header, job (+abbr),
-- go, gear, panel (dead space inside the panel rect).
local function panel_hit(x, y)
  if x < PANEL.x or x >= PANEL.x + panel_w() then return nil end
  if y >= PANEL.y and y < PANEL.y + PANEL.head_h then
    if x >= PANEL.x + panel_w() - 26 then return 'close' end
    return 'header'
  end
  local gy = panel_grid_y()
  if y >= gy and y < gy + panel_grid_h() then
    local col = math.floor((x - PANEL.x) / (PANEL.cw + PANEL.gap))
    local row = math.floor((y - gy) / (PANEL.ch + PANEL.gap))
    local lx = (x - PANEL.x) - col * (PANEL.cw + PANEL.gap)
    local ly = (y - gy) - row * (PANEL.ch + PANEL.gap)
    if lx < PANEL.cw and ly < PANEL.ch then
      local job = JOBS22[row * PANEL.cols + col + 1]
      if job then return 'job', job end
    end
    return 'panel'
  end
  local fy = panel_foot_y()
  if y >= fy and y < fy + PANEL.foot_h then
    if x < PANEL.x + 170 then return 'go' end
    if x >= PANEL.x + panel_w() - 120 then return 'stop' end
    return 'gear'
  end
  local f2 = fy + PANEL.foot_h + 4
  if y >= f2 and y < f2 + PANEL.foot_h then
    if x < PANEL.x + 170 then return 'check' end
    if x >= PANEL.x + panel_w() - PANEL.goal_w then return 'goal' end
    return 'space'
  end
  if panel.drop_open then
    local dy = f2 + PANEL.foot_h + 2
    if y >= dy and y < dy + #PANEL.goals * PANEL.drop_h
      and x >= PANEL.x + panel_w() - PANEL.goal_w then
      local row = math.floor((y - dy) / PANEL.drop_h) + 1
      if PANEL.goals[row] then return 'drop', PANEL.goals[row] end
    end
    if y >= PANEL.y and y < dy + #PANEL.goals * PANEL.drop_h then return 'panel' end
  end
  if y >= PANEL.y and y < f2 + PANEL.foot_h then return 'panel' end
  return nil
end

windower.register_event('mouse', function(typ, x, y, delta, blocked)
  if MOUSELOG and panel and typ ~= 0 then
    local h = panel_hit(x, y)
    chat(string.format('[kkmouse] typ=%d x=%d y=%d hit=%s pressed=%s drag=%s blocked=%s visible=%s',
      typ, x, y, tostring(h), tostring(panel.pressed), tostring(panel.drag ~= nil), tostring(blocked), tostring(panel.visible)))
  end
  -- 1.7.6: a release that completes a press the panel took
  -- is claimed FIRST, before the visibility check. The
  -- action buttons (CHANGE / GEAR / STOP) hide the panel
  -- on the press itself; with the release check behind
  -- the visibility bail, that release fell through to the
  -- game and clicked the world - it ran Alex's character
  -- on every footer click. Proven by the 1.7.5 mouselog:
  -- typ=1 hit=gear printed, then no typ=2 line at all -
  -- the handler had already bailed on the hidden panel
  -- when the release arrived.
  if typ == 2 and panel and (panel.pressed or panel.drag) then
    panel.pressed = false
    panel.drag = nil
    return true
  end
  if not panel or not panel.visible then return false end
  -- The JobHUDs pattern: the panel claims a press that
  -- lands on it, and the release that completes that
  -- press - wherever it lands - so the game never sees
  -- half a click. Moves are claimed only while dragging,
  -- the wheel only over the panel; plain moves and stray
  -- releases belong to the game.
  if typ == 2 then return false end
  if typ == 0 then
    if panel.drag then
      PANEL.x = x - panel.drag.dx
      PANEL.y = y - panel.drag.dy
      panel_layout()
      return true
    end
    return false
  end
  if typ == 10 then
    if not panel_hit(x, y) then return false end
    local step = (delta and delta > 0) and 1 or -1
    local ncw = PANEL.cw + step * 6
    if ncw < 70 then ncw = 70 elseif ncw > 200 then ncw = 200 end
    if ncw ~= PANEL.cw then
      PANEL.cw = ncw
      PANEL.ch = math.floor(ncw * 107 / 232 + 0.5)
      panel_layout()
    end
    return true
  end
  if typ == 1 then
    local hit, job = panel_hit(x, y)
    if not hit then return false end
    panel.pressed = true
    if panel.drop_open and hit ~= 'drop' and hit ~= 'goal' then panel_drop(false) end
    if hit == 'close' then panel_hide()
    elseif hit == 'header' then panel.drag = {dx = x - PANEL.x, dy = y - PANEL.y}
    elseif hit == 'job' then panel_pick(job)
    elseif hit == 'go' then panel_go()
    elseif hit == 'gear' then panel_gear()
    elseif hit == 'check' then panel_check()
    elseif hit == 'space' then panel_space()
    elseif hit == 'goal' then panel_drop(not panel.drop_open)
    elseif hit == 'drop' then
      panel.space_goal = job
      panel_drop(false)
      panel_refresh()
    elseif hit == 'stop' then panel_stop() end
    return true
  end
  return false
end)

