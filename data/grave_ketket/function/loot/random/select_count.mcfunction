# 1-9 stacks: drop 1
execute if score #size ket.loot matches 1..9 run scoreboard players set #drops ket.loot 1

# 10-20 stacks: drop 1-2
execute if score #size ket.loot matches 10..20 store result score #drops ket.loot run random value 1..2

# 21-35 stacks: drop 2-3
execute if score #size ket.loot matches 21..35 store result score #drops ket.loot run random value 2..3

# 36+ stacks: drop 2-4
execute if score #size ket.loot matches 36.. store result score #drops ket.loot run random value 2..4

# Begin selection
execute if score #drops ket.loot matches 1.. run function grave_ketket:loot/random/select_item