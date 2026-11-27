global function TF1Evac_mp_tf1_zone_18_Init
void function TF1Evac_mp_tf1_zone_18_Init()
{
 if(GetMapName()!="mp_tf1_zone_18")return
 if(["ffa", "tffa", "lts", "wlts", "speedball", "ttdm", "fastball", "chamber", "hidden", "sns", "gg", "inf", "kr", "hs"].contains(GAMETYPE))return
 ClassicMP_ForceDisableEpilogue(false)
 AddCallback_EntitiesDidLoad(TF1Evac_mp_tf1_zone_18_Nodes)
}
void function TF1Evac_mp_tf1_zone_18_Nodes()
{
 entity anchor0=GetEnt("escape_node1")
 if(!IsValid(anchor0))
 {
  anchor0=CreateEntity("info_target")
  anchor0.SetOrigin(< -68, -3528, 800 >)
  anchor0.SetAngles(< -0, -88.988, 0 >)
  anchor0.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor0)
  SetTargetName(anchor0,"escape_node1")
  anchor0.DisableHibernation()
 }
 anchor0.kv.target="spec_cam1"
 entity anchor1=GetEnt("spec_cam1")
 if(!IsValid(anchor1))
 {
  anchor1=CreateEntity("info_target")
  anchor1.SetOrigin(< 376, -4676, 1328 >)
  anchor1.SetAngles(< 20.0422, 125.917, 0.964521 >)
  anchor1.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor1)
  SetTargetName(anchor1,"spec_cam1")
  anchor1.DisableHibernation()
 }
 entity anchor2=GetEnt("escape_node2")
 if(!IsValid(anchor2))
 {
  anchor2=CreateEntity("info_target")
  anchor2.SetOrigin(< -2023, -1551, 798 >)
  anchor2.SetAngles(< -0, 1.012, 0 >)
  anchor2.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor2)
  SetTargetName(anchor2,"escape_node2")
  anchor2.DisableHibernation()
 }
 anchor2.kv.target="spec_cam2"
 entity anchor3=GetEnt("spec_cam2")
 if(!IsValid(anchor3))
 {
  anchor3=CreateEntity("info_target")
  anchor3.SetOrigin(< -2256, -364, 1296 >)
  anchor3.SetAngles(< 20.6717, -79.354, 1.15841 >)
  anchor3.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor3)
  SetTargetName(anchor3,"spec_cam2")
  anchor3.DisableHibernation()
 }
 entity anchor4=GetEnt("escape_node3")
 if(!IsValid(anchor4))
 {
  anchor4=CreateEntity("info_target")
  anchor4.SetOrigin(< 1550, -1201, 778 >)
  anchor4.SetAngles(< -0, -178.988, 0 >)
  anchor4.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor4)
  SetTargetName(anchor4,"escape_node3")
  anchor4.DisableHibernation()
 }
 anchor4.kv.target="spec_cam3"
 entity anchor5=GetEnt("spec_cam3")
 if(!IsValid(anchor5))
 {
  anchor5=CreateEntity("info_target")
  anchor5.SetOrigin(< 2352, -752, 1096 >)
  anchor5.SetAngles(< 21.9213, -148.148, -0.659778 >)
  anchor5.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor5)
  SetTargetName(anchor5,"spec_cam3")
  anchor5.DisableHibernation()
 }
 entity anchor6=GetEnt("intro_spacenode")
 if(!IsValid(anchor6))
 {
  anchor6=CreateEntity("info_target")
  anchor6.SetOrigin(< -336, 2728, -6860 >)
  anchor6.SetAngles(< -0, 90, 0 >)
  anchor6.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor6)
  SetTargetName(anchor6,"intro_spacenode")
  anchor6.DisableHibernation()
 }
 AddEvacNode(GetEnt("escape_node1"))
 AddEvacNode(GetEnt("escape_node2"))
 AddEvacNode(GetEnt("escape_node3"))
 SetEvacSpaceNode(GetEnt("intro_spacenode"))
 print("TF1_EVAC_REGISTERED mp_tf1_zone_18 3")
}
