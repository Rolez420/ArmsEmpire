extends Control
@onready var score_label: Label = $ScoreLabel
var local_score := 0
func _process(_d: float) -> void:
local_score = Game.usd + Game.bc * 100
score_label.text = "Local Score: %s" % String.num_int64(local_score)
