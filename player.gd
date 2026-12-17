extends CharacterBody2D
var level_completed=false
const SPEED=200
const GRAVITY =980.0
const JUMP_VELOCITY =-450.0
var was_on_floor=true
var start_position:Vector2
func _physics_process(delta):
	if level_completed==true:
		return
	var direction=0
	if Input.is_action_pressed("rightmove"):
		direction=1
	if Input.is_action_pressed("leftmove"):
		direction=-1
	velocity.x=direction*SPEED
	if not is_on_floor():
		velocity.y=velocity.y+(GRAVITY*delta)
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY
		takeoff()
	if Input.is_action_just_released("jump") and velocity.y<0:
		velocity.y=velocity.y*0.5
	if position.y>600:
		position=Vector2(16,304)
	if position.x>1168:
		position=Vector2(16,304)
	if was_on_floor==false and is_on_floor()==true:
		landing()
	was_on_floor=is_on_floor()
	move_and_slide()
func landing():
	var tw=create_tween()
	tw.tween_property($Polygon2D,"scale",Vector2(1.2,0.5),0.08)
	tw.tween_property($Polygon2D,"scale",Vector2(1.0,1.0),0.12)
func takeoff():
	var tw=create_tween()
	tw.tween_property($Polygon2D,"scale",Vector2(0.5,1.5),0.08)
	tw.tween_property($Polygon2D,"scale",Vector2(1.0,1.0),0.12)

func _on_finish_body_entered(body: Node2D) -> void:
	if body == self:
		level_completed=true
		var label = get_tree().current_scene.get_node("CanvasLayer/CanvasLabel")
		var label1=get_tree().current_scene.get_node("CanvasLayer/Label")
		var label2=get_tree().current_scene.get_node("CanvasLayer/Label2")
		label.visible = true
		label1.visible=true
		label2.visible=true
		label.text = "LEVEL COMPLETED!"
		label1.text="Press R to restart"
		label2.text="Press esc to quit"
		label.show()
		label1.show()
		label2.show()
		label.position = Vector2(300, 200)
		label.size=Vector2(500, 100)
		label1.position=Vector2(520,300)
		label1.size=Vector2(750,100)
		label2.position=Vector2(520,400)
		label2.size=Vector2(750,100)
		
		
		label.z_index = 100
		get_tree().paused = true
func _input(event):
	if level_completed and event.is_action_pressed("restart"):
		get_tree().paused = false
		get_tree().reload_current_scene()
	if level_completed and event.is_action_pressed("quit"):
		get_tree().quit()
