summon minecraft:interaction ~ ~ ~ {Tags:["eggless_chickens.button","eggless_chickens.new"],width:0.6f,height:-0.8f,response:1b}
ride @e[type=interaction,tag=eggless_chickens.new,limit=1] mount @s
tag @e[type=interaction,tag=eggless_chickens.new] remove eggless_chickens.new
