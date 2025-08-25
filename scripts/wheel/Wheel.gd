extends Control
@onready var free_spin_btn: Button = $FreeSpin
@onready var spin_bc_btn: Button = $SpinBC
@onready var status: Label = $Status
const SPIN_BC_COST := 50
func _ready() -> void:
Game.connect("daily_freebies_changed", _on_free_changed)
_on_free_changed(Game.next_free_case_ts, Game.next_free_spin_ts)
free_spin_btn.pressed.connect(func(): _spin_free())
spin_bc_btn.pressed.connect(func(): _spin_paid())
func _on_free_changed(_c: int, _s: int) -> void:
free_spin_btn.disabled = not Game.can_spin_free()
status.text = free_spin_btn.disabled ? "Free spin: not ready" : "Free spin: ready!"
func _spin_free() -> void:
if not Game.can_spin_free(): return
_do_spin()
Game.mark_free_spin_used()
func _spin_paid() -> void:
if Game.spend(0, SPIN_BC_COST):
_do_spin()
func _do_spin() -> void:
var config := Game.economy["wheel"]["rewards"]
var total := 0
for r in config: total += int(r["weight"])
var roll := Game.rng.randi_range(1, total)
var acc := 0
for r in config:
acc += int(r["weight"])
if roll <= acc:
_grant_spin_reward(r); return
func _grant_spin_reward(r: Dictionary) -> void:
match String(r["type"]):
"usd":
Game.add_usd(Game.rng.randi_range(int(r["min"]), int(r["max"])))
"bc":
Game.add_bc(Game.rng.randi_range(int(r["min"]), int(r["max"])))
"booster":
Game.add_usd(2_000) # плейсхолдер
"contract":
Game.add_usd(10_000) # плейсхолдер
"pass":
Game.add_usd(25_000) # плейсхолдер
