extends Control
@onready var pistol_btn: Button = $MakePistolBtn
@onready var rifle_btn: Button = $MakeRifleBtn
func _ready() -> void:
pistol_btn.pressed.connect(func(): _craft("pistol", 10))
rifle_btn.pressed.connect(func(): _craft("rifle", 5))
func _craft(prod: String, qty: int) -> void:
var p := Game.economy["products"].get(prod)
if p == null: return
var total_cost := int(p["cost"]) * qty
if Game.spend(total_cost, 0):
Game.add_item(prod, qty)
