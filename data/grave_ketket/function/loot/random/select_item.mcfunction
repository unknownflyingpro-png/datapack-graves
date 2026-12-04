# Recalculate inventory size
execute store result score #size ket.loot run data get storage minecraft:inventory Inventory

# Stop if no items remain
execute unless score #size ket.loot matches 1.. run return fail

# Generate random number and convert it to a valid list index
execute store result score #index ket.loot run random value 0..2147483645
scoreboard players operation #index ket.loot %= #size ket.loot

# Store index for the macro
execute store result storage minecraft:loot index int 1 run scoreboard players get #index ket.loot

# Prepare selected stack
function grave_ketket:loot/random/prepare_item with storage minecraft:loot