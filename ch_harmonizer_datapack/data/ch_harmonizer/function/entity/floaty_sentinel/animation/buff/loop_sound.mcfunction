scoreboard players add @s ch_harmonizer.amount 1
playsound ch_harmonizer:entity.harmonizer.buff.loop.vocal hostile @a ~ ~ ~ 2 2
execute unless score @s ch_harmonizer.amount matches 15.. run return fail
playsound ch_harmonizer:entity.harmonizer.buff.loop.foley hostile @a ~ ~ ~ 2 2
scoreboard players reset @s ch_harmonizer.amount