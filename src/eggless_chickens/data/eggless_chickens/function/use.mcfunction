data remove entity @s interaction
execute if items entity @a[tag=eggless_chickens.clicker,limit=1] weapon.mainhand minecraft:rotten_flesh on vehicle if entity @s[type=chicken,tag=!eggless] at @s run function eggless_chickens:disable
execute if items entity @a[tag=eggless_chickens.clicker,limit=1] weapon.mainhand minecraft:gold_nugget on vehicle if entity @s[type=chicken,tag=eggless] at @s run function eggless_chickens:enable
