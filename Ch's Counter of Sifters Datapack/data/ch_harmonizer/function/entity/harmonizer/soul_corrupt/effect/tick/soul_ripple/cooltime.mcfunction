#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_ripple/cooltime
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harmonizer.experience_orb 1
execute if score @s ch_harmonizer.experience_orb matches 100 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_ripple/play with entity @s data