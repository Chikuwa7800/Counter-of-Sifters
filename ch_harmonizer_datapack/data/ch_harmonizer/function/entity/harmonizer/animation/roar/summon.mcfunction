#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/roar/summon
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/about_spawn/check_can_spawn
#||        @ch_harmonizer:entity/harmonizer/animation/roar/tick
#||
#|| ------ End ------ ||#
execute store result score @s ch_harmonizer.random run random value 1..2
function ch_harmonizer:entity/harmonizer/animation/roar/summon_prep {"summon_entity":"wild_sentinel"}
execute if score @s ch_harmonizer.random matches 1 run function ch_harmonizer:entity/harmonizer/animation/roar/summon_prep {"summon_entity":"wild_sentinel"}

execute store result score @s ch_harmonizer.random run random value 1..2
function ch_harmonizer:entity/harmonizer/animation/roar/summon_prep {"summon_entity":"baby_sentinel"}
execute if score @s ch_harmonizer.random matches 1 run function ch_harmonizer:entity/harmonizer/animation/roar/summon_prep {"summon_entity":"baby_sentinel"}

execute store result score @s ch_harmonizer.random run random value 1..2
function ch_harmonizer:entity/harmonizer/animation/roar/summon_prep {"summon_entity":"crested_sentinel"}
execute if score @s ch_harmonizer.random matches 1 run function ch_harmonizer:entity/harmonizer/animation/roar/summon_prep {"summon_entity":"crested_sentinel"}

execute store result score @s ch_harmonizer.random run random value 1..2
execute if score @s ch_harmonizer.random matches 1 run function ch_harmonizer:entity/harmonizer/animation/roar/summon_prep {"summon_entity":"groobler_sentinel"}

execute store result score @s[tag=ch_harmonizer.root.condition.can_summon_floaty_sentinel] ch_harmonizer.random run random value 1..2
execute if entity @s[tag=ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=ch_harmonizer.root.condition.soul_corrupted] run function ch_harmonizer:entity/harmonizer/animation/roar/summon_prep {"summon_entity":"floaty_sentinel"}
execute if score @s[tag=ch_harmonizer.root.condition.can_summon_floaty_sentinel] ch_harmonizer.random matches 1 run function ch_harmonizer:entity/harmonizer/animation/roar/summon_prep {"summon_entity":"floaty_sentinel"}
