particle electric_spark ~ ~ ~ 0.075 0.075 0.075 0 1
$execute positioned ~-0.5 ~-0.5 ~-0.5 positioned ~ ~-3 ~ unless entity @n[tag=ch_custom_entity.collision,tag=ch_floaty_sentinel.collision,scores={eii.entity_id=$(id)},dx=0] positioned ~0.5 ~0.5 ~0.5 positioned ~ ~3 ~ positioned ^ ^ ^0.5 run function ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/connection {"id":$(id)}
