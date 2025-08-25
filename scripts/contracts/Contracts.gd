extends Control
@onready var dialogue_box: RichTextLabel = $Dialogue
@onready var legal_btn: Button  = $HBox/SellLegalBtn
@onready var shadow_btn: Button = $HBox/SellShadowBtn
func _ready() -> void:
legal_btn.pressed.connect(func(): _sell("rifle", 100, true))
shadow_btn.pressed.connect(func(): _sell("rifle", 100, false))
_new_npc()
func _new_npc() -> void:
var prompt := "Ти чиновник від оборонного відомства. Запитай коротко про умови поставки автоматів."
dialogue_box.text = Game.llm_generate(prompt)
func _sell(prod: String, qty: int, legal: bool) -> void:
var p := Game.economy["products"].get(prod)
if p == null: return
var price := legal ? int(p["sell_legal"]) : int(p["sell_shadow"])
var revenue := price * qty
if Game.take_item(prod, qty):
Game.add_usd(revenue)
dialogue_box.text += "\n[Сделка] %s x%s → +$%s" % [prod, qty, String.num_int64(revenue)]
else:
dialogue_box.text += "\n[Помилка] Немає достатньо %s на складі." % prod
