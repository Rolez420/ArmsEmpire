extends CanvasLayer

@onready var usd_label: Label = $TopBar/USDLabel
@onready var bc_label: Label = $TopBar/BCLabel
@onready var viewport_root: Node = $ViewportRoot

@onready var factory_btn: Button   = $NavBar/FactoryBtn
@onready var storage_btn: Button   = $NavBar/StorageBtn
@onready var contracts_btn: Button = $NavBar/ContractsBtn
@onready var rnd_btn: Button       = $NavBar/RnDBtn
@onready var ranking_btn: Button   = $NavBar/RankingBtn
@onready var cases_btn: Button     = $NavBar/CasesBtn
@onready var wheel_btn: Button     = $NavBar/WheelBtn

var current_scene: Node

func _ready() -> void:
Game.connect("money_changed", _on_money_changed)
_on_money_changed(Game.usd, Game.bc)

factory_btn.pressed.connect(func(): _open_scene("factory"))
storage_btn.pressed.connect(func(): _open_scene("storage"))
contracts_btn.pressed.connect(func(): _open_scene("contracts"))
rnd_btn.pressed.connect(func(): _open_scene("rnd"))
ranking_btn.pressed.connect(func(): _open_scene("ranking"))
cases_btn.pressed.connect(func(): _open_scene("cases"))
wheel_btn.pressed.connect(func(): _open_scene("wheel"))

_open_scene("factory")

func _on_money_changed(u, b) -> void:
usd_label.text = "$%s" % String.num_int64(u)
bc_label.text  = "BC %s" % String.num_int64(b)

func _open_scene(key: String) -> void:
if current_scene and current_scene.is_inside_tree():
current_scene.queue_free()
var path := {
"factory":"res://scenes/factory/Factory.tscn",
"storage":"res://scenes/storage/Storage.tscn",
"contracts":"res://scenes/contracts/Contracts.tscn",
"rnd":"res://scenes/rnd/RnD.tscn",
"ranking":"res://scenes/ranking/Ranking.tscn",
"cases":"res://scenes/cases/Cases.tscn",
"wheel":"res://scenes/wheel/Wheel.tscn"
}.get(key, "")
if path == "": return
current_scene = load(path).instantiate()
viewport_root.add_child(current_scene)
