execute store result storage minecraft:loot index int 1 run scoreboard players get #index ket.loot

function grave_ketket:loot/valuable/score_item with storage minecraft:loot

scoreboard players add #index ket.loot 1
execute if score #index ket.loot < #size ket.loot run function grave_ketket:loot/valuable/scan_loop