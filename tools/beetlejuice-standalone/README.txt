Beetlejuice (Spooky Pinball) for Visual Pinball X, standalone
==============================================================

This folder holds Visual Pinball X 10.9, VPMU (its emulator plugin, with Spooky Pinball's games) and the table.
It does not hold the game: you build that from your own Beetlejuice update file. It needs Windows 10 or 11 (x64) with
Microsoft's Visual C++ Redistributable for Visual Studio 2015-2022 (x64), as VPMU does; most computers have it.

1. Put your update file, v2026.11.19.11.beetlejuice, in this folder (beside this README), then run Build ROM.cmd
   (or just Play Beetlejuice.cmd: it builds the set first when it is not there). VPMU checks the update and makes the
   set in pinmame\roms\beetlej_261119 (about 9 GB; the drive needs about 19 GB free while it is built). The first
   time, it asks to fetch Unity's player for Windows from Unity's server (about 20 MB), which the game runs on.
   After it is done, the update file can be deleted.

2. Play Beetlejuice.cmd
   Starts the table. Your settings are in profile\player.ini (made on the first start); F12 in the game opens VPX's
   settings. The game's screen opens in its own window; set [Backglass] BackglassOutput = 1 for the backglass.

The game takes about half a minute to load each time it starts.

Keys (VPX's own, F12 changes them): Left/Right Shift the flippers (the right one works the upper flipper too), Right
Ctrl the action button, Enter launch, 1 start, 5 coin; 7 back, 8 and 9 volume down and up, 0 the menu.

VPMU's licence and notices: VPMU-LICENSE, VPMU-THIRD_PARTY_NOTICES.md. VPX: the files beside VPinballX_BGFX64.exe.
