#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/gravity_slam/loop_core
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/gravity_slam/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harmonizer.amount 1
execute unless score @s ch_harmonizer.amount matches 5.. run return fail
function ch_harmonizer:complex_particle/gravity_core_normal/play
scoreboard players reset @s ch_harmonizer.amount