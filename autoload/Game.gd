extends Node
class_name Game

signal money_changed(usd: int, bc: int)
signal daily_freebies_changed(next_case_ts: int, next_spin_ts: int)
signal event_occurred(event_data: Dictionary)

var usd: int = 5_000
var bc: int = 100
var rng := RandomNumberGenerator.new()

var next_free_case_ts: int = 0
var next_free_spin_ts: int = 0

var inventory := {}
var research := {}
var factories := []
var reputation := {"legal": 10, "shadow": 0}

var economy := {}

var llm_api_url := "http://127.0.0.1:5001/api/generate" # змінюєш на свій, коли буде

func _ready() -> void:
rng.randomize()
economy = load("res://data/economy.gd").get_economy()
_ensure_daily_timers()
emit_signal("money_changed", usd, bc)
emit_signal("daily_freebies_changed", next_free_case_ts, next_free_spin_ts)

func _ensure_daily_timers() -> void:
var now := Time.get_unix_time_from_system()
if next_free_case_ts <= now: next_free_case_ts = _next_midnight(now)
if next_free_spin_ts <= now: next_free_spin_ts = _next_midnight(now)

func _next_midnight(now_ts: int) -> int:
var dt := Time.get_datetime_dict_from_unix_time(now_ts)
dt.hour = 0; dt.minute = 0; dt.second = 0
var today_midnight := Time.get_unix_time_from_datetime_dict(dt)
return today_midnight + 24*3600

# Валюти
func add_usd(amount: int) -> void:
usd = max(0, usd + amount)
emit_signal("money_changed", usd, bc)
func add_bc(amount: int) -> void:
bc = max(0, bc + amount)
emit_signal("money_changed", usd, bc)
func can_spend(need_usd: int=0, need_bc: int=0) -> bool:
return usd >= need_usd and bc >= need_bc
func spend(need_usd: int=0, need_bc: int=0) -> bool:
if not can_spend(need_usd, need_bc): return false
usd -= need_usd; bc -= need_bc
emit_signal("money_changed", usd, bc)
return true

# Інвентар
func add_item(key: String, qty: int=1) -> void:
inventory[key] = (inventory.get(key, 0) + qty)
func take_item(key: String, qty: int) -> bool:
var have := inventory.get(key, 0)
if have < qty: return false
inventory[key] = have - qty
return true

# Щоденні безкоштовні
func can_open_free_case() -> bool:
return Time.get_unix_time_from_system() >= next_free_case_ts
func mark_free_case_used() -> void:
next_free_case_ts = _next_midnight(Time.get_unix_time_from_system())
emit_signal("daily_freebies_changed", next_free_case_ts, next_free_spin_ts)
func can_spin_free() -> bool:
return Time.get_unix_time_from_system() >= next_free_spin_ts
func mark_free_spin_used() -> void:
next_free_spin_ts = _next_midnight(Time.get_unix_time_from_system())
emit_signal("daily_freebies_changed", next_free_case_ts, next_free_spin_ts)

# Події
func push_event(evt: Dictionary) -> void:
emit_signal("event_occurred", evt)

# LLM (опційно)
func llm_generate(prompt: String, sys: String="You are a negotiation NPC.") -> String:
var http := HTTPRequest.new()
add_child(http)
var body := {"prompt": prompt, "system": sys, "max_tokens": 160, "temperature": 0.8}
var err = http.request(llm_api_url, [], HTTPClient.METHOD_POST, JSON.stringify(body))
if err != OK:
http.queue_free()
return "…(зв'язок із LLM недоступний)"
await http.request_completed
var res := http.get_body_as_string()
http.queue_free()
var parsed = {}
if res.length() > 0: parsed = JSON.parse_string(res)
return str(parsed.get("text", "…"))
