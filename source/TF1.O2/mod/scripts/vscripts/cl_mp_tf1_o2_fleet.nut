global function DemeterFleet_Init
global function DemeterFleet_Shutdown

struct FleetGroup
{
    entity ship
    vector start
    vector angles
    vector travel
    float duration
}

struct
{
    array<FleetGroup> groups
    bool active = false
} file


void function DemeterFleet_Init()
{
    if ( GetMapName() != "mp_tf1_o2" || file.active )
        return
    file.active = true
    thread DemeterFleet_Run()
}

void function DemeterFleet_Run()
{
    while ( file.active && !IsValid( GetLocalClientPlayer() ) )
        WaitFrame()
    if ( !file.active )
        return

    // Full-detail formations from TF1 cl_mp_o2. Sideways travel is mirrored by faction.
    AddGroup( DEMETER_ANNAPOLIS_FLEETSCALE_1000X, <12027, 4581, -12643>, 32.124, -40.0, 240.0 )
    AddGroup( DEMETER_CAPITAL_SHIP_ARGO_1000X, <11903, 4722, -12640>, 31.8164, 40.0, 240.0 )
    AddGroup( DEMETER_REDEYE_SPACE_CLUSTERA1000X, <12043, 4592, -12636>, 29.1357, -40.0, 276.0 )
    AddGroup( DEMETER_REDEYE_SPACE_CLUSTERB1000X, <12071, 4617, -12664>, 29.1357, -40.0, 276.0 )
    AddGroup( DEMETER_REDEYE_SPACE_CLUSTERC1000X, <11994, 4569, -12665>, 29.1357, -40.0, 276.0 )
    AddGroup( DEMETER_BIRMINGHAM_SPACE_CLUSTERA1000X, <12029, 4562, -12580>, 29.1357, -40.0, 204.0 )
    AddGroup( DEMETER_BIRMINGHAM_SPACE_CLUSTERA1000X, <11959, 4536, -12618>, 29.1357, -40.0, 204.0 )
    AddGroup( DEMETER_BIRMINGHAM_SPACE_CLUSTERA1000X, <11956, 4535, -12659>, 29.1357, -40.0, 204.0 )
    AddGroup( DEMETER_IMC_CARRIER_SPACE_CLUSTERA_1000X, <11952, 4731, -12651>, 31.8164, 40.0, 276.0 )
    AddGroup( DEMETER_IMC_CARRIER_SPACE_CLUSTERB_1000X, <11997, 4761, -12661>, 31.8164, 40.0, 276.0 )
    AddGroup( DEMETER_IMC_CARRIER_SPACE_CLUSTERC_1000X, <11837, 4747, -12604>, 31.8164, 40.0, 276.0 )
    AddGroup( DEMETER_SHIP_WALLACE_CLUSTERA_1000X, <11921, 4782, -12657>, 31.8164, 40.0, 204.0 )
    AddGroup( DEMETER_SHIP_WALLACE_CLUSTERB_1000X, <11890, 4719, -12579>, 31.8164, 40.0, 204.0 )
    AddGroup( DEMETER_SHIP_WALLACE_CLUSTERC_1000X, <11857, 4697, -12671>, 31.8164, 40.0, 204.0 )
    AddGroup( DEMETER_REDEYE_SPACE_CLUSTERA1000X, <12015, 4572, -12665>, 29.1357, -40.0, 276.0 )
    AddGroup( DEMETER_REDEYE_SPACE_CLUSTERC1000X, <11945, 4552, -12628>, 29.1357, -40.0, 276.0 )
    AddGroup( DEMETER_BIRMINGHAM_SPACE_CLUSTERA1000X, <12070, 4614, -12650>, 29.1357, -40.0, 204.0 )
    AddGroup( DEMETER_IMC_CARRIER_SPACE_CLUSTERA_1000X, <11872, 4683, -12668>, 31.8164, 40.0, 276.0 )
    AddGroup( DEMETER_IMC_CARRIER_SPACE_CLUSTERC_1000X, <11880, 4755, -12668>, 31.8164, 40.0, 276.0 )
    AddGroup( DEMETER_SHIP_WALLACE_CLUSTERB_1000X, <11862, 4712, -12621>, 31.8164, 40.0, 204.0 )

    while ( file.active )
    {
        float elapsed = max( 0.0, Time() )
        foreach ( group in file.groups )
        {
            // Match the original move, with deceleration over the last 75 percent.
            float t = min( 1.0, elapsed / group.duration )
            float remaining = 1.0 - t
            float distance = t < 0.25 ? t / 0.625 : 1.0 - remaining * remaining / 0.9375
            group.ship.SetOrigin( group.start + group.travel * distance )
            group.ship.SetAngles( group.angles + <0, 0, 1> * (2.5 - 2.5 * cos( elapsed * 0.31415927 )) )
        }
        wait 0.05
    }
}

void function AddGroup( asset model, vector origin, float yaw, float side, float duration )
{
    vector angles = <0, 0, 0>
    angles.y = yaw
    FleetGroup group
    group.ship = CreateClientSidePropDynamic( origin, angles, model )
    group.ship.EnableRenderAlways()
    group.start = origin
    group.angles = angles
    group.travel = AnglesToForward( angles ) * 350.0 + AnglesToRight( angles ) * side + <0, 0, -60>
    group.duration = duration
    file.groups.append( group )
}

void function DemeterFleet_Shutdown()
{
    file.active = false
    foreach ( group in file.groups )
        if ( IsValid( group.ship ) )
            group.ship.Destroy()
    file.groups.clear()
}
