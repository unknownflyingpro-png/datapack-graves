# Copy the selected inventory stack
$data modify storage minecraft:loot selected.item set from storage minecraft:inventory Inventory[$(index)]

# Remove the inventory-only Slot field
data remove storage minecraft:loot selected.item.Slot

# Remember which entry was selected
$data modify storage minecraft:loot selected.index set value $(index)

# Spawn and remove the selected item
function grave_ketket:loot/random/drop_item with storage minecraft:loot selected