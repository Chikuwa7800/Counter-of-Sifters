#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#

execute unless entity @s[tag=ch_harmonizer.root.has_owner] run function ch_harmonizer:entity/harmonizer/despawn with entity @s data

execute if entity @s[tag=!ch_harmonizer.has_bossber] run function ch_harmonizer:entity/harmonizer/bossber with entity @s data
function ch_harmonizer:entity/harmonizer/bossber_amount with entity @s data

execute store result score @s ch_harmonizer.harmonizer_amount if entity @e[tag=z_ch_harmonizer_model.harmonizer.root,distance=..50]

$execute store result score @s ch_harm.bullet.previous_ammo run data get entity @n[tag=ch_custom_entity.collision,tag=aj.global.node.collision_head,scores={ch_harm_eii.entity_id=$(id)}] InLove
execute if score @s ch_harm.bullet.previous_ammo matches 1.. run function ch_harmonizer:entity/harmonizer/health with entity @s data

$execute if entity @s[tag=!ch_harmonizer.root.has_owner,tag=!ch_harmonizer.root.condition.soul_corrupted] at @n[tag=ch_custom_entity.collision,tag=aj.global.node.collision_head,scores={ch_harm_eii.entity_id=$(id)}] positioned ~-1 ~ ~-1 if entity @n[type=item,dx=1,dy=1,dz=1,tag=ch_harmonizer.defined_echo_shard,tag=ch_harmonizer.defined_echo_shard.has_thrower] run function ch_harmonizer:player/tame/random with entity @n[type=item,dx=1,dy=1,dz=1,tag=ch_harmonizer.defined_echo_shard,tag=ch_harmonizer.defined_echo_shard.has_thrower] data

$execute if entity @s[tag=!ch_harmonizer.root.untamed] as @e[tag=ch_harmonizer.root.untamed,tag=ch_harmonizer.collision] if score @s ch_harm_eii.entity_id matches $(id) run tag @s remove ch_harmonizer.root.untamed

execute if entity @s[tag=ch_harmonizer.root.hurt_flash] run function ch_harmonizer:hurt_flash/tick with entity @s data

execute if entity @s[tag=ch_harmonizer.root.effect.melee] run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/attack/melee/tick
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.SoulSuppression] run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_suppression/check
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Ranged] run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/check

execute if entity @s[tag=ch_harmonizer.root.animation.death] run return run function ch_harmonizer:entity/harmonizer/animation/death/tick

$execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) on attacker if entity @s[predicate=ch_harmonizer:not_invulnerable,distance=..48] run tag @s add ch_harmonizer.player.attacked_to_harmonizer

execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.SoulRipple,tag=ch_harmonizer.root.has_target] run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_ripple/cooltime with entity @s data
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.SoulOrbs,tag=ch_harmonizer.root.has_target] run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_orbs/cooltime with entity @s data
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.SoulLeech,tag=ch_harmonizer.root.has_target] run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_leech/tick with entity @s data

function ch_harmonizer:entity/harmonizer/check_death with entity @s data

execute unless block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid if block ~ ~11.125 ~ #ch_harmonizer:no_collision_exclude_liquid run tp ~ ~0.125 ~

execute if entity @s[tag=ch_harmonizer.root.animation.stun] run function ch_harmonizer:entity/harmonizer/animation/stun/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.stun_in_buff] run function ch_harmonizer:entity/harmonizer/animation/stun_in_buff/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.move] run function ch_harmonizer:entity/harmonizer/animation/move/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.move_to_owner] run function ch_harmonizer:entity/harmonizer/animation/move_to_owner/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.roar] run function ch_harmonizer:entity/harmonizer/animation/roar/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.swipe] run function ch_harmonizer:entity/harmonizer/animation/swipe/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.gravity_slam] run function ch_harmonizer:entity/harmonizer/animation/gravity_slam/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.buff] run function ch_harmonizer:entity/harmonizer/animation/buff/tick with entity @s data
execute if entity @s[tag=ch_harmonizer.root.animation.sit] run function ch_harmonizer:entity/harmonizer/animation/sit/tick with entity @s data

execute if entity @s[tag=ch_harmonizer.root.behaive.idle] run function ch_harmonizer:entity/harmonizer/behaivor/idle/tick with entity @s data

execute if entity @s[tag=ch_harmonizer.root.has_owner] run function ch_harmonizer:entity/harmonizer/has_owner with entity @s data

$tag @a[tag=!ch_harmonizer.is_violence] remove ch_harmonizer.is_violence.$(id)