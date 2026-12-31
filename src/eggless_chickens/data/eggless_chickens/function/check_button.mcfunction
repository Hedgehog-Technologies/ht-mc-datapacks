tag @s add eggless_chickens.orphan
execute on vehicle if entity @s[tag=eggless_chickens.need] on passengers run tag @s remove eggless_chickens.orphan
execute on vehicle run tag @s remove eggless_chickens.need
kill @s[tag=eggless_chickens.orphan]
