# Default value for unlisted items
scoreboard players set #value ket.loot 1
$data modify storage minecraft:loot candidate set from storage minecraft:inventory Inventory[$(index)]

# Netherite equipment
execute if data storage minecraft:loot candidate{id:"minecraft:netherite_sword"} run scoreboard players set #value ket.loot 100
execute if data storage minecraft:loot candidate{id:"minecraft:netherite_chestplate"} run scoreboard players set #value ket.loot 100
execute if data storage minecraft:loot candidate{id:"minecraft:netherite_helmet"} run scoreboard players set #value ket.loot 100
execute if data storage minecraft:loot candidate{id:"minecraft:netherite_leggings"} run scoreboard players set #value ket.loot 100
execute if data storage minecraft:loot candidate{id:"minecraft:netherite_boots"} run scoreboard players set #value ket.loot 100
execute if data storage minecraft:loot candidate{id:"minecraft:netherite_pickaxe"} run scoreboard players set #value ket.loot 100
execute if data storage minecraft:loot candidate{id:"minecraft:netherite_axe"} run scoreboard players set #value ket.loot 100
execute if data storage minecraft:loot candidate{id:"minecraft:netherite_shovel"} run scoreboard players set #value ket.loot 100
execute if data storage minecraft:loot candidate{id:"minecraft:netherite_hoe"} run scoreboard players set #value ket.loot 100

# Elytra
execute if data storage minecraft:loot candidate{id:"minecraft:elytra"} run scoreboard players set #value ket.loot 95

# Diamond equipment
execute if data storage minecraft:loot candidate{id:"minecraft:diamond_sword"} run scoreboard players set #value ket.loot 80
execute if data storage minecraft:loot candidate{id:"minecraft:diamond_chestplate"} run scoreboard players set #value ket.loot 80
execute if data storage minecraft:loot candidate{id:"minecraft:diamond_helmet"} run scoreboard players set #value ket.loot 80
execute if data storage minecraft:loot candidate{id:"minecraft:diamond_leggings"} run scoreboard players set #value ket.loot 80
execute if data storage minecraft:loot candidate{id:"minecraft:diamond_boots"} run scoreboard players set #value ket.loot 80
execute if data storage minecraft:loot candidate{id:"minecraft:diamond_pickaxe"} run scoreboard players set #value ket.loot 80
execute if data storage minecraft:loot candidate{id:"minecraft:diamond_axe"} run scoreboard players set #value ket.loot 80
execute if data storage minecraft:loot candidate{id:"minecraft:diamond_shovel"} run scoreboard players set #value ket.loot 80
execute if data storage minecraft:loot candidate{id:"minecraft:diamond_hoe"} run scoreboard players set #value ket.loot 80

# Valuable materials
execute if data storage minecraft:loot candidate{id:"minecraft:netherite_ingot"} run scoreboard players set #value ket.loot 85
execute if data storage minecraft:loot candidate{id:"minecraft:diamond"} run scoreboard players set #value ket.loot 65
execute if data storage minecraft:loot candidate{id:"minecraft:emerald"} run scoreboard players set #value ket.loot 35
execute if data storage minecraft:loot candidate{id:"minecraft:enchanted_book"} run scoreboard players set #value ket.loot 50

# Gold equipment
execute if data storage minecraft:loot candidate{id:"minecraft:golden_sword"} run scoreboard players set #value ket.loot 35
execute if data storage minecraft:loot candidate{id:"minecraft:golden_chestplate"} run scoreboard players set #value ket.loot 35
execute if data storage minecraft:loot candidate{id:"minecraft:golden_helmet"} run scoreboard players set #value ket.loot 35
execute if data storage minecraft:loot candidate{id:"minecraft:golden_leggings"} run scoreboard players set #value ket.loot 35
execute if data storage minecraft:loot candidate{id:"minecraft:golden_boots"} run scoreboard players set #value ket.loot 35
execute if data storage minecraft:loot candidate{id:"minecraft:golden_pickaxe"} run scoreboard players set #value ket.loot 35
execute if data storage minecraft:loot candidate{id:"minecraft:golden_axe"} run scoreboard players set #value ket.loot 35
execute if data storage minecraft:loot candidate{id:"minecraft:golden_shovel"} run scoreboard players set #value ket.loot 35
execute if data storage minecraft:loot candidate{id:"minecraft:golden_hoe"} run scoreboard players set #value ket.loot 35

# Iron equipment
execute if data storage minecraft:loot candidate{id:"minecraft:iron_sword"} run scoreboard players set #value ket.loot 25
execute if data storage minecraft:loot candidate{id:"minecraft:iron_chestplate"} run scoreboard players set #value ket.loot 25
execute if data storage minecraft:loot candidate{id:"minecraft:iron_helmet"} run scoreboard players set #value ket.loot 25
execute if data storage minecraft:loot candidate{id:"minecraft:iron_leggings"} run scoreboard players set #value ket.loot 25
execute if data storage minecraft:loot candidate{id:"minecraft:iron_boots"} run scoreboard players set #value ket.loot 25
execute if data storage minecraft:loot candidate{id:"minecraft:iron_pickaxe"} run scoreboard players set #value ket.loot 25
execute if data storage minecraft:loot candidate{id:"minecraft:iron_axe"} run scoreboard players set #value ket.loot 25
execute if data storage minecraft:loot candidate{id:"minecraft:iron_shovel"} run scoreboard players set #value ket.loot 25
execute if data storage minecraft:loot candidate{id:"minecraft:iron_hoe"} run scoreboard players set #value ket.loot 25

# Multiply by stack quantity
execute store result score #count ket.loot run data get storage minecraft:loot candidate.count
scoreboard players operation #value ket.loot *= #count ket.loot

# Update best item if this stack has a higher score
scoreboard players set #better ket.loot 0
execute if score #value ket.loot > #best ket.loot run scoreboard players set #better ket.loot 1
execute if score #better ket.loot matches 1 run scoreboard players operation #best ket.loot = #value ket.loot
execute if score #better ket.loot matches 1 run scoreboard players operation #best_index ket.loot = #index ket.loot