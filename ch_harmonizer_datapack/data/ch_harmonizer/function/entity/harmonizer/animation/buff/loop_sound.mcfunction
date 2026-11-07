#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/buff/loop_sound
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/buff/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harmonizer.amount 1
playsound ch_harmonizer:entity.harmonizer.buff.loop.vocal hostile @a ~ ~ ~ 2 1
execute unless score @s ch_harmonizer.amount matches 15.. run return fail
playsound ch_harmonizer:entity.harmonizer.buff.loop.foley hostile @a ~ ~ ~ 2 1
scoreboard players reset @s ch_harmonizer.amount