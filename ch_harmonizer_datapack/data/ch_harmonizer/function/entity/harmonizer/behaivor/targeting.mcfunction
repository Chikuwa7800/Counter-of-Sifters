#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/targeting
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/idle/find_target
#||        @ch_harmonizer:entity/harmonizer/behaivor/idle/find_target_by_attack
#||        @ch_harmonizer:entity/harmonizer/behaivor/set_target
#||
#|| ------ End ------ ||#
## ターゲットタグなど
 tag @n[tag=z_ch_harmonizer_model.harmonizer.root] remove ch_harmonizer.root.has_player_target
 # スコアを持っていないなら適用
  execute unless score @s ch_harm_eii.entity_id matches -2147483648..2147483647 at @s run function ch_harm_entity_id:_set_id
 # ターゲットid適用
  execute if entity @s[type=player] run tag @n[tag=z_ch_harmonizer_model.harmonizer.root] add ch_harmonizer.root.has_player_target
  $tag @s add ch_harmonizer.is_violence.$(id)
  tag @s add ch_harmonizer.is_violence
  tag @n[tag=z_ch_harmonizer_model.harmonizer.root] add ch_harmonizer.root.has_target
  execute store result entity @n[tag=z_ch_harmonizer_model.harmonizer.root] data."targeting_id" int 1 run scoreboard players get @s ch_harm_eii.entity_id
  execute store result score @n[tag=z_ch_harmonizer_model.harmonizer.root] ch_harmonizer.target.id run scoreboard players get @s ch_harm_eii.entity_id
  execute as @e[tag=ch_harmonizer.collision] if score @s ch_harm_eii.entity_id = @n[tag=z_ch_harmonizer_model.harmonizer.root] ch_harm_eii.entity_id store result score @s ch_harmonizer.target.id run scoreboard players get @n[tag=z_ch_harmonizer_model.harmonizer.root] ch_harmonizer.target.id
  