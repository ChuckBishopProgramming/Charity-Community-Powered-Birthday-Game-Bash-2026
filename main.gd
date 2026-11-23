extends Node
@export var mob_scene: PackedScene
@export var guest_scene: PackedScene
var score

# Called when the node enters the scene tree for the first time.
func _ready():
	#new_game()
	pass	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func game_over():
	$ScoreTimer.stop()
	$MobTimer.stop()
	$GuestTimer.stop()
	$HUD.show_game_over()
	$Music.stop()
	$DeathSound.play()
	$FruitPunch.hide()
	$Cake.hide()
	$FruitPunch.hide()
	$PartyHat.hide()
	$Blower.hide()
	$AzureLavaLamp.hide()
	
func new_game():
	score = 0
	$Player.start($StartPosition.position)
	$StartTimer.start()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready For Guests")
	get_tree().call_group("mobs", "queue_free")
	get_tree().call_group("guests", "queue_free")
	$Music.play()
	
	$Cake.show()
	$FruitPunch.show()
	$PartyHat.show()
	$Blower.show()
	$AzureLavaLamp.show()
	
	#toggle visible table (starts invis)
	
func _on_score_timer_timeout():
	score += 1
	$HUD.update_score(score)

func _on_start_timer_timeout():
	$MobTimer.start()
	$ScoreTimer.start()
	$GuestTimer.start()

func _on_mob_timer_timeout():
	# Create a new instance of the Mob scene.
	var mob = mob_scene.instantiate()

	# Choose a random location on Path2D.
	var mob_spawn_location = $MobPath/MobSpawnLocation
	mob_spawn_location.progress_ratio = randf()

	# Set the mob's position to the random location.
	mob.position = mob_spawn_location.position

	# Set the mob's direction perpendicular to the path direction.
	var mobDirection = mob_spawn_location.rotation + PI / 2	

	# Add some randomness to the direction.
	mobDirection += randf_range(-PI / 4, PI / 4)
	mob.rotation = mobDirection

	# Choose the velocity for the mob.
	var mobVelocity = Vector2(randf_range(150.0, 250.0), 0.0)
	mob.linear_velocity = mobVelocity.rotated(mobDirection)

	# Spawn the mob by adding it to the Main scene.
	add_child(mob)

func _on_guest_timer_timeout():
	var guest = guest_scene.instantiate()
		
	var guest_spawn_location = $GuestPath/GuestSpawnLocation
	guest_spawn_location.progress_ratio = randf()
		
	guest.position = guest_spawn_location.position
			
	add_child(guest)
		
	#when hunger timer reaches 0, display the snack animation
