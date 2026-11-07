#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/tick
#||
#|| ------ End ------ ||#

function ch_harmonizer:entity/floaty_sentinel/despawn with entity @s data

execute if entity @s[tag=ch_harmonizer.root.hurt_flash] run function ch_harmonizer:hurt_flash/tick with entity @s data

execute if entity @s[tag=ch_harmonizer.root.animation.death] run return run function ch_harmonizer:entity/floaty_sentinel/animation/death/tick

function ch_harmonizer:entity/floaty_sentinel/check_death with entity @s data

execute unless block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid if block ~ ~11.125 ~ #ch_harmonizer:no_collision_exclude_liquid run tp ~ ~0.125 ~

execute if entity @s[tag=ch_harmonizer.root.animation.stun] run function ch_harmonizer:entity/floaty_sentinel/animation/stun/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.stun_in_buff] run function ch_harmonizer:entity/floaty_sentinel/animation/stun_in_buff/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.move] run function ch_harmonizer:entity/floaty_sentinel/animation/move/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.swipe] run function ch_harmonizer:entity/floaty_sentinel/animation/swipe/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.buff] run function ch_harmonizer:entity/floaty_sentinel/animation/buff/tick with entity @s data

execute if entity @s[tag=ch_harmonizer.root.behaive.idle] run function ch_harmonizer:entity/floaty_sentinel/behaivor/idle/tick with entity @s data
