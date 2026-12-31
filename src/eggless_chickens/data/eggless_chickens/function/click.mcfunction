advancement revoke @s only eggless_chickens:click
tag @s add eggless_chickens.clicker
execute as @e[type=interaction,tag=eggless_chickens.button,distance=..10] if data entity @s interaction run function eggless_chickens:use
tag @s remove eggless_chickens.clicker
