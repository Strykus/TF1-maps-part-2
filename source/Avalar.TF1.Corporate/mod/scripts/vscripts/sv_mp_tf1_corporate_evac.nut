global function TF1Evac_mp_tf1_corporate_Init
void function TF1Evac_mp_tf1_corporate_Init()
{
 if(GetMapName()!="mp_tf1_corporate")return
 if(["ffa", "lts", "speedball", "ttdm"].contains(GAMETYPE))return
 ClassicMP_ForceDisableEpilogue(false)
 AddCallback_EntitiesDidLoad(TF1Evac_mp_tf1_corporate_Nodes)
}
void function TF1Evac_mp_tf1_corporate_Nodes()
{
 entity anchor0=GetEnt("evacLabs1")
 if(!IsValid(anchor0))
 {
  anchor0=CreateEntity("info_target")
  anchor0.SetOrigin(< 2533.78, -1930.7, -462.351 >)
  anchor0.SetAngles(< -0, 180, 0 >)
  anchor0.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor0)
  SetTargetName(anchor0,"evacLabs1")
  anchor0.DisableHibernation()
 }
 anchor0.kv.target="tf1_evac_spec_1"
 entity anchor1=GetEnt("tf1_evac_spec_1")
 if(!IsValid(anchor1))
 {
  anchor1=CreateEntity("info_target")
  anchor1.SetOrigin(< 3045.78, -1930.7, -206.351 >)
  anchor1.SetAngles(< 26.5650512, 180, 0 >)
  anchor1.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor1)
  SetTargetName(anchor1,"tf1_evac_spec_1")
  anchor1.DisableHibernation()
 }
 entity anchor2=GetEnt("evacAssemblyRoof")
 if(!IsValid(anchor2))
 {
  anchor2=CreateEntity("info_target")
  anchor2.SetOrigin(< 862, 3088, -96 >)
  anchor2.SetAngles(< -0, 180, 0 >)
  anchor2.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor2)
  SetTargetName(anchor2,"evacAssemblyRoof")
  anchor2.DisableHibernation()
 }
 anchor2.kv.target="tf1_evac_spec_2"
 entity anchor3=GetEnt("tf1_evac_spec_2")
 if(!IsValid(anchor3))
 {
  anchor3=CreateEntity("info_target")
  anchor3.SetOrigin(< 1374, 3088, 160 >)
  anchor3.SetAngles(< 26.5650512, 180, 0 >)
  anchor3.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor3)
  SetTargetName(anchor3,"tf1_evac_spec_2")
  anchor3.DisableHibernation()
 }
 entity anchor4=GetEnt("evacOffice")
 if(!IsValid(anchor4))
 {
  anchor4=CreateEntity("info_target")
  anchor4.SetOrigin(< -508.847, -1535.56, -669.998 >)
  anchor4.SetAngles(< -0, -155.175, 0 >)
  anchor4.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor4)
  SetTargetName(anchor4,"evacOffice")
  anchor4.DisableHibernation()
 }
 anchor4.kv.target="tf1_evac_spec_3"
 entity anchor5=GetEnt("tf1_evac_spec_3")
 if(!IsValid(anchor5))
 {
  anchor5=CreateEntity("info_target")
  anchor5.SetOrigin(< -44.1586817, -1320.59775, -413.998 >)
  anchor5.SetAngles(< 26.5650512, -155.175, 0 >)
  anchor5.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor5)
  SetTargetName(anchor5,"tf1_evac_spec_3")
  anchor5.DisableHibernation()
 }
 entity anchor6=GetEnt("evacCafe")
 if(!IsValid(anchor6))
 {
  anchor6=CreateEntity("info_target")
  anchor6.SetOrigin(< -219.858, 2157.69, -605.833 >)
  anchor6.SetAngles(< -0, -58.804, 0 >)
  anchor6.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor6)
  SetTargetName(anchor6,"evacCafe")
  anchor6.DisableHibernation()
 }
 anchor6.kv.target="tf1_evac_spec_4"
 entity anchor7=GetEnt("tf1_evac_spec_4")
 if(!IsValid(anchor7))
 {
  anchor7=CreateEntity("info_target")
  anchor7.SetOrigin(< -485.057254, 2595.65502, -349.833 >)
  anchor7.SetAngles(< 26.5650512, -58.804, 0 >)
  anchor7.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor7)
  SetTargetName(anchor7,"tf1_evac_spec_4")
  anchor7.DisableHibernation()
 }
 entity anchor8=GetEnt("evacLabs")
 if(!IsValid(anchor8))
 {
  anchor8=CreateEntity("info_target")
  anchor8.SetOrigin(< 2245.05, -1895.42, -478.352 >)
  anchor8.SetAngles(< -0, 180, 0 >)
  anchor8.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor8)
  SetTargetName(anchor8,"evacLabs")
  anchor8.DisableHibernation()
 }
 anchor8.kv.target="tf1_evac_spec_5"
 entity anchor9=GetEnt("tf1_evac_spec_5")
 if(!IsValid(anchor9))
 {
  anchor9=CreateEntity("info_target")
  anchor9.SetOrigin(< 2757.05, -1895.42, -222.352 >)
  anchor9.SetAngles(< 26.5650512, 180, 0 >)
  anchor9.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor9)
  SetTargetName(anchor9,"tf1_evac_spec_5")
  anchor9.DisableHibernation()
 }
 entity anchor10=GetEnt("evacOffice2")
 if(!IsValid(anchor10))
 {
  anchor10=CreateEntity("info_target")
  anchor10.SetOrigin(< 1665.61, 2443.98, -703.039 >)
  anchor10.SetAngles(< -0, 92.4967, 0 >)
  anchor10.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor10)
  SetTargetName(anchor10,"evacOffice2")
  anchor10.DisableHibernation()
 }
 anchor10.kv.target="tf1_evac_spec_6"
 entity anchor11=GetEnt("tf1_evac_spec_6")
 if(!IsValid(anchor11))
 {
  anchor11=CreateEntity("info_target")
  anchor11.SetOrigin(< 1687.91367, 1932.46603, -447.039 >)
  anchor11.SetAngles(< 26.5650512, 92.4967, 0 >)
  anchor11.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor11)
  SetTargetName(anchor11,"tf1_evac_spec_6")
  anchor11.DisableHibernation()
 }
 entity anchor12=GetEnt("evacSkybridge")
 if(!IsValid(anchor12))
 {
  anchor12=CreateEntity("info_target")
  anchor12.SetOrigin(< 2133.52, -973.03, -574.729 >)
  anchor12.SetAngles(< -0, 90, 0 >)
  anchor12.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor12)
  SetTargetName(anchor12,"evacSkybridge")
  anchor12.DisableHibernation()
 }
 anchor12.kv.target="tf1_evac_spec_7"
 entity anchor13=GetEnt("tf1_evac_spec_7")
 if(!IsValid(anchor13))
 {
  anchor13=CreateEntity("info_target")
  anchor13.SetOrigin(< 2133.52, -1485.03, -318.729 >)
  anchor13.SetAngles(< 26.5650512, 90, 0 >)
  anchor13.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor13)
  SetTargetName(anchor13,"tf1_evac_spec_7")
  anchor13.DisableHibernation()
 }
 entity anchor14=GetEnt("intro_spacenode")
 if(!IsValid(anchor14))
 {
  anchor14=CreateEntity("info_target")
  anchor14.SetOrigin(< 2856, -4352, -8468 >)
  anchor14.SetAngles(< -5, 69, 3.06941e-16 >)
  anchor14.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor14)
  SetTargetName(anchor14,"intro_spacenode")
  anchor14.DisableHibernation()
 }
 AddEvacNode(GetEnt("evacLabs1"))
 AddEvacNode(GetEnt("evacAssemblyRoof"))
 AddEvacNode(GetEnt("evacOffice"))
 AddEvacNode(GetEnt("evacCafe"))
 AddEvacNode(GetEnt("evacLabs"))
 AddEvacNode(GetEnt("evacOffice2"))
 AddEvacNode(GetEnt("evacSkybridge"))
 SetEvacSpaceNode(GetEnt("intro_spacenode"))
 print("TF1_EVAC_REGISTERED mp_tf1_corporate 7")
}
