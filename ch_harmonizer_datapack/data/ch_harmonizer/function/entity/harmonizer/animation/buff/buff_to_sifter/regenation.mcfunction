#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/buff/buff_to_sifter/regenation
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/buff/buff_to_sifter/confirm
#||
#|| ------ End ------ ||#
scoreboard players add @s[type=!player] ch_custom_entity.health.now 50
effect give @s[type=player,predicate=!ch_harmonizer:effect_regenation] minecraft:regeneration 1 3
particle trial_spawner_detection ~ ~0.75 ~ 0.5 0.5 0.5 0 2
particle wax_on ~ ~0.75 ~ 0.5 0.5 0.5 0 1 force
$execute facing entity @n[tag=ch_custom_entity.collision,tag=aj.global.node.collision_head,scores={ch_harm_eii.entity_id=$(id)}] feet positioned ^ ^ ^0.5 run function ch_harmonizer:entity/harmonizer/animation/buff/buff_to_sifter/connection with entity @n[tag=z_ch_harmonizer_model.harmonizer.root,scores={ch_harm_eii.entity_id=$(id)}] data
