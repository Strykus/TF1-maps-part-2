global function DemeterFastball_Init
void function DemeterFastball_Init()
{
 if(GetMapName()!="mp_tf1_o2" || GameRules_GetGameMode()!="fastball")return
 FastballAddPanelSpawnsForLevel(GetMapName(),[
  < -1363.918823,2452.821045,120.031250 >,< 0,235.362946,0 >,
  < -352,288,0 >,< 0,180,0 >,
  < 2345.208740,-914.706421,-15.968750 >,< 0,268.812592,0 >
 
 ])
 FastballAddBuddySpawnForLevel(GetMapName(),TEAM_IMC,< -2772.81, 3115.19, 89.9647 >,< -0, -41.284, 0 >)
 FastballAddBuddySpawnForLevel(GetMapName(),TEAM_MILITIA,< 1075.77, -3076.75, 25.9647 >,< -0, 176.165, 0 >)
}
