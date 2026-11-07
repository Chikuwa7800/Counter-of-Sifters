#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/death/play
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/check_death
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/harmonizer/animation/reset


function z_ch_harmonizer_model:harmonizer/variants/default/apply
$execute unless entity @s[tag=ch_harmonizer.root.condition.soul_corrupted] run function $(model)/variants/hurt/apply
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted] run function z_ch_harmonizer_model:harmonizer/variants/hurt_soul_corrupt/apply
function z_ch_harmonizer_model:harmonizer/animations/death/play
tag @s add ch_harmonizer.root.animation.death
tag @s add ch_custom_entity.death
$execute as @e[tag=ch_custom_entity.collision] if score @s eii.entity_id matches $(id) run data merge entity @s {Invulnerable:1b}
$execute as @a[tag=ch_harmonizer.player.attacked_to_harmonizer.$(id)] at @s run function ch_harmonizer:player/advancements/killed_harmonizer {"id":$(id)}
tag @a remove ch_harmonizer.player.attacked_to_harmonizer
playsound ch_harmonizer:entity.harmonizer.death hostile @a ~ ~ ~ 4 1
function ch_harmonizer:complex_particle/enrage_circle/play