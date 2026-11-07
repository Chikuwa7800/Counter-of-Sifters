#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:loop_step
#||
#||    # function
#||        @ch_harmonizer:entity/baby_sentinel/move
#||        @ch_harmonizer:entity/crested_sentinel/animation/escape/tick
#||        @ch_harmonizer:entity/crested_sentinel/move
#||        @ch_harmonizer:entity/groobler_sentinel/move
#||        @ch_harmonizer:entity/wild_sentinel/move
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harmonizer.amount 1
execute unless score @s ch_harmonizer.amount matches 5.. run return fail
$playsound minecraft:entity.horse.step hostile @a ~ ~ ~ 1 $(pitch)
scoreboard players reset @s ch_harmonizer.amount