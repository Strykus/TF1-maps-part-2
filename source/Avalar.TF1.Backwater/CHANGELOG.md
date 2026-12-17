## 1.0.7

- Fixed a crash when the map is loaded on a listen server (for example with the `map` console command): the map now precaches its static prop and entity models.
- Fixed a menu crash (more than 20 UI image atlases) when several TF1 maps are installed: the map preview is no longer loaded in the lobby.
- Restored the skybox textures from Titanfall 1: the main sky is now 4096x4096 (was 512), the sky card and horizon foliage are 1024/512.
