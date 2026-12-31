# Which chickens can accept what a nearby player is holding?
tag @e[type=chicken,tag=eggless_chickens.want] remove eggless_chickens.want
execute at @a[gamemode=!spectator,predicate=eggless_chickens:holding_flesh] run tag @e[type=chicken,tag=!eggless,nbt=!{IsChickenJockey:1b},distance=..8] add eggless_chickens.want
execute at @a[gamemode=!spectator,predicate=eggless_chickens:holding_nugget] run tag @e[type=chicken,tag=eggless,distance=..8] add eggless_chickens.want

# Keep one click target on each of those chickens, remove the rest
tag @e[type=chicken,tag=eggless_chickens.need] remove eggless_chickens.need
tag @e[type=chicken,tag=eggless_chickens.want] add eggless_chickens.need
execute as @e[type=interaction,tag=eggless_chickens.button] run function eggless_chickens:check_button
execute as @e[type=chicken,tag=eggless_chickens.need] at @s run function eggless_chickens:add_button
