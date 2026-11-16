#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/behaivor/targeting
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/behaivor/idle/find_target
#||        @ch_harmonizer:entity/floaty_sentinel/behaivor/idle/find_target_by_attack
#||        @ch_harmonizer:entity/floaty_sentinel/behaivor/set_target
#||
#|| ------ End ------ ||#
## ターゲットタグなど
 tag @n[tag=z_ch_harmonizer_model.floaty_sentinel.root] add ch_harmonizer.root.has_target
 # スコアを持っていないなら適用
  execute unless score @s ch_harm_eii.entity_id matches -2147483648..2147483647 at @s run function ch_harm_entity_id:_set_id
 execute store result entity @n[tag=z_ch_harmonizer_model.floaty_sentinel.root] data."targeting_id" int 1 run scoreboard players get @s ch_harm_eii.entity_id
 execute store result score @n[tag=z_ch_harmonizer_model.floaty_sentinel.root] ch_harmonizer.target.id run scoreboard players get @s ch_harm_eii.entity_id
 execute as @e[tag=ch_floaty_sentinel.collision] if score @s ch_harm_eii.entity_id = @n[tag=z_ch_harmonizer_model.floaty_sentinel.root] ch_harm_eii.entity_id store result score @s ch_harmonizer.target.id run scoreboard players get @n[tag=z_ch_harmonizer_model.floaty_sentinel.root] ch_harmonizer.target.id
 