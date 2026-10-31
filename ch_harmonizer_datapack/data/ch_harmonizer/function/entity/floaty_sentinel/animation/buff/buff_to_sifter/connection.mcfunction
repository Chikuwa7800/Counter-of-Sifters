particle electric_spark ~ ~ ~ 0.25 0.25 0.25 0 1
$execute positioned ~ ~-2.25 ~ positioned ~-0.5 ~-0.5 ~-0.5 unless entity @n[tag=z_ch_harmonizer_model.floaty_sentinel.root,scores={eii.entity_id=$(id)},dx=0] positioned ~0.5 ~0.5 ~0.5 positioned ~ ~2.25 ~ positioned ^ ^ ^1 run function ch_harmonizer:entity/floaty_sentinel/animation/buff/buff_to_sifter/connection {"id":$(id)}
