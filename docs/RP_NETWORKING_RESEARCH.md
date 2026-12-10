# SR2 RP Networking Research

## Confirmed from the current SR-2 inspection

- Juiced dynamic Lua loading is enabled with `Hook_lua_load_dynamic_script_buffer=1`.
- JuicedAPI is enabled.
- CModLoader is enabled.
- Multiplayer uses explicit local/remote player identities:
  - `LOCAL_PLAYER`
  - `REMOTE_PLAYER`
- Mission scripts use explicit synchronization targets:
  - `SYNC_LOCAL`
  - `SYNC_REMOTE`
  - `SYNC_ALL`
- `coop_is_active()` is available and used by shipped mission scripts.
- Existing mission code can run different logic for the local and remote player and synchronize HUD/markers/world actions.
- `StoreStorageLocally=1` is enabled. Juiced documents this as storing multiplayer player data, including cash/player information, in:
  `%LOCALAPPDATA%\THQ\Saints Row 2\Juiced\mp\MPStorage.mpdt_pc`.

## What this proves

The Lua layer can participate in the game's existing multiplayer/co-op synchronization model. This is enough to build RP gameplay systems that are driven by game events and synchronized through supported game-script operations.

## What is NOT yet proven

There is no confirmed evidence in the inspected Lua scripts that a mod script can:

1. Define an arbitrary custom network packet.
2. Send arbitrary key/value state to another client.
3. Register a custom network message handler.
4. Run a dedicated RP server separate from the normal SR2 multiplayer session.

Do not assume these capabilities until the native Juiced/Lua registration layer or a working two-client experiment proves them.

## MPStorage next step

The repository contains an inspection report, not the live binary MPStorage file. The new:

`tools\inspect_mpstorage.bat`

collects:

- file size
- modification time
- SHA-256
- printable ASCII strings
- first 256 bytes as hexadecimal

Run it on the machine that has Saints Row 2 installed. The resulting `MPStorage_INSPECTION.txt` will let us identify the container/header format before attempting any parser.

## RP architecture decision

For now, keep the RP state model independent from transport:

```
RP state
  |
  +-- local game state
  |
  +-- supported SR2 sync operations
  |
  +-- persistent local MPStorage (after format is mapped)
  |
  +-- future custom transport, only if native API evidence confirms one
```

This avoids building the RP system around an unverified networking primitive.
