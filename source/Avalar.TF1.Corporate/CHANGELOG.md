## 1.0.8

- Fixed a server crash in Attrition about a minute into the fight: ten models (building sections and background ships) had no animation sequence; they now have the standard idle one.

## 1.0.7

- Fixed a crash when the map is loaded on a listen server (for example with the `map` console command): the map now precaches its static prop and entity models.
- Fixed a menu crash (more than 20 UI image atlases) when several TF1 maps are installed: the map preview is no longer loaded in the lobby.
