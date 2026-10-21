#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/behaivor/targeting
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/idle/find_target
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/set_target
#||
#|| ------ End ------ ||#
## ターゲットタグなど
 tag @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] add ch_harmonizer.root.has_target
 execute store result entity @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] data."targeting_id" int 1 run scoreboard players get @s eii.entity_id
 execute as @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] on vehicle run function ch_harmonizer:entity/groobler_sentinel/behaivor/ai_set_target with entity @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] data