# Spawn the complete selected item stack
scoreboard players set #spawned ket.loot 0
$execute store success score #spawned ket.loot run summon minecraft:item ~ ~0.2 ~ {Tags:["taha.loot_drop"],Item:$(item)}

# Remove the selected entry only after the item entity was created successfully
$execute if score #spawned ket.loot matches 1 run data remove storage minecraft:inventory Inventory[$(index)]

# Stop safely if spawning failed; the selected stack remains in inventory.
execute unless score #spawned ket.loot matches 1 run scoreboard players set #drops ket.loot 0
execute if score #spawned ket.loot matches 1 run scoreboard players remove #drops ket.loot 1

# Continue until the selected number of drops is reached
execute if score #drops ket.loot matches 1.. run function grave_ketket:loot/random/select_item