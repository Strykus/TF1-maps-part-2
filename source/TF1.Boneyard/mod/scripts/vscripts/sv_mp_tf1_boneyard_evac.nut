global function TF1Evac_mp_tf1_boneyard_Init
void function TF1Evac_mp_tf1_boneyard_Init()
{
 if(GetMapName()!="mp_tf1_boneyard")return
 if(["ffa", "lts", "speedball", "ttdm"].contains(GAMETYPE))return
 ClassicMP_ForceDisableEpilogue(false)
 AddCallback_EntitiesDidLoad(TF1Evac_mp_tf1_boneyard_Nodes)
}
void function TF1Evac_mp_tf1_boneyard_Nodes()
{
 entity anchor0=GetEnt("evac_location1")
 if(!IsValid(anchor0))
 {
  anchor0=CreateEntity("info_target")
  anchor0.SetOrigin(< -581.598, 121.743, 456.983 >)
  anchor0.SetAngles(< -0, -170.376, 0 >)
  anchor0.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor0)
  SetTargetName(anchor0,"evac_location1")
  anchor0.DisableHibernation()
 }
 anchor0.kv.target="spec_cam1"
 entity anchor1=GetEnt("spec_cam1")
 if(!IsValid(anchor1))
 {
  anchor1=CreateEntity("info_target")
  anchor1.SetOrigin(< -1765.6, 1209.74, 584.983 >)
  anchor1.SetAngles(< 5.38317, -16.911, -3.30597e-16 >)
  anchor1.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor1)
  SetTargetName(anchor1,"spec_cam1")
  anchor1.DisableHibernation()
 }
 entity anchor2=GetEnt("evac_location2")
 if(!IsValid(anchor2))
 {
  anchor2=CreateEntity("info_target")
  anchor2.SetOrigin(< -4013, -2963, 501 >)
  anchor2.SetAngles(< -0, -78, 0 >)
  anchor2.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor2)
  SetTargetName(anchor2,"evac_location2")
  anchor2.DisableHibernation()
 }
 anchor2.kv.target="spec_cam2"
 entity anchor3=GetEnt("spec_cam2")
 if(!IsValid(anchor3))
 {
  anchor3=CreateEntity("info_target")
  anchor3.SetOrigin(< -2853.6, -1974.26, 616.98 >)
  anchor3.SetAngles(< 8.7032, -141.524, -5.37054e-16 >)
  anchor3.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor3)
  SetTargetName(anchor3,"spec_cam2")
  anchor3.DisableHibernation()
 }
 entity anchor4=GetEnt("evac_location3")
 if(!IsValid(anchor4))
 {
  anchor4=CreateEntity("info_target")
  anchor4.SetOrigin(< 2075, 1961, 967 >)
  anchor4.SetAngles(< -0, 50, 0 >)
  anchor4.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor4)
  SetTargetName(anchor4,"evac_location3")
  anchor4.DisableHibernation()
 }
 anchor4.kv.target="spec_cam3"
 entity anchor5=GetEnt("spec_cam3")
 if(!IsValid(anchor5))
 {
  anchor5=CreateEntity("info_target")
  anchor5.SetOrigin(< 2778.4, 873.74, 1096.98 >)
  anchor5.SetAngles(< 5.38317, 143.328, -3.30597e-16 >)
  anchor5.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor5)
  SetTargetName(anchor5,"spec_cam3")
  anchor5.DisableHibernation()
 }
 entity anchor6=GetEnt("evac_location4")
 if(!IsValid(anchor6))
 {
  anchor6=CreateEntity("info_target")
  anchor6.SetOrigin(< -2337, 110, 340 >)
  anchor6.SetAngles(< -0, 55, 0 >)
  anchor6.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor6)
  SetTargetName(anchor6,"evac_location4")
  anchor6.DisableHibernation()
 }
 anchor6.kv.target="spec_cam4"
 entity anchor7=GetEnt("spec_cam4")
 if(!IsValid(anchor7))
 {
  anchor7=CreateEntity("info_target")
  anchor7.SetOrigin(< -3422.26, 933.6, 528.983 >)
  anchor7.SetAngles(< 5.38317, -42.576, -3.30597e-16 >)
  anchor7.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor7)
  SetTargetName(anchor7,"spec_cam4")
  anchor7.DisableHibernation()
 }
 entity anchor8=GetEnt("evac_location5")
 if(!IsValid(anchor8))
 {
  anchor8=CreateEntity("info_target")
  anchor8.SetOrigin(< -641, -724, 500 >)
  anchor8.SetAngles(< -0, 135, 0 >)
  anchor8.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor8)
  SetTargetName(anchor8,"evac_location5")
  anchor8.DisableHibernation()
 }
 anchor8.kv.target="spec_cam5"
 entity anchor9=GetEnt("spec_cam5")
 if(!IsValid(anchor9))
 {
  anchor9=CreateEntity("info_target")
  anchor9.SetOrigin(< -782.26, -2794.4, 704.983 >)
  anchor9.SetAngles(< 5.28078, 89.9767, -2.18888 >)
  anchor9.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor9)
  SetTargetName(anchor9,"spec_cam5")
  anchor9.DisableHibernation()
 }
 entity anchor10=GetEnt("end_spacenode")
 if(!IsValid(anchor10))
 {
  anchor10=CreateEntity("info_target")
  anchor10.SetOrigin(< -7792.3, -3792, -11774.7 >)
  anchor10.SetAngles(< -0, 68, 0 >)
  anchor10.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor10)
  SetTargetName(anchor10,"end_spacenode")
  anchor10.DisableHibernation()
 }
 AddEvacNode(GetEnt("evac_location1"))
 AddEvacNode(GetEnt("evac_location2"))
 AddEvacNode(GetEnt("evac_location3"))
 AddEvacNode(GetEnt("evac_location4"))
 AddEvacNode(GetEnt("evac_location5"))
 SetEvacSpaceNode(GetEnt("end_spacenode"))
 print("TF1_EVAC_REGISTERED mp_tf1_boneyard 5")
}
