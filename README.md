# Steam Deck / SteamOS compatibility (experimental)

Compatibility scripts for SeHaziq's L4D2 LocalCoop v0.8.0. This uses the original Windows runtime through Proton, not a native Linux port. The initial prototype was reported working on a Steam Deck; this revised installer has not been tested on hardware.

## Prerequisites

- Left 4 Dead 2 installed in Steam; force Proton Experimental in Properties > Compatibility and allow the Windows build to download.
- Original v0.8.0 release payload, extracted from the upstream installer or supplied by the maintainer. See https://github.com/SeHaziq/L4D2-LocalCoop/releases/tag/v0.8.0. These scripts do not extract the Windows installer automatically.
- A `payload` directory beside these scripts containing `supported.txt`, `patch_spec_p4.txt`, `L4D2LocalCoop.exe`, `l4d2_4p_menu.vpk`, and `l4d2_4p.dll` from that release. No upstream binaries are included here.

## Install

Close the game. In Desktop Mode open Konsole in this directory and run:

```sh
bash install.sh
```

For a custom Steam library or external payload directory:

```sh
bash install.sh "/path/to/Left 4 Dead 2" "/path/to/payload"
```

The installer verifies the supported game hashes before copying files. Copy the printed launch options into Steam > Left 4 Dead 2 > Properties > General > Launch Options (save any previous options first). Launch through Steam. Keep the upstream offline/insecure-mode restrictions intact.

## Controllers

Connect external controllers and use Steam's Reorder Controllers menu if needed. Controller compatibility and chapter transitions have not been systematically tested.

## Uninstall

Clear the custom launch options (or restore your previous options), then run `bash uninstall.sh`. Disable forced Proton if you wish to return to the native game.

## Maintainer integration

The release build should supply the five original payload files alongside these scripts. Automatic extraction and support for other releases are not implemented. No original runtime code is modified.
