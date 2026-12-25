
## 1.0.10
- Fixed see-through walls: the band of wall above the neon signs on two sides of the central building let the room behind it show through, and the car adverts on the escalators were invisible. Their material was drawn as a decal without depth; it is now drawn as a normal solid surface.

## 1.0.9
- Repackaged: the 1.0.8 archive used backslashes in file paths, which Linux tools could not read. No content changes.

## 1.0.8

- AI jumps and climbs for grunts, spectres, stalkers and ticks: 596 jump links (there were none before).
- AI jumps for Reapers: 65 jump links (there were none before).
- Every jump was checked in game with AI; links no AI could cross were removed.
- AI navigation inside out-of-bounds (death timer) zones is disabled.
- Fixed the server freezing: some AI walk links connected areas that do not touch, which could send the engine's AI path check into an endless loop; those links were removed.

## 1.0.7

- Fixed a crash when the map is loaded on a listen server (for example with the `map` console command): the map now precaches its static prop and entity models.
- Fixed a menu crash (more than 20 UI image atlases) when several TF1 maps are installed: the map preview is no longer loaded in the lobby.
