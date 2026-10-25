scoreboard players add @s ch_harmonizer.amount 1
execute unless score @s ch_harmonizer.amount matches 5.. run return fail
$playsound minecraft:entity.horse.step hostile @a ~ ~ ~ 1 $(pitch)
scoreboard players reset @s ch_harmonizer.amount