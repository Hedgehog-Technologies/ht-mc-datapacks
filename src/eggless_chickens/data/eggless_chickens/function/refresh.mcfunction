execute as @e[type=chicken,tag=eggless] run data modify entity @s EggLayTime set value 2147483647
schedule function eggless_chickens:refresh 60s
