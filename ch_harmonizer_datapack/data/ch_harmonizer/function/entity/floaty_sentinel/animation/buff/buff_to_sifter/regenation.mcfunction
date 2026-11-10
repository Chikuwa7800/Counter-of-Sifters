#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/regenation
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/confirm
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.health.now 45
particle trial_spawner_detection ~ ~0.75 ~ 0.5 0.5 0.5 0 2
particle wax_on ~ ~0.75 ~ 0.5 0.5 0.5 0 1 force
$execute as @n[tag=ch_custom_entity.collision,tag=ch_floaty_sentinel.collision,scores={ch_harm_eii.entity_id=$(id)}] at @s anchored eyes positioned ^ ^ ^0.001 summon area_effect_cloud run function ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/connect_endpoint {"id":$(id)}
$execute facing entity @n[tag=ch_floaty_sentinel.connect_endpoint,scores={ch_harm_eii.entity_id=$(id)}] feet positioned ^ ^ ^0.5 run function ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/connection {"id":$(id)}
