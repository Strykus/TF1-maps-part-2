global function TF1Evac_mp_tf1_backwater_Init
void function TF1Evac_mp_tf1_backwater_Init()
{
 if(GetMapName()!="mp_tf1_backwater")return
 if(["ffa", "lts", "speedball", "ttdm"].contains(GAMETYPE))return
 ClassicMP_ForceDisableEpilogue(false)
 AddCallback_EntitiesDidLoad(TF1Evac_mp_tf1_backwater_Nodes)
}
void function TF1Evac_mp_tf1_backwater_Nodes()
{
 entity anchor0=GetEnt("escape_node1")
 if(!IsValid(anchor0))
 {
  anchor0=CreateEntity("info_target")
  anchor0.SetOrigin(< -542.815, -749.354, 336 >)
  anchor0.SetAngles(< -0, 86.6535, 0 >)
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
  anchor1.SetOrigin(< 1104.67, -996.678, 960 >)
  anchor1.SetAngles(< 17.5078, 168.009, -1.36552 >)
  anchor1.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor1)
  SetTargetName(anchor1,"spec_cam1")
  anchor1.DisableHibernation()
 }
 entity anchor2=GetEnt("escape_node2")
 if(!IsValid(anchor2))
 {
  anchor2=CreateEntity("info_target")
  anchor2.SetOrigin(< -343.482, -4550.54, 398 >)
  anchor2.SetAngles(< -0, -124.29, 0 >)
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
  anchor3.SetOrigin(< -1206.69, -3622.46, 926 >)
  anchor3.SetAngles(< 18.3095, -27.602, -0.130172 >)
  anchor3.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor3)
  SetTargetName(anchor3,"spec_cam2")
  anchor3.DisableHibernation()
 }
 entity anchor4=GetEnt("escape_node3")
 if(!IsValid(anchor4))
 {
  anchor4=CreateEntity("info_target")
  anchor4.SetOrigin(< 1386, 576, 1044 >)
  anchor4.SetAngles(< -0, 90, 0 >)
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
  anchor5.SetOrigin(< 1386, -1306, 1356 >)
  anchor5.SetAngles(< 10.6737, 91.6177, -0.35665 >)
  anchor5.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor5)
  SetTargetName(anchor5,"spec_cam3")
  anchor5.DisableHibernation()
 }
 entity anchor6=GetEnt("spacenode")
 if(!IsValid(anchor6))
 {
  anchor6=CreateEntity("info_target")
  anchor6.SetOrigin(< -1792, 3648, -5504 >)
  anchor6.SetAngles(< -0, 80.4541, 0 >)
  anchor6.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor6)
  SetTargetName(anchor6,"spacenode")
  anchor6.DisableHibernation()
 }
 AddEvacNode(GetEnt("escape_node1"))
 AddEvacNode(GetEnt("escape_node2"))
 AddEvacNode(GetEnt("escape_node3"))
 SetEvacSpaceNode(GetEnt("spacenode"))
 print("TF1_EVAC_REGISTERED mp_tf1_backwater 3")
}
