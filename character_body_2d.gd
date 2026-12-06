extends CharacterBody2D

# إعدادات سرعة الحركة، قوة القفز، والجاذبية
const SPEED = 300.0
const JUMP_FORCE = -400.0
const GRAVITY = 1000.0


func _physics_process(delta: float) -> void:
	# 1. تطبيق الجاذبية عندما يكون اللاعب في الهواء
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	# 2. قراءة اتجاه الحركة (يعمل مع أزرار اللمس ui_left و ui_right تلقائياً)
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction != 0:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	

	# 4. تنفيذ القفز (يعمل مع زر اللمس ui_accept تلقائياً)
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_FORCE

	# حفظ حالة اللاعب قبل تحريكه لمعرفة هل كان في الهواء

	# 5. تحريك اللاعب الفعلي
	move_and_slide()
