#|| --- CrossRefs --- ||#
#|| @ch_custom_entity:entity/death
#||
#||    # function
#||        @ch_custom_entity:entity/tick_check
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/harmonizer/animation/reset
tag @s add ch_custom_entity.death
$function $(model)/variants/default/apply
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted] run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted/apply
$function $(death)