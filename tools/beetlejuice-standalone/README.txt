Beetlejuice (Spooky Pinball) for Visual Pinball X - standalone package
=====================================================================

WHAT THIS IS
------------
Everything needed to play Spooky Pinball's Beetlejuice on a Windows PC, in one folder:

  - Visual Pinball X 10.9 (build 7447), the pinball simulator
  - VPMU 1.3.0 (VPMUnleashed's emulator plugin for VPX), with Beetlejuice support added: it runs the machine's
    own game program, the same software the real machine runs, and connects it to the simulated playfield
  - VPMU's ROM builder (VPMU.exe), which turns Beetlejuice's update file into the set the emulator runs
  - The Beetlejuice table (lit with baked CinemaGI lighting) and its backglass
  - Two launchers: Build ROM.cmd and Play Beetlejuice.cmd

WHAT IS NOT INCLUDED
--------------------
The game's software. It belongs to Spooky Pinball and is not in this package: you provide it yourself, as
Beetlejuice's update file:

    v2026.11.19.11.beetlejuice      (about 2.8 GB)

Unity's player for Windows, which the game runs on, is not included either: the ROM builder fetches it from Unity's
own server the first time, once you agree (about 20 MB).

This package is unofficial and not made by or affiliated with Spooky Pinball. Do not share the set it builds.

WHAT YOU NEED
-------------
  - Windows 10 or 11, 64-bit, and a graphics card that runs VPX 10.9
  - Microsoft Visual C++ Redistributable 2015-2022 (x64). Most PCs have it; if the game does not start, install it:
    https://aka.ms/vs/17/release/vc_redist.x64.exe
  - About 19 GB free on this drive while the set is built (about 9 GB once it is done), plus the update file

HOW TO USE IT
-------------
1. Unzip this folder anywhere you like (a short path such as D:\Beetlejuice-VPMU is best). It can be moved later.

2. Put your update file, v2026.11.19.11.beetlejuice, in this folder, beside this README
   (the "PUT v2026.11.19.11.beetlejuice HERE" note shows where).

3. Run Build ROM.cmd (double-click it).
   - It finds the update file in this folder (if there are several, the newest).
   - The first time, it asks whether to fetch Unity's player from Unity's server: type y and press Enter.
   - VPMU checks the update and builds the set, then unpacks it into pinmame\roms\beetlej_261119.
     This takes a few minutes.
   - When it says Done, the update file is no longer needed and can be deleted.

4. Run Play Beetlejuice.cmd to play. (If the set has not been built yet and the update is in this folder, Play
   builds it first.)
   The game takes about half a minute to load each time it starts, and a little longer the very first time.

KEYS (VPX's defaults; change them under F12)
--------------------------------------------
  Left Shift / Right Shift   flippers (the right flipper button also works the upper flipper)
  Right Ctrl                 the action button
  Enter                      launch
  1                          start
  5                          coin
  7 / 8 / 9 / 0              the coin door buttons: back, volume down, volume up, menu
  Z, /, Space                nudge left, right, forward
  F12                        VPX's settings, and the table's own options (Tilt on/off, Lighting brightness)
  Esc                        VPX's menu (resume, quit)

SCREENS
-------
The table opens full screen. The game's video screen opens in its own window, which you can move. For the
backglass, open profile\player.ini, set BackglassOutput = 1 under [Backglass], and start again. VPX's display
settings (window or full screen, size, which monitor) are under F12 or in profile\player.ini.

WHERE THINGS ARE
----------------
  Tables\                                    the table, its script and its backglass
  pinmame\roms\beetlej_261119\               the set Build ROM made (the game's software: keep it private)
  pinmame\nvram\beetlej_261119\code\config\  the game's settings, audits and high scores
  pinmame\nvram\beetlej_261119\logs\         the game's own logs
  pinmame\nvram\beetlej_261119\vpmu\         VPMU's logs for the game (host.log, player.log)
  profile\                                   VPX's settings (player.ini) and its log (vpinball.log)
  plugins\vpmu\                              VPMU, and Unity's player once fetched (plugins\vpmu\unity)

TROUBLESHOOTING
---------------
  - "The set is not built yet": put the update file in this folder and run Build ROM.cmd.
  - Build ROM says the file is "not a Spooky Pinball game's package": it is not Beetlejuice's update, or it is
    incomplete; download it again.
  - The table loads but the game never starts: look at profile\vpinball.log (the lines with "Spooky:") and
    pinmame\nvram\beetlej_261119\vpmu\host.log. If VPMU did not load at all, install the Visual C++
    Redistributable (above).
  - To start over with factory settings: delete pinmame\nvram\beetlej_261119 (the set itself is kept).
  - To uninstall: delete this folder. Nothing is installed anywhere else.

CREDITS AND LICENCES
--------------------
  Table: Beetlejuice by Marty & Jpsalas, with VPMU wiring and CinemaGI lighting added for this package.
  Visual Pinball X: the vpinball project (GPL), https://github.com/vpinball/vpinball
  VPMU: VPMUnleashed (GPLv3+), https://github.com/VPMUnleashed/vpmu - see VPMU-LICENSE and
  VPMU-THIRD_PARTY_NOTICES.md
  Beetlejuice is a trademark of its owners; the game is Spooky Pinball's.
