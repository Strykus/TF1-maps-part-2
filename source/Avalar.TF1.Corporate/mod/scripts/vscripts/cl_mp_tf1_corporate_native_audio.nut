global function TF1Port_mp_tf1_corporate_NativeAudio_Init
global function TF1Port_mp_tf1_corporate_NativeAudio_Shutdown
struct
{
 array<var> sounds
 array<bool> playing
 bool stopped = false
}
file
void function TF1Port_mp_tf1_corporate_NativeAudio_Init()
{
 if (GetMapName() != "mp_tf1_corporate") return
 file.stopped = false
 thread TF1Port_mp_tf1_corporate_NativeAudio_Run()
}
void function TF1Port_mp_tf1_corporate_NativeAudio_Shutdown()
{
 file.stopped = true
 foreach (int i, var sound in file.sounds)
  if (file.playing[i]) StopSound(sound)
 file.sounds.clear()
 file.playing.clear()
}
void function TF1Port_mp_tf1_corporate_NativeAudio_Run()
{
 const int MAX_ACTIVE_SOUNDS = 32
 array<vector> positions = [Vector(1769.36,3483.03,-398.146),Vector(1931.97,-757.907,-836.631),Vector(4094.84,1465.76,-1008),Vector(1063.16,3498.09,-402.234),Vector(2224.88,3449.13,-387.359)]
 array<string> events = ["Coliseum_Emit_DomePanel_Hum","Coliseum_Emit_DomePanel_Hum","Coliseum_Emit_DomePanel_Hum","Coliseum_Emit_DomePanel_Hum","Coliseum_Emit_DomePanel_Hum"]
 array<float> radii = [1500.0,1250.0,1250.0,1500.0,1500.0]
 array<float> durations = [9.062828,4.335964,4.335964,9.062828,9.062828]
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
