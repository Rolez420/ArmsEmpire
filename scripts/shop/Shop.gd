extends Control
@onready var buy_btn: Button = $BuyStarter
var packs := [
{"title":"Starter", "usd":0.99, "bc":100},
{"title":"Soldier", "usd":4.99, "bc":600},
{"title":"Captain", "usd":9.99, "bc":1300},
{"title":"General", "usd":24.99, "bc":3500},
{"title":"Marshal", "usd":49.99, "bc":7500},
{"title":"Supreme", "usd":99.99, "bc":16000}
]
func _ready() -> void:
buy_btn.pressed.connect(func(): grant_pack(0))
func grant_pack(idx: int) -> void:
Game.add_bc(int(packs[idx]["bc"]))
