extends Control
@onready var list: RichTextLabel = $List
func _process(_d: float) -> void:
var lines := []
for k in Game.inventory.keys():
lines.append("%s x%s" % [k, Game.inventory[k]])
list.text = lines.join("\n")
