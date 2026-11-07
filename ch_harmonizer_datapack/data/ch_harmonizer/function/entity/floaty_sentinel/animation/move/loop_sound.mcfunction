#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/move/loop_sound
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harmonizer.amount 1
execute unless score @s ch_harmonizer.amount matches 10.. run return fail
playsound ch_harmonizer:entity.harmonizer.move hostile @a ~ ~ ~ 2 2
scoreboard players reset @s ch_harmonizer.amount