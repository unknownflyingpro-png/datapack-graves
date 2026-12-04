scoreboard players set #best ket.loot -1
scoreboard players set #best_index ket.loot 0
scoreboard players set #index ket.loot 0

execute store result score #size ket.loot run data get storage minecraft:inventory Inventory

execute if score #size ket.loot matches 1.. run function grave_ketket:loot/valuable/scan_loop

execute if score #best ket.loot matches 0.. run function grave_ketket:loot/valuable/drop_best