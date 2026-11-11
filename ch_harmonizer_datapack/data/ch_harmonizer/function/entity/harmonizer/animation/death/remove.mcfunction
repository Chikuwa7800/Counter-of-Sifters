#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/death/remove
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/death/tick
#||
#|| ------ End ------ ||#
execute positioned ^ ^ ^-2 run particle poof ~ ~8 ~ 2 4 2 0 30 force
$kill @n[tag=ch_harmonizer.complex_particle.soul_suppression,scores={ch_harm_eii.entity_id=$(id)}]
$bossbar remove ch_harmonizer:harmonizer.$(id)
$team remove ch_harmonizer.harmonizer.$(id)
$execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) run function ch_harmonizer:kill_collision
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=!ch_harmonizer.root.condition.soul_corrupted.supreme] run summon experience_orb ~ ~ ~ {Value:125}
execute if entity @s[tag=!ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=!ch_harmonizer.root.condition.soul_corrupted.supreme] run summon experience_orb ~ ~ ~ {Value:75}
execute if entity @s[tag=!ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=!ch_harmonizer.root.condition.soul_corrupted.supreme] run summon experience_orb ~ ~ ~ {Value:50}
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=!ch_harmonizer.root.condition.soul_corrupted.supreme] run summon experience_orb ~ ~ ~ {Value:100}
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=ch_harmonizer.root.condition.soul_corrupted.supreme] run summon experience_orb ~ ~ ~ {Value:150}
function z_ch_harmonizer_model:harmonizer/remove/this