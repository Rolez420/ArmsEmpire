extends Control
@onready var open_free_btn: Button = $OpenFree
@onready var open_rare_btn: Button = $OpenRare
@onready var info: Label = $Info
func _ready() -> void:
Game.connect("daily_freebies_changed", _on_freebies_changed)
_on_freebies_changed(Game.next_free_case_ts, Game.next_free_spin_ts)
open_free_btn.pressed.connect(func(): _open_case("common", true))
open_rare_btn.pressed.connect(func(): _open_case("rare", false))
func _on_freebies_changed(next_case_ts: int, _next_spin_ts: int) -> void:
open_free_btn.disabled = not Game.can_open_free_case()
var now := Time.get_unix_time_from_system()
var left := max(0, next_case_ts - now)
info.text = open_free_btn.disabled ? "Free case in: %sm" % int(left/60.0) : "Free case ready!"
func _open_case(case_key: String, free: bool) -> void:
var cfg := Game.economy["cases"].get(case_key)
if cfg == null: return
if not free:
var price := int(cfg.get("bc_price", 0))
if not Game.spend(0, price): return
else:
if not Game.can_open_free_case(): return
Game.mark_free_case_used()
var table := cfg["table"]
var total_w := 0
for row in table: total_w += int(row[-1])
var roll := Game.rng.randi_range(1, total_w)
var acc := 0
for row in table:
acc += int(row[-1])
if roll <= acc:
_grant_row(row); return
func _grant_row(row: Array) -> void:
var t := String(row[0])
match t:
"usd":
var minv := int(row[1]); var maxv := int(row[2])
Game.add_usd(Game.rng.randi_range(minv, maxv))
"boost":
Game.add_usd(1000) # плейсхолдер
_:
Game.add_bc(10)    # плейсхолдер
