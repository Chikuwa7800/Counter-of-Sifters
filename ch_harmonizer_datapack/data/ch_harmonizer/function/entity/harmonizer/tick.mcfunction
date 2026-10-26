#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#

function ch_harmonizer:entity/harmonizer/despawn with entity @s data

execute if entity @s[tag=!ch_harmonizer.has_bossber] run function ch_harmonizer:entity/harmonizer/bossber with entity @s data
function ch_harmonizer:entity/harmonizer/bossber_amount with entity @s data

execute if entity @s[tag=ch_harmonizer.root.animation.death] run return run function ch_harmonizer:entity/harmonizer/animation/death/tick

function ch_harmonizer:entity/harmonizer/check_death with entity @s data

execute unless block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid if block ~ ~11.125 ~ #ch_harmonizer:no_collision_exclude_liquid run tp ~ ~0.125 ~

execute if entity @s[tag=ch_harmonizer.root.animation.stun] run function ch_harmonizer:entity/harmonizer/animation/stun/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.stun_in_buff] run function ch_harmonizer:entity/harmonizer/animation/stun_in_buff/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.move] run function ch_harmonizer:entity/harmonizer/animation/move/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.roar] run function ch_harmonizer:entity/harmonizer/animation/roar/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.swipe] run function ch_harmonizer:entity/harmonizer/animation/swipe/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.gravity_slam] run function ch_harmonizer:entity/harmonizer/animation/gravity_slam/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.buff] run function ch_harmonizer:entity/harmonizer/animation/buff/tick with entity @s data

execute if entity @s[tag=ch_harmonizer.root.behaive.idle] run function ch_harmonizer:entity/harmonizer/behaivor/idle/tick with entity @s data
