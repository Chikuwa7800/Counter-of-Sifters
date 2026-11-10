#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/behaivor/targeting
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/idle/find_target
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/idle/find_target_by_attack
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/set_target
#||
#|| ------ End ------ ||#
## ターゲットタグなど
 tag @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] add ch_harmonizer.root.has_target
 # スコアを持っていないなら適用
  execute unless score @s ch_harm_eii.entity_id matches -2147483648..2147483647 at @s run function ch_harm_entity_id:_set_id
 execute store result entity @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] data."targeting_id" int 1 run scoreboard players get @s ch_harm_eii.entity_id
 execute store result score @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] ch_harmonizer.target.id run scoreboard players get @s ch_harm_eii.entity_id
 execute as @e[tag=ch_groobler_sentinel.collision] if score @s ch_harm_eii.entity_id = @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] ch_harm_eii.entity_id store result score @s ch_harmonizer.target.id run scoreboard players get @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] ch_harmonizer.target.id
 execute store result entity @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] data."target"."id" int 1 run scoreboard players get @s ch_harm_eii.entity_id
 execute store result entity @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] data."target"."0" int 1 run data get entity @s UUID[0]
 execute store result entity @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] data."target"."1" int 1 run data get entity @s UUID[1]
 execute store result entity @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] data."target"."2" int 1 run data get entity @s UUID[2]
 execute store result entity @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] data."target"."3" int 1 run data get entity @s UUID[3]
 execute as @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] on vehicle run function ch_harmonizer:entity/groobler_sentinel/behaivor/ai_set_target with entity @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] data."target"