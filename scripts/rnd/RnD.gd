extends Control
@onready var unlock_btn: Button = $UnlockRiflesBtn
func _ready() -> void:
unlock_btn.pressed.connect(func(): _unlock())
func _unlock() -> void:
if Game.spend(50_000, 0):
Game.research["rifle_unlock"] = true
