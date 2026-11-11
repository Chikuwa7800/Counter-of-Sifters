#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/tick
#||
#|| ------ End ------ ||#

function ch_harmonizer:entity/crested_sentinel/despawn

execute if entity @s[tag=ch_harmonizer.root.hurt_flash] run function ch_harmonizer:hurt_flash/tick with entity @s data

execute if entity @s[tag=ch_harmonizer.root.animation.death] run return run function ch_harmonizer:entity/crested_sentinel/animation/death/tick

function ch_harmonizer:entity/crested_sentinel/check_death with entity @s data

execute if entity @s[tag=ch_harmonizer.root.animation.death] run return fail

$execute as @n[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) run function ch_harmonizer:entity/baby_sentinel/in_block

scoreboard players remove @s[scores={ch_harmonizer.attack.cooldown.1=1..}] ch_harmonizer.attack.cooldown.1 1
scoreboard players remove @s[scores={ch_harmonizer.attack.cooldown.2=1..}] ch_harmonizer.attack.cooldown.2 1

execute if entity @s[tag=ch_harmonizer.root.animation.stun] run return run function ch_harmonizer:entity/crested_sentinel/animation/stun/tick

function ch_harmonizer:entity/crested_sentinel/rotate with entity @s data

function ch_harmonizer:entity/crested_sentinel/move with entity @s data

execute if entity @s[tag=ch_harmonizer.root.animation.range] run function ch_harmonizer:entity/crested_sentinel/animation/range/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.escape] run function ch_harmonizer:entity/crested_sentinel/animation/escape/tick with entity @s data

execute if entity @s[tag=ch_harmonizer.root.behaive.idle] run function ch_harmonizer:entity/crested_sentinel/behaivor/idle/tick