global function TF1Evac_mp_tf1_o2_Init
void function TF1Evac_mp_tf1_o2_Init()
{
 if(GetMapName()!="mp_tf1_o2")return
 if(["ffa", "lts", "speedball", "ttdm"].contains(GAMETYPE))return
 ClassicMP_ForceDisableEpilogue(false)
 AddCallback_EntitiesDidLoad(TF1Evac_mp_tf1_o2_Nodes)
}
void function TF1Evac_mp_tf1_o2_Nodes()
{
 entity anchor0=GetEnt("escape_node")
 if(!IsValid(anchor0))
 {
  anchor0=CreateEntity("info_target")
  anchor0.SetOrigin(< 1904, 2016, 192 >)
  anchor0.SetAngles(< -0, 90, 0 >)
  anchor0.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor0)
  SetTargetName(anchor0,"escape_node")
  anchor0.DisableHibernation()
 }
 anchor0.kv.target="spec_cam"
 entity anchor1=GetEnt("spec_cam")
 if(!IsValid(anchor1))
 {
  anchor1=CreateEntity("info_target")
  anchor1.SetOrigin(< 2544, 2544, 720 >)
  anchor1.SetAngles(< 16.3986, -140.698, -1.03247e-15 >)
  anchor1.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor1)
  SetTargetName(anchor1,"spec_cam")
  anchor1.DisableHibernation()
 }
 entity anchor2=GetEnt("escape_node1")
 if(!IsValid(anchor2))
 {
  anchor2=CreateEntity("info_target")
  anchor2.SetOrigin(< -1852.7, 2876.13, 296.001 >)
  anchor2.SetAngles(< -0, 113.281, 0 >)
  anchor2.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor2)
  SetTargetName(anchor2,"escape_node1")
  anchor2.DisableHibernation()
 }
 anchor2.kv.target="spec_cam1"
 entity anchor3=GetEnt("spec_cam1")
 if(!IsValid(anchor3))
 {
  anchor3=CreateEntity("info_target")
  anchor3.SetOrigin(< -1618.44, 4205.16, 857.553 >)
  anchor3.SetAngles(< 16.3986, -99.454, -1.03247e-15 >)
  anchor3.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor3)
  SetTargetName(anchor3,"spec_cam1")
  anchor3.DisableHibernation()
 }
 entity anchor4=GetEnt("escape_node2")
 if(!IsValid(anchor4))
 {
  anchor4=CreateEntity("info_target")
  anchor4.SetOrigin(< 2128, -1472, 368 >)
  anchor4.SetAngles(< -0, -90.473, 0 >)
  anchor4.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor4)
  SetTargetName(anchor4,"escape_node2")
  anchor4.DisableHibernation()
 }
 anchor4.kv.target="spec_cam2"
 entity anchor5=GetEnt("spec_cam2")
 if(!IsValid(anchor5))
 {
  anchor5=CreateEntity("info_target")
  anchor5.SetOrigin(< 2413.7, 145.37, 668.002 >)
  anchor5.SetAngles(< -0, -90.473, 0 >)
  anchor5.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor5)
  SetTargetName(anchor5,"spec_cam2")
  anchor5.DisableHibernation()
 }
 entity anchor6=GetEnt("evac_space_node")
 if(!IsValid(anchor6))
 {
  anchor6=CreateEntity("info_target")
  anchor6.SetOrigin(< -2304, -9728, -14500 >)
  anchor6.SetAngles(< -0, -82.606, 0 >)
  anchor6.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor6)
  SetTargetName(anchor6,"evac_space_node")
  anchor6.DisableHibernation()
 }
 AddEvacNode(GetEnt("escape_node"))
 AddEvacNode(GetEnt("escape_node1"))
 AddEvacNode(GetEnt("escape_node2"))
 SetEvacSpaceNode(GetEnt("evac_space_node"))
 print("TF1_EVAC_REGISTERED mp_tf1_o2 3")
}
