tag @s remove eggless
execute store result entity @s EggLayTime int 1 run random value 6000..12000
item modify entity @a[tag=eggless_chickens.clicker,gamemode=!creative] weapon.mainhand eggless_chickens:take_one
playsound minecraft:entity.generic.eat neutral @a ~ ~ ~
particle minecraft:happy_villager ~ ~0.5 ~ 0.3 0.3 0.3 0 12
