#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/buff/buff_to_sifter/connection
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/buff/buff_to_sifter/connection
#||        @ch_harmonizer:entity/harmonizer/animation/buff/buff_to_sifter/regenation
#||
#|| ------ End ------ ||#
particle electric_spark ~ ~ ~ 0.25 0.25 0.25 0 2
$execute positioned ~-0.5 ~-0.5 ~-0.5 unless entity @n[tag=ch_custom_entity.collision,tag=aj.global.node.collision_head,scores={ch_harm_eii.entity_id=$(id)},dx=0] positioned ~0.5 ~0.5 ~0.5 positioned ^ ^ ^1 run function ch_harmonizer:entity/harmonizer/animation/buff/buff_to_sifter/connection {"id":$(id)}
