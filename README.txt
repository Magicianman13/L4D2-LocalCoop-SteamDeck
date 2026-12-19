Experimental Steam Deck installer for L4D2 Local Co-op 0.8.0.
Original Windows payload extracted unchanged from supplied setup. No WPF required.
Force Proton Experimental for L4D2 in Steam, download Windows build, close game.
Extract archive, open Konsole in extracted folder, run bash install.sh.
For SD card/custom library pass full game folder as quoted first argument.
Copy printed launch options into L4D2 Properties > General > Launch Options.
Start through Steam. Original launcher retains hash and insecure-mode checks.
Not tested on Steam Deck. Steam process detection, debug API and controller support may fail.
Logs: search steamapps/compatdata/550/pfx/drive_c/users/steamuser/AppData/Local/L4D2LocalCoop/logs.
To revert, clear launch options and delete ~/.local/share/L4D2LocalCoop-0.8.0.
