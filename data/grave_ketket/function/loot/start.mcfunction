# Reset selection scores
scoreboard players set #mode ket.loot 0
scoreboard players set #size ket.loot 0
scoreboard players set #drops ket.loot 0
scoreboard players set #index ket.loot 0
scoreboard players set #best ket.loot -1
scoreboard players set #best_index ket.loot 0
scoreboard players set #better ket.loot 0
scoreboard players set #value ket.loot 0
scoreboard players set #count ket.loot 0
scoreboard players set #spawned ket.loot 0
data modify storage minecraft:loot candidate set value {}
data modify storage minecraft:loot selected set value {}

# Count occupied inventory stacks
execute store result score #size ket.loot run data get storage minecraft:inventory Inventory

# Randomly choose one of two modes
execute store result score #mode ket.loot run random value 1..2

# Mode 1: highest-value item
execute if score #mode ket.loot matches 1 run function grave_ketket:loot/valuable/scan

# Mode 2: random drops
execute if score #mode ket.loot matches 2 run function grave_ketket:loot/random/select_count