global function CorporateTubeGlass_Init

void function CorporateTubeGlass_Init()
{
    if ( GetMapName() != "mp_tf1_corporate" )
        return

    thread CorporateTubeGlass_Create()
}

void function CorporateTubeGlass_Create()
{
    while ( !IsValid( GetLocalClientPlayer() ) )
        WaitFrame()

    asset glass = $"models/tf1_dd25dbe6/2c5ffa1c194dcdd514926085.mdl"
    PrecacheModel( glass )
    CorporateTubeGlass_Section( < 2736, 3608, -384 >, < -0, -90, 0 >, glass )
    CorporateTubeGlass_Section( < 432, 3608, -384 >, < -0, -90, 0 >, glass )
    CorporateTubeGlass_Section( < 1968, 3608, -384 >, < -0, -90, 0 >, glass )
    CorporateTubeGlass_Section( < 1584, 3608, -384 >, < -0, -90, 0 >, glass )
    CorporateTubeGlass_Section( < 1200, 3608, -384 >, < -0, -90, 0 >, glass )
    CorporateTubeGlass_Section( < 48, 3608, -384 >, < -0, -90, 0 >, glass )
    CorporateTubeGlass_Section( < 3120, 3608, -384 >, < -0, -90, 0 >, glass )
    CorporateTubeGlass_Section( < -336, 3608, -384 >, < -0, -90, 0 >, glass )
    CorporateTubeGlass_Section( < -1256, 0, -768 >, < -0, 0, 0 >, glass )
    CorporateTubeGlass_Section( < -1256, -384, -768 >, < -0, 0, 0 >, glass )
    CorporateTubeGlass_Section( < -1256, 768, -768 >, < -0, 0, 0 >, glass )
    CorporateTubeGlass_Section( < -1256, -1152, -768 >, < -0, 0, 0 >, glass )
}

void function CorporateTubeGlass_Section(vector origin, vector angles, asset glass)
{
    entity section = CreateClientSidePropDynamic(origin, angles, glass)
    section.EnableRenderAlways()
    section.SetFadeDistance(36000)
}
