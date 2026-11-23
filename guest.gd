extends RigidBody2D

@export var hungry = true

# Called when the node enters the scene tree for the first time.
func _ready():
	var guest_types = Array($AnimatedSprite2D.sprite_frames.get_animation_names())
	$AnimatedSprite2D.animation = guest_types.pick_random()
	if hungry == true:
		$AnimatedSprite2D.play()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float):
		pass

func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
	
func _on_body_entered(body: Node2D):
					
					
		if $player.FruitPunch.visible():
			$GuestFruitPunch.Show()			
		if body.name == "PlayerCake":
			hungry = false
		elif body.name == "PlayerFruitPunch":
			hungry = false
		elif body.name == "Player":
			$GuestHat.show()
