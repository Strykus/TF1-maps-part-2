global function TF1Evac_mp_tf1_smugglers_cove_Init
void function TF1Evac_mp_tf1_smugglers_cove_Init()
{
 if(GetMapName()!="mp_tf1_smugglers_cove")return
 if(IsFFAGame()||["ffa","tffa","lts","wlts","speedball","ttdm","fastball","chamber","hidden","sns","gg","inf","kr","hs"].contains(GAMETYPE))return
 AddCallback_EntitiesDidLoad(TF1Evac_mp_tf1_smugglers_cove_Nodes)
}
void function TF1Evac_mp_tf1_smugglers_cove_Nodes()
{
 entity anchor0=GetEnt("evac_point1")
 if(!IsValid(anchor0))
 {
  anchor0=CreateEntity("info_target")
  anchor0.SetOrigin(< 1080, -2104, 680 >)
  anchor0.SetAngles(< -0, -90, 0 >)
  anchor0.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor0)
  SetTargetName(anchor0,"evac_point1")
  anchor0.DisableHibernation()
 }
 anchor0.kv.target="scove_spec_evac_point1"
 entity anchor1=GetEnt("scove_spec_evac_point1")
 if(!IsValid(anchor1))
 {
  anchor1=CreateEntity("info_target")
  anchor1.SetOrigin(< 318.411407, -1090.354, 835.199768 >)
  anchor1.SetAngles(< 6.697716, -36.380295, 0 >)
  anchor1.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor1)
  SetTargetName(anchor1,"scove_spec_evac_point1")
  anchor1.DisableHibernation()
 }
 entity anchor2=GetEnt("evac_point2")
 if(!IsValid(anchor2))
 {
  anchor2=CreateEntity("info_target")
  anchor2.SetOrigin(< 2032, -560, 744 >)
  anchor2.SetAngles(< -0, 180, 0 >)
  anchor2.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor2)
  SetTargetName(anchor2,"evac_point2")
  anchor2.DisableHibernation()
 }
 anchor2.kv.target="scove_spec_evac_point2"
 entity anchor3=GetEnt("scove_spec_evac_point2")
 if(!IsValid(anchor3))
 {
  anchor3=CreateEntity("info_target")
  anchor3.SetOrigin(< 2998.47168, -1160.31262, 1072.09241 >)
  anchor3.SetAngles(< 11.041658, 151.812775, 0 >)
  anchor3.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor3)
  SetTargetName(anchor3,"scove_spec_evac_point2")
  anchor3.DisableHibernation()
 }
 entity anchor4=GetEnt("evac_point3")
 if(!IsValid(anchor4))
 {
  anchor4=CreateEntity("info_target")
  anchor4.SetOrigin(< -176, -56, 712 >)
  anchor4.SetAngles(< -0, -47.59, 0 >)
  anchor4.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor4)
  SetTargetName(anchor4,"evac_point3")
  anchor4.DisableHibernation()
 }
 anchor4.kv.target="scove_spec_evac_point3"
 entity anchor5=GetEnt("scove_spec_evac_point3")
 if(!IsValid(anchor5))
 {
  anchor5=CreateEntity("info_target")
  anchor5.SetOrigin(< 908.494202, 983.316162, 811.075989 >)
  anchor5.SetAngles(< 5.263328, 231.079742, 0 >)
  anchor5.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor5)
  SetTargetName(anchor5,"scove_spec_evac_point3")
  anchor5.DisableHibernation()
 }
 entity anchor6=GetEnt("evac_point4")
 if(!IsValid(anchor6))
 {
  anchor6=CreateEntity("info_target")
  anchor6.SetOrigin(< 536, 8, 776 >)
  anchor6.SetAngles(< -0, 180, 0 >)
  anchor6.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor6)
  SetTargetName(anchor6,"evac_point4")
  anchor6.DisableHibernation()
 }
 anchor6.kv.target="scove_spec_evac_point4"
 entity anchor7=GetEnt("scove_spec_evac_point4")
 if(!IsValid(anchor7))
 {
  anchor7=CreateEntity("info_target")
  anchor7.SetOrigin(< 1234.56409, 1257.41992, 1050.46362 >)
  anchor7.SetAngles(< 14.643608, 241.049469, 0 >)
  anchor7.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor7)
  SetTargetName(anchor7,"scove_spec_evac_point4")
  anchor7.DisableHibernation()
 }
 entity anchor8=GetEnt("evac_point5")
 if(!IsValid(anchor8))
 {
  anchor8=CreateEntity("info_target")
  anchor8.SetOrigin(< -2272, 904, 928 >)
  anchor8.SetAngles(< -0, 169.243, 0 >)
  anchor8.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor8)
  SetTargetName(anchor8,"evac_point5")
  anchor8.DisableHibernation()
 }
 anchor8.kv.target="scove_spec_evac_point5"
 entity anchor9=GetEnt("scove_spec_evac_point5")
 if(!IsValid(anchor9))
 {
  anchor9=CreateEntity("info_target")
  anchor9.SetOrigin(< -1814.78931, 2053.20508, 1076.51025 >)
  anchor9.SetAngles(< 3.727635, -95.771507, 0 >)
  anchor9.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor9)
  SetTargetName(anchor9,"scove_spec_evac_point5")
  anchor9.DisableHibernation()
 }
 entity anchor10=GetEnt("evac_point6")
 if(!IsValid(anchor10))
 {
  anchor10=CreateEntity("info_target")
  anchor10.SetOrigin(< 2208, 443, 744 >)
  anchor10.SetAngles(< -0, 180, 0 >)
  anchor10.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor10)
  SetTargetName(anchor10,"evac_point6")
  anchor10.DisableHibernation()
 }
 anchor10.kv.target="scove_spec_evac_point6"
 entity anchor11=GetEnt("scove_spec_evac_point6")
 if(!IsValid(anchor11))
 {
  anchor11=CreateEntity("info_target")
  anchor11.SetOrigin(< 2914.5852, 1452.23718, 915.377441 >)
  anchor11.SetAngles(< 1.560672, -118.929665, 0 >)
  anchor11.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor11)
  SetTargetName(anchor11,"scove_spec_evac_point6")
  anchor11.DisableHibernation()
 }
 entity anchor12=GetEnt("evac_point7")
 if(!IsValid(anchor12))
 {
  anchor12=CreateEntity("info_target")
  anchor12.SetOrigin(< 1976, 1367, 687 >)
  anchor12.SetAngles(< -0, 180, 0 >)
  anchor12.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor12)
  SetTargetName(anchor12,"evac_point7")
  anchor12.DisableHibernation()
 }
 anchor12.kv.target="scove_spec_evac_point7"
 entity anchor13=GetEnt("scove_spec_evac_point7")
 if(!IsValid(anchor13))
 {
  anchor13=CreateEntity("info_target")
  anchor13.SetOrigin(< 2438.31201, 2234.65356, 840.212646 >)
  anchor13.SetAngles(< 1.858571, -112.010323, 0 >)
  anchor13.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor13)
  SetTargetName(anchor13,"scove_spec_evac_point7")
  anchor13.DisableHibernation()
 }
 entity anchor14=GetEnt("evac_point8")
 if(!IsValid(anchor14))
 {
  anchor14=CreateEntity("info_target")
  anchor14.SetOrigin(< -876, 864, 624 >)
  anchor14.SetAngles(< -0, 180, 0 >)
  anchor14.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor14)
  SetTargetName(anchor14,"evac_point8")
  anchor14.DisableHibernation()
 }
 anchor14.kv.target="scove_spec_evac_point8"
 entity anchor15=GetEnt("scove_spec_evac_point8")
 if(!IsValid(anchor15))
 {
  anchor15=CreateEntity("info_target")
  anchor15.SetOrigin(< -126.282837, 1623.91528, 716.387573 >)
  anchor15.SetAngles(< -0.392171, -128.235718, 0 >)
  anchor15.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor15)
  SetTargetName(anchor15,"scove_spec_evac_point8")
  anchor15.DisableHibernation()
 }
 entity anchor16=GetEnt("evac_point9")
 if(!IsValid(anchor16))
 {
  anchor16=CreateEntity("info_target")
  anchor16.SetOrigin(< -1300, -312, 624 >)
  anchor16.SetAngles(< -0, 137.604, 0 >)
  anchor16.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor16)
  SetTargetName(anchor16,"evac_point9")
  anchor16.DisableHibernation()
 }
 anchor16.kv.target="scove_spec_evac_point9"
 entity anchor17=GetEnt("scove_spec_evac_point9")
 if(!IsValid(anchor17))
 {
  anchor17=CreateEntity("info_target")
  anchor17.SetOrigin(< -1460.42493, -1496.69324, 753.878418 >)
  anchor17.SetAngles(< -356.985596, 87.414734, 0 >)
  anchor17.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor17)
  SetTargetName(anchor17,"scove_spec_evac_point9")
  anchor17.DisableHibernation()
 }
 entity anchor18=GetEnt("intro_spacenode")
 if(!IsValid(anchor18))
 {
  anchor18=CreateEntity("info_target")
  anchor18.SetOrigin(< -344, 2728, -4852 >)
  anchor18.SetAngles(< -0, 90, 0 >)
  anchor18.kv.spawnflags=SF_INFOTARGET_ALWAYS_TRANSMIT_TO_CLIENT
  DispatchSpawn(anchor18)
  SetTargetName(anchor18,"intro_spacenode")
  anchor18.DisableHibernation()
 }
 AddEvacNode(GetEnt("evac_point1"))
 AddEvacNode(GetEnt("evac_point2"))
 AddEvacNode(GetEnt("evac_point3"))
 AddEvacNode(GetEnt("evac_point4"))
 AddEvacNode(GetEnt("evac_point5"))
 AddEvacNode(GetEnt("evac_point6"))
 AddEvacNode(GetEnt("evac_point7"))
 AddEvacNode(GetEnt("evac_point8"))
 AddEvacNode(GetEnt("evac_point9"))
 SetEvacSpaceNode(GetEnt("intro_spacenode"))
 print("TF1_EVAC_REGISTERED mp_tf1_smugglers_cove 9")
}
