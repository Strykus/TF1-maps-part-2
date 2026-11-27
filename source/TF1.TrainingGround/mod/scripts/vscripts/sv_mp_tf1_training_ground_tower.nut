global function TF1TrainingGroundTower_ServerPrecache
global function TF1TrainingGroundTower_ServerInit

void function TF1TrainingGroundTower_ServerPrecache()
{
	if ( GetMapName() != "mp_tf1_training_ground" )
		return
	foreach ( model in [
		$"models/tf1_training_ground/radar_a.mdl", $"models/tf1_training_ground/radar_b.mdl",
		$"models/tf1_training_ground/radar_c.mdl", $"models/tf1_training_ground/radar_d.mdl",
		$"models/tf1_training_ground/radar_e.mdl", $"models/tf1_training_ground/radar_f.mdl",
		$"models/tf1_training_ground/radar_g.mdl", $"models/tf1_training_ground/radar_h.mdl",
		$"models/tf1_training_ground/radar_i.mdl"
	] )
		PrecacheModel( model )
}

void function TF1TrainingGroundTower_ServerInit()
{
	if ( GetMapName() != "mp_tf1_training_ground" )
		return
	AddCallback_EntitiesDidLoad( TF1TrainingGroundTower_SetPose )
}

void function TF1TrainingGroundTower_SetPose()
{
	entity tower = GetEnt( "prop_tower" )
	if ( !IsValid( tower ) )
		throw "Training Ground tower entity missing"
	float duration = tower.GetSequenceDuration( "worker_base_whistle_tower_idle_new" )
	if ( duration <= 0.0 )
		throw "Training Ground tower idle sequence missing"
	tower.Anim_Play( "worker_base_whistle_tower_idle_new" )
	printt( "TF1_TRAINING_GROUND_TOWER_POSE", duration )
}
