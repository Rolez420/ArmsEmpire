func get_economy() -> Dictionary:
return {
"products": {
"knife": {"cost": 20, "sell_legal": 50, "sell_shadow": 80, "risk": 1, "tier": 1},
"zip_gun": {"cost": 100, "sell_legal": 300, "sell_shadow": 600, "risk": 2, "tier": 1},
"pistol": {"cost": 200, "sell_legal": 500, "sell_shadow": 1000, "risk": 5, "tier": 2},
"revolver": {"cost": 400, "sell_legal": 1000, "sell_shadow": 2000, "risk": 7, "tier": 2},
"rifle": {"cost": 1000, "sell_legal": 3000, "sell_shadow": 7000, "risk": 12, "tier": 3},
"sniper": {"cost": 3000, "sell_legal": 7000, "sell_shadow": 15000, "risk": 15, "tier": 3},
"lmg": {"cost": 10000, "sell_legal": 25000, "sell_shadow": 50000, "risk": 20, "tier": 4},
"rpg": {"cost": 50000, "sell_legal": 120000, "sell_shadow": 250000, "risk": 30, "tier": 4},
"apc": {"cost": 500000, "sell_legal": 1500000, "sell_shadow": 3000000, "risk": 40, "tier": 4},
"tank": {"cost": 2000000, "sell_legal": 5000000, "sell_shadow": 10000000, "risk": 50, "tier": 5},
"uav": {"cost": 200000, "sell_legal": 700000, "sell_shadow": 1500000, "risk": 30, "tier": 5},
"heli": {"cost": 5000000, "sell_legal": 15000000, "sell_shadow": 30000000, "risk": 55, "tier": 5},
"missile": {"cost": 20000000, "sell_legal": 60000000, "sell_shadow": 120000000, "risk": 70, "tier": 6}
},
"upgrade_costs": {
"factory_lvl_2": 50_000,
"factory_lvl_3": 500_000,
"factory_lvl_4": 5_000_000,
"robotics": 2_000_000
},
"wheel": {
"rewards": [
{"type":"usd", "min":1000, "max":1000000, "weight": 45},
{"type":"bc",  "min":10,   "max":500,     "weight": 25},
{"type":"booster","key":"prod_speed_1h","weight":15},
{"type":"contract","key":"vip_unique","weight":10},
{"type":"pass","key":"golden_ticket","weight":5}
]
},
"cases": {
"common":   {"bc_price": 0,   "table":[["usd", 500, 2000, 60], ["mat","steel_pack",1,30], ["boost","speed_10m",1,10]]},
"rare":     {"bc_price": 200, "table":[["usd", 5000, 20000, 55], ["boost","speed_1h",1,30], ["skin","factory_skin_a",1,15]]},
"epic":     {"bc_price": 800, "table":[["usd", 50000, 200000, 40], ["boost","speed_6h",1,35], ["mgr","top_engineer",1,25]]},
"legendary":{"bc_price": 2400,"table":[["usd", 200000, 1000000, 35], ["tech","instant_rnd",1,40], ["unique","legend_item",1,25]]}
}
}
