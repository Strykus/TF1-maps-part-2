## 1.1.0

- Fixed a client crash when Boneyard is the first map loaded after the game starts: three models over 1 MB were listed in the VPK as a single block.

## 1.0.9
- Repackaged: the 1.0.8 archive used backslashes in file paths, which Linux tools could not read. No content changes.

## 1.0.8

- AI jumps and climbs for grunts, spectres, stalkers and ticks: 594 jump links (there were none before).
- AI jumps for Reapers: 4 jump links (there were none before).
- Every jump was checked in game with AI; links no AI could cross were removed.
- AI navigation inside out-of-bounds (death timer) zones is disabled.
- Fixed the server freezing: some AI walk links connected areas that do not touch, which could send the engine's AI path check into an endless loop; those links were removed.

## 1.0.7

- Fixed a crash when the map is loaded on a listen server (for example with the `map` console command): the map now precaches its static prop and entity models.
- Fixed a dedicated server crash when changing map from Backwater to Boneyard: the drop pod model is now packed inside the map VPK.
