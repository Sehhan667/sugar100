setblock 320 133 348 redstone_block
setblock 320 133 396 redstone_block
setblock 320 133 444 redstone_block
setblock 368 133 348 redstone_block
setblock 368 133 396 redstone_block
setblock 368 133 444 redstone_block
setblock 416 133 348 redstone_block
setblock 416 133 396 redstone_block
setblock 416 133 444 redstone_block
execute if score *InCSGOGame InCSGOGame matches 1 run fill 378 134 399 376 134 401 iron_block destroy
execute if score *InCSGOGame InCSGOGame matches 1 run fill 407 134 355 409 134 353 iron_block destroy

execute unless score *InCSGOGame InCSGOGame matches 1 run fill 378 134 399 376 134 401 air
execute unless score *InCSGOGame InCSGOGame matches 1 run fill 407 134 355 409 134 353 air
