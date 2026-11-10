#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/death/play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/check_death
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/harmonizer/animation/reset

$execute unless entity @s[tag=ch_harmonizer.root.condition.soul_corrupted] run function $(model)/variants/hurt/apply
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted] run function z_ch_harmonizer_model:harmonizer/variants/hurt_soul_corrupted/apply
function z_ch_harmonizer_model:harmonizer/animations/death/play
tag @s add ch_harmonizer.root.animation.death
tag @s add ch_custom_entity.death
$execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) run data merge entity @s {Invulnerable:1b}
$execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted] as @a[tag=ch_harmonizer.player.attacked_to_harmonizer.$(id)] at @s run function ch_harmonizer:player/advancements/killed_harmonizer_soul_corrupted
$execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.supreme] as @a[tag=ch_harmonizer.player.attacked_to_harmonizer.$(id)] at @s run function ch_harmonizer:player/advancements/killed_harmonizer_supreme
$execute as @e[tag=ch_harmonizer.root.has_owner,distance=..40] at @s run function ch_harmonizer:player/advancements/killed_harmonizer_with_tamed_harmonzier {"id":$(id)}
$execute as @a[tag=ch_harmonizer.player.attacked_to_harmonizer.$(id)] at @s run function ch_harmonizer:player/advancements/killed_harmonizer {"id":$(id)}
$tag @e[tag=ch_harmonizer.is_violence.$(id)] remove ch_harmonizer.is_violence.$(id)
execute if score $ch_harmonizer.difficulty ch_harmonizer.amount matches 1.. if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=!ch_harmonizer.root.condition.soul_corrupted.supreme] run loot spawn ~ ~ ~ loot ch_harmonizer:entities/both
execute if score $ch_harmonizer.difficulty ch_harmonizer.amount matches 1.. if entity @s[tag=!ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=!ch_harmonizer.root.condition.soul_corrupted.supreme] run loot spawn ~ ~ ~ loot ch_harmonizer:entities/can_summon_floaty_sentinel
execute if score $ch_harmonizer.difficulty ch_harmonizer.amount matches 1.. if entity @s[tag=!ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=!ch_harmonizer.root.condition.soul_corrupted.supreme] run loot spawn ~ ~ ~ loot ch_harmonizer:entities/normal
execute if score $ch_harmonizer.difficulty ch_harmonizer.amount matches 1.. if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=!ch_harmonizer.root.condition.soul_corrupted.supreme] run loot spawn ~ ~ ~ loot ch_harmonizer:entities/soul_corrupted
execute if score $ch_harmonizer.difficulty ch_harmonizer.amount matches 1.. if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=ch_harmonizer.root.condition.soul_corrupted.supreme] run loot spawn ~ ~ ~ loot ch_harmonizer:entities/supreme

execute if score $ch_harmonizer.difficulty ch_harmonizer.amount matches 1.. if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=!ch_harmonizer.root.condition.soul_corrupted.supreme] run function ch_harmonizer:entity/experience_orb/_1_summon_onetime {"constant":200,"min":0,"max":75}
execute if score $ch_harmonizer.difficulty ch_harmonizer.amount matches 1.. if entity @s[tag=!ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=!ch_harmonizer.root.condition.soul_corrupted.supreme] run function ch_harmonizer:entity/experience_orb/_1_summon_onetime {"constant":75,"min":0,"max":25}
execute if score $ch_harmonizer.difficulty ch_harmonizer.amount matches 1.. if entity @s[tag=!ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=!ch_harmonizer.root.condition.soul_corrupted.supreme] run function ch_harmonizer:entity/experience_orb/_1_summon_onetime {"constant":50,"min":0,"max":0}
execute if score $ch_harmonizer.difficulty ch_harmonizer.amount matches 1.. if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=!ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=!ch_harmonizer.root.condition.soul_corrupted.supreme] run function ch_harmonizer:entity/experience_orb/_1_summon_onetime {"constant":100,"min":0,"max":50}
execute if score $ch_harmonizer.difficulty ch_harmonizer.amount matches 1.. if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted,tag=ch_harmonizer.root.condition.can_summon_floaty_sentinel,tag=ch_harmonizer.root.condition.soul_corrupted.supreme] run function ch_harmonizer:entity/experience_orb/_1_summon_onetime {"constant":500,"min":0,"max":500}
playsound ch_harmonizer:entity.harmonizer.death hostile @a ~ ~ ~ 4 1
function ch_harmonizer:complex_particle/enrage_circle/play