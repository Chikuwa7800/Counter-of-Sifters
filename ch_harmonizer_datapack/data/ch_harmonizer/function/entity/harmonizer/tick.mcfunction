#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#

function ch_harmonizer:entity/harmonizer/despawn with entity @s data

execute if entity @s[tag=!ch_harmonizer.has_bossber] run function ch_harmonizer:entity/harmonizer/bossber with entity @s data
function ch_harmonizer:entity/harmonizer/bossber_amount with entity @s data

execute if entity @s[tag=ch_harmonizer.root.effect.melee] run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/melee/tick
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corapted.Ranged] run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/check

execute if entity @s[tag=ch_harmonizer.root.animation.death] run return run function ch_harmonizer:entity/harmonizer/animation/death/tick

$execute as @e[tag=ch_custom_entity.collision] if score @s eii.entity_id matches $(id) on attacker if entity @s[predicate=ch_harmonizer:not_invulnerable,distance=..48] run tag @s add ch_harmonizer.player.attacked_to_harmonizer

execute if entity @s[tag=ch_harmonizer.root.condition.soul_corapted.SoulRipple,tag=ch_harmonizer.root.has_target] run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_ripple/cooltime with entity @s data
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corapted.SoulOrbs,tag=ch_harmonizer.root.has_target] run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_orbs/cooltime with entity @s data
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corapted.SoulLeech,tag=ch_harmonizer.root.has_target] run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_leech/tick with entity @s data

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
