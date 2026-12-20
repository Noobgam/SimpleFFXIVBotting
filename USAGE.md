# Using NoobgamSidekick

Install the addon and dependencies using [INSTALL.md](INSTALL.md), then open
**NoobgamSidekick** from the Minion menu. Leave **Enabled** unchecked while
configuring the mode and duty routing.

## Bootstrap — the character being levelled

1. Log in on the character and job you want to level.
2. Select **Bootstrap** in the **Mode** dropdown.
3. Choose solo unsynced trials, Duty Finder, or a local helper below.
4. Check **Enabled** to start. Uncheck it before changing setup or updating files.

Bootstrap coordinates MSQ, current-job quests, gear and story duties. Free class
quests are included for the job levelled, with class/role quest data through
level 100. Bootstrap interleaves MSQ with the original level-30/50/60/70 job-quest
milestones and their MSQ prerequisites, then returns to MSQ when the selected
milestone is complete. Merely having a low-level class quest available does not
start the class profile. The Scholar/Summoner pin chooses which job's milestones
are checked. Running the class profile directly still processes eligible quests
for the equipped job.

**Open job gear coffers** in Bootstrap settings is off by default. Leave it off to
let Latty or the player handle gear coffers. When enabled, Bootstrap skips a
coffer if it was not consumed after one attempt and continues questing. Change
jobs or turn the option off and back on to retry skipped coffers.

### Solo unsynced MSQ trials — one client

In **Bootstrap → Settings → Duty Handling**, enable **Solo unsynced MSQ trials**
(off by default). This overrides **all other duty settings for eligible trials**,
including helper settings, **Use Duty Finder**, and individual trial opt-outs.
You do not need a helper or normal matchmaking. Start outside a party and queue.

For a detected trial that allows unrestricted entry, Bootstrap selects
**Unrestricted Party** with **Level Sync** off, queues the character alone, and
uses the existing trial combat handling. After leaving, it restores the prior
Finder settings and returns to questing. Entry eligibility does not guarantee
your job/gear can beat the mechanics solo. Alliance raids and trials that do not
allow unrestricted entry (e.g. The Interphos) keep their existing routing.

### Duty Finder — one client

Enable both **Do not use helpers** and **Use Duty Finder** in Bootstrap settings.
This queues detected story duties normally without a second character. Duty
Finder is opt-in; it is off by default.

With helpers allowed, **Use Duty Finder** instead provides routing for unsupported
helper duties. With both helpers and Duty Finder disabled, the addon will wait
at duties that require a clear.

### Local helper — two characters

Run a second character locally, with Minion and this addon loaded. Both clients
must use the same `SimpleFFXIVBotting/shared` directory; using the same Minion
installation is the simplest setup.

| Character | Mode |
| --- | --- |
| Character being levelled (farmer) | **Bootstrap** |
| Carry character (host) | **Helper** |

On the farmer, leave **Do not use helpers** unchecked. Enable both instances when
ready. The farmer requests a supported clear; the host creates a Party Finder
listing and clears the duty with the farmer as an Undersized Party. Host and
farmer are role names, not extra mode choices.

Separate installations do not communicate automatically. Duty coverage is
incomplete: some duties require Duty Finder or manual handling.

## Use the bundled class profile directly

The addon automatically registers **Noobgam Class Quests (Current Job)** in the
normal Questing dropdown, even while NoobgamSidekick automation is disabled.
Registration leaves the selected profile and bot state unchanged.

To run only class quests, keep NoobgamSidekick automation disabled, choose Minion
Quest mode, select that profile and start Minion. It follows the equipped job;
SebbsLib is not required.

### Pin a class-quest branch

With Minion stopped, select **Noobgam Class Quests (Current Job)** and open its
profile options → **Classes → Pin job**. The default is **Current job**.

For Arcanist, choose **Scholar** or **Summoner** before starting. Shared Arcanist
quests remain eligible; the selected branch controls the level-30 job quest and
which earned soul crystal gets equipped. With **Current job**, both Arcanist
promotion quests remain eligible and the default crystal is Summoner.

The setting is saved with Minion's character-specific Questing options and also
applies when Bootstrap selects class quests. A pin applies while that job or its
base class is equipped. Equipping an unrelated job simply follows that current
job; the pin never forces a switch back. Change the pin while stopped so an
already-running quest step can finish its normal cleanup before restarting.

BLU coverage is limited to the first continuing quest present in the capture.
Beastmaster is not included. The bundle has passed registration and syntax
checks; every job/role chain has not yet been validated end-to-end.

## Settings

- **Skip credits:** on by default. While enabled and in-game, closes credit
  screens after 2.5 seconds. Disable it to watch credits.
- **Enable circuit breakers:** off by default. Enables bounded recovery for
  stopped Latty, stationary Bootstrap and navigation failures, including Return
  where available. Recovery yields during combat, loading, duties and active
  handoffs.

## Ravana

Select **Ravana** for the specialized Ravana Extreme farming flow, then check
**Enabled** when ready.

## Troubleshooting

If the class profile is missing, confirm `questing/class_quests.lua` exists inside
`LuaMods/SimpleFFXIVBotting`, FFXIVLib is loaded, and Lua has been reloaded after
updating. Registration retries while the questing API is starting.

For errors or stuck progression, create an encrypted report using
[BUGREPORT.md](BUGREPORT.md).
