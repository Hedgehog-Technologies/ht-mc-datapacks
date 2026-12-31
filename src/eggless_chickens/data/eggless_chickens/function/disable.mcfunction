tag @s add eggless
data modify entity @s EggLayTime set value 2147483647
item modify entity @a[tag=eggless_chickens.clicker,gamemode=!creative] weapon.mainhand eggless_chickens:take_one
playsound minecraft:entity.generic.eat neutral @a ~ ~ ~
particle minecraft:smoke ~ ~0.5 ~ 0.2 0.2 0.2 0.01 12
