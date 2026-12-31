# Run before removing the pack. Only reaches loaded chickens.
execute as @e[type=chicken,tag=eggless] store result entity @s EggLayTime int 1 run random value 6000..12000
tag @e[type=chicken,tag=eggless] remove eggless
kill @e[type=interaction,tag=eggless_chickens.button]
schedule clear eggless_chickens:refresh
