function ch_harmonizer:entity/harmonizer/_1_summon
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] at @s run function z_ch_harmonizer_model:harmonizer/variants/soul_corapted/apply
tag @n[tag=z_ch_harmonizer_model.harmonizer.root] add ch_harmonizer.root.condition.soul_corapted
tag @n[tag=z_ch_harmonizer_model.harmonizer.root] add ch_harmonizer.root.condition.can_summon_floaty_sentinel
$item replace entity @n[tag=ch_sentinels.collision,scores={eii.entity_id=$(id)}] saddle with saddle[enchantments={"ch_harmonizer:soul_corapted_harmonizer":1}]