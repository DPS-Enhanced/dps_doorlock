# dps_doorlock

The DPS door lock, for FiveM for GTAV Enhanced. It is built on
[ox_doorlock](https://github.com/overextended/ox_doorlock) by Overextended, release 1.23.0.

**Status: Starts clean.** It starts on the DPS test server with no errors. It has not been
played yet under this name.

## It answers to the name ox_doorlock

Every script asks for this resource by the name `ox_doorlock`:

```lua
exports.ox_doorlock:getDoorFromName('mrpd locker rooms')
```

`dps_doorlock` answers to that name. **No script needs a change.** Its events keep their
`ox_doorlock:` names, and its database table is still called `ox_doorlock`, so every door that
was saved is still there.

**Do not also run a resource that is really called `ox_doorlock`.** Take that folder out of your
resources, put `dps_doorlock` in, and write `ensure dps_doorlock` where `ensure ox_doorlock` was.

## What it does

- Locks and unlocks doors: single, double, sliding and garage doors.
- A door can ask for a job and grade, a character, an item, or a passcode.
- A door can lock itself again after a set time.
- A door can be lockpicked, if the door allows it.
- A sound plays when a door locks or unlocks.
- Doors are kept in the database, so they are still there after a restart.

In game a player walks up to a door, sees a small lock on it, and presses **E**.

## What you see at a door

- **The marker.** A small cream lock on the door: closed when locked, with the arch lifted when
  unlocked. It is drawn more solid on a door that lists your character or your job.
- **A hand on the door.** On foot, the player who locks or unlocks a door reaches for it.
- **A reason.** A door that refuses you says why, in one notice:

| The notice | When |
|---|---|
| Wrong code | The door has a passcode and the code typed was not it |
| You do not have the job for this door | The door asks for a job |
| You do not have the item this door needs | The door asks for an item |
| You need the job or the item for this door | The door takes either |
| You need the item and the code for this door | The door asks for an item and a passcode |
| This door is private | The door lists characters, and you are not one |
| Nobody has been given this door | The door asks for nothing, and no script lets you in |
| You cannot pick this lock | Lockpicking was refused |

## Who may open a door

The server decides, each time a door is used, in this order.

1. **A permission.** A player with `doorlock.<door name>` may use that door. With
   `Config.PlayerAceAuthorised` on, a player with `command.doorlock` may use every door.
2. **A character.** The door lists the characters that may use it, such as a home's owner.
3. **A job and grade.** The door lists jobs, each with the lowest grade that may use it.
4. **An item.** The door lists items. Holding one of them is enough.
5. **A passcode.** If the door has one, the player is asked for it. A door with a job or an
   item and a passcode asks for both.
6. **Other scripts.** A script can add its own rule through the `doorAuthorization` hook.
   `dps_studio` uses it for "Everyone" and "Staff only" doors.

A door with none of these can be used by no one, until a script's rule lets someone in.

Lockpicking is its own path: the player needs one of `Config.LockpickItems`, and the door must
allow picking.

## What a door can be set to

| Field | What it is |
|---|---|
| `name` | The door's name. Permissions and other scripts find the door by it |
| `state` | `1` locked, `0` unlocked |
| `groups` | Jobs and the lowest grade for each |
| `characters` | Characters that may use the door |
| `items` | Items that open the door |
| `passcode` | A code the player must type |
| `autolock` | Seconds until an unlocked door locks itself again |
| `lockpick` | Whether the lock can be picked |
| `lockpickDifficulty` | The skill check for this door, in place of `Config.LockDifficulty` |
| `maxDistance` | How close a player must be |
| `doorRate` | How fast the door swings or slides |
| `auto` | A sliding or garage door that moves by itself |
| `holdOpen` | The door stays open while unlocked |
| `hideUi` | No lock picture or prompt is shown on this door |
| `lockSound`, `unlockSound` | The sound for each |
| `doors` | The two halves of a double door |

## What is changed, and what is not

The base (DPS 1.0.0):

- **`fxmanifest.lua`**: the name, `provide 'ox_doorlock'`, and the DPS build's own number,
  `dps_version`. The manifest's `version` stays at 1.23.0, the ox_doorlock release it is
  made from.
- **`shared/answers.lua`** (new): each function other scripts call is offered under both names.
  The manifest's `provide` covers starting a resource and finding its files, but not one
  resource calling another's function, so this file does that part.
- **`client/main.lua`, `client/utils.lua`, `server/main.lua`, `server/hooks.lua`**: the lines
  that offer a function use `Offer` from that file.
- **`server/main.lua`**: the check that asked GitHub at every start whether a newer ox_doorlock
  is out is taken out. This build is updated from its own repository.
- **`server/main.lua`**: one event added, `ox_doorlock:removeByPrefix`. It can only be fired on
  the server. It removes every door whose name starts with the text given.
  `dps_housing` uses it when a home in a building is removed.
- **`server/convert.lua`**: reads its files from this resource by its real name.
- **`web/build/index.html`** and **`web/build/dps/`**: the door editor carries the DPS look,
  through one extra style sheet and its fonts.

The look and feel (DPS 1.1.0):

- **`textures/`** (new): the two marker pictures.
- **`config.lua`**: `Config.DrawSprite` names those pictures, in cream. Three settings added:
  `Config.MarkerLitAlpha`, `Config.DrawSpriteFallback`, `Config.HandAnimation`.
- **`client/main.lua`**: makes the marker texture at start, draws a listed door more solid,
  and plays the hand movement.
- **`server/main.lua`** and **`locales/en.json`**: the refusal notice gives a reason. Before,
  it showed the text `cannot_unlock` as it is written here, not a sentence.

Every other file is as Overextended wrote it.

## Requirements

- [oxmysql](https://github.com/overextended/oxmysql), release 2.4.0 or newer.
- [ox_lib](https://github.com/overextended/ox_lib), release 3.30.4 or newer.
  [dps_lib](https://github.com/DPS-Enhanced/dps_lib) answers to that name.
- A target script for lockpicking and for picking a door in the editor.
  [dps_target](https://github.com/DPS-Enhanced/dps_target) answers to `ox_target`.
- A framework: qbx_core, ox_core, es_extended or ND_Core.

## Install

1. Put the folder in your resources as `dps_doorlock`.
2. Write `ensure dps_doorlock` in `server.cfg`, after the database, `ox_lib` and your framework,
   and before any script that makes doors.
3. Start the server. The table `ox_doorlock` is made if it is not there.

There is nothing to build.

## Settings

In `config.lua`:

| Setting | Default here | What it does |
|---|---|---|
| `Config.Notify` | `false` | `true` shows a notice to the player who locked or unlocked a door |
| `Config.DrawTextUI` | `false` | `true` shows a text prompt at a door |
| `Config.DrawSprite` | the DPS marker, cream | The small picture drawn on a door: `[0]` unlocked, `[1]` locked. The last number is how solid it is, 0 to 255 |
| `Config.MarkerLitAlpha` | `235` | How solid the marker is on a door that lists your character or job |
| `Config.DrawSpriteFallback` | the game's lock pictures | Drawn if the DPS marker pictures cannot be made |
| `Config.HandAnimation` | `true` | `false` turns off the hand movement |
| `Config.CommandPrincipal` | `'group.admin'` | Who may use `/doorlock` |
| `Config.PlayerAceAuthorised` | `false` | `true` lets anyone with `command.doorlock` use every door |
| `Config.LockDifficulty` | `{ 'easy', 'easy', 'medium' }` | The skill check for lockpicking |
| `Config.CanPickUnlockedDoors` | `false` | `true` lets an unlocked door be picked |
| `Config.LockpickItems` | `{ 'lockpick' }` | The items that can pick a lock |
| `Config.NativeAudio` | `true` | `true` plays door sounds through the game, `false` through the page |

A player with the permission `doorlock.<door name>` may use that door.

## Commands

| Command | Who | What it does |
|---|---|---|
| `/doorlock` | `Config.CommandPrincipal` | Opens the door editor |
| `/doorlock closest` | `Config.CommandPrincipal` | Opens the editor on the nearest door |

On the DPS server doors are made in `dps_studio`, which uses this resource as the lock.

## For other scripts

In a player's game:

```lua
exports.ox_doorlock:useClosestDoor()
exports.ox_doorlock:pickClosestDoor()
exports.ox_doorlock:getClosestDoor()
exports.ox_doorlock:getClosestDoorId()
exports.ox_doorlock:getDoorIdFromEntity(entity)
```

On the server:

```lua
exports.ox_doorlock:getDoor(id)
exports.ox_doorlock:getDoorFromName(name)
exports.ox_doorlock:getAllDoors()
exports.ox_doorlock:createDoor(data)
exports.ox_doorlock:editDoor(id, data)
exports.ox_doorlock:removeDoor(id)
exports.ox_doorlock:setDoorState(id, state)   -- 0 unlocked, 1 locked
exports.ox_doorlock:registerHook(event, callback, options)
exports.ox_doorlock:removeResourceHook(id)
```

Server events:

```lua
AddEventHandler('ox_doorlock:stateChanged', function(source, doorId, locked, usedItem) end)
AddEventHandler('ox_doorlock:loaded', function() end)
TriggerEvent('ox_doorlock:removeByPrefix', 'ps_mloproperty12_')
```

The same calls work with `exports.dps_doorlock`.

## If something is wrong

- **A script says ox_doorlock is not started.** `dps_doorlock` must start before that script.
  Move `ensure dps_doorlock` up in `server.cfg`.
- **"No such export" for `ox_doorlock`.** A real `ox_doorlock` folder is also in the resources,
  or `dps_doorlock` did not start. Check the server log for its start line.
- **Nobody can use a door.** The door has no job, character, item or passcode, and no script's
  rule lets anyone in. Set one of them.
- **`/doorlock` does nothing.** The player is not in `Config.CommandPrincipal`.
- **The log says the data file `oxdoorlock_sounds.dat` does not exist.** ox_doorlock prints
  this at every start, and did before this build. It does not stop the resource.

## Old door files

Old `nui_doorlock` config files go in the `convert` folder. At the next start their doors are
added to the database. A fork of nui_doorlock, such as the qb one, may not convert.

## What is planned

- A keypad for passcode doors. Today the code is typed in a box.
- One door maker, in Studio, with door sets that can be saved and loaded. The stock editor goes.
- Knocking, a doorbell, a door camera, doors on the phone, and keys that can be handed over.
- Opening hours, lockdown, break-ins that leave a door broken, and alarm doors.
- A door log.

## Known limits

- The door editor is the stock ox_doorlock page with a DPS style sheet over it. It is not yet
  rebuilt in the DPS look.
- The marker, the hand movement and the reasons have not been seen in game yet.
- The more solid marker reads your jobs from `qbx_core`. With another framework every marker is
  drawn the same.
- The marker shows that a door lists you. It does not know about a passcode, an item, or a
  script's own rule, so a door can open for you and still be drawn the quiet way.
- The reasons are written in English only. Other languages show the English line.
- The Roboto font files in `web/build/dps/` come without their licence file.

## Recent changes

- **20 December 2026, 1.1.0.** The look and feel: a cream door marker in place of the game's
  lock picture, drawn more solid on a door that lists you; a hand movement when you lock or
  unlock; and a notice that says why a door refused you.
- **20 December 2026, 1.0.0.** First DPS build, from ox_doorlock 1.23.0. It carries its own
  name and answers to `ox_doorlock`.

## Credit and licence

ox_doorlock is by [Overextended](https://github.com/overextended). This build keeps its licence,
GPL-3.0. See `LICENSE`.

The fonts are Barlow Condensed, under the SIL Open Font License (its licence is in
`web/build/dps/BarlowCondensed-OFL.txt`), and Roboto, under the Apache License 2.0.
