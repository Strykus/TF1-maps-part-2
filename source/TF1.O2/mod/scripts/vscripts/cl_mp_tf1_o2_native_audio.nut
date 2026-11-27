global function TF1Port_mp_tf1_o2_NativeAudio_Init
global function TF1Port_mp_tf1_o2_NativeAudio_Shutdown
struct
{
 array<var> sounds
 array<bool> playing
 bool stopped = false
}
file
void function TF1Port_mp_tf1_o2_NativeAudio_Init()
{
 if (GetMapName() != "mp_tf1_o2") return
 file.stopped = false
 thread TF1Port_mp_tf1_o2_NativeAudio_Run()
}
void function TF1Port_mp_tf1_o2_NativeAudio_Shutdown()
{
 file.stopped = true
 foreach (int i, var sound in file.sounds)
  if (file.playing[i]) StopSound(sound)
 file.sounds.clear()
 file.playing.clear()
}
void function TF1Port_mp_tf1_o2_NativeAudio_Run()
{
 const int MAX_ACTIVE_SOUNDS = 32
 array<vector> positions = [Vector(-1119.51,-1866.67,416.839),Vector(2255.47,-899.146,277.874),Vector(189.955,576.919,415.956),Vector(-1119.42,-1595.51,418.753),Vector(-887.682,-1755.95,419.441)]
 array<string> events = ["Coliseum_Emit_DomePanel_Hum","Coliseum_Emit_DomePanel_Hum","Coliseum_Emit_DomePanel_Hum","Coliseum_Emit_DomePanel_Hum","Coliseum_Emit_DomePanel_Hum"]
 array<float> radii = [700.0,700.0,700.0,700.0,700.0]
 array<float> durations = [8.612709,8.612709,8.612709,8.612709,8.612709]
 array<float> retryAfter
 int activeCount = 0
 foreach (vector position in positions)
 {
  file.sounds.append(null)
  file.playing.append(false)
  retryAfter.append(0.0)
 }
 printt("TF1_NATIVE_AUDIO_READY", GetMapName(), positions.len())
 while (!file.stopped)
 {
  entity player = GetLocalClientPlayer()
  bool active = IsValid(player) && IsAlive(player) && GetGameState() == eGameState.Playing
  foreach (int i, vector position in positions)
  {
   // Begin outside the authored radius so the native spatial curve can fade
   // in; use hysteresis and bounded retries for inaudible culled voices.
   bool wanted = active
   if (wanted) wanted = Distance(player.EyePosition(),position) < radii[i] + (file.playing[i] ? 2048.0 : 1024.0)
   if (!wanted && file.playing[i])
   {
    StopSound(file.sounds[i])
    file.playing[i] = false
   activeCount--
   }
   if (wanted && !file.playing[i] && activeCount < MAX_ACTIVE_SOUNDS && Time() >= retryAfter[i])
   {
    // Bound replicated long loops so a dense shoreline cannot exhaust the
    // net channel. The native spatial curve still handles distance fading.
    file.sounds[i] = EmitSoundAtPosition(player.GetTeam(), position, events[i])
    file.playing[i] = true
    activeCount++
    retryAfter[i] = Time() + durations[i]
    printt("TF1_NATIVE_AUDIO_START", i, events[i])
   }
  }
  wait 0.1
 }
}
