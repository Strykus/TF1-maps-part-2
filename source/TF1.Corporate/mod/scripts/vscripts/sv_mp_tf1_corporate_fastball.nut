untyped
global function CorporateFastball_Init

void function CorporateFastball_Init()
{
    if ( GetMapName() != "mp_tf1_corporate" || GameRules_GetGameMode() != "fastball" )
        return

    FastballAddPanelSpawnsForLevel( GetMapName(), [
        < 1947.20813, -1340.83069, -708.256714 >, < 0, 267.548309, 0 >,
        < 1976.40784, 1493.71082, -847.96875 >, < 0, 91.1081238, 0 >,
        < 1535.89893, 2874.19214, -743.96875 >, < 0, 90.3589859, 0 >
    ] )
    FastballAddBuddySpawnForLevel(GetMapName(),TEAM_IMC,< 4929.18, -1960.07, -735.99 >,< -0, 174.33, 0 >)
    FastballAddBuddySpawnForLevel(GetMapName(),TEAM_MILITIA,< -2285.02, -381.104, -1479.95 >,< -0, 3.5186, 0 >)
    AddCallback_EntitiesDidLoad( CorporateFastball_CheckPanels )
}

void function CorporateFastball_CheckPanels()
{
    foreach ( entity panel in GetAllControlPanels() )
    {
        if ( "panelId" in panel.s )
            printt( "TF1_CORPORATE_FASTBALL_PANEL", panel.s.panelId, panel.GetOrigin(), panel.GetAngles() )
        else
            panel.Destroy()
    }
}
