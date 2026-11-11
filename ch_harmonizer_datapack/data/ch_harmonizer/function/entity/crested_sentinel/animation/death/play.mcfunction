#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/animation/death/play
#||
#||    # function
#||        @ch_harmonizer:entity/crested_sentinel/check_death
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/crested_sentinel/animation/reset

function z_ch_harmonizer_model:crested_sentinel/variants/default/apply
$function $(model)/variants/hurt/apply
function z_ch_harmonizer_model:crested_sentinel/animations/death/play
function ch_harmonizer:entity/crested_sentinel/behaivor/cannot_move
tag @s add ch_harmonizer.root.animation.death
tag @s add ch_custom_entity.death
execute if score $ch_harmonizer.difficulty ch_harmonizer.amount matches 1.. run function ch_harmonizer:entity/experience_orb/_1_summon_onetime {"constant":5,"min":1,"max":3}
$execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) run data merge entity @s {Invulnerable:1b}
playsound ch_harmonizer:entity.crested_sentinel.death hostile @a ~ ~ ~ 1 1