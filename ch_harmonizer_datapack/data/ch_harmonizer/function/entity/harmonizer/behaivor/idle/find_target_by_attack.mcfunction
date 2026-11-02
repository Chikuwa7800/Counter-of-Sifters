#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/idle/find_target
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/idle/tick
#||
#|| ------ End ------ ||#
## ターゲティング
 # 対象に攻撃者判定
  $execute as @e[tag=ch_custom_entity.collision] if score @s eii.entity_id matches $(id) on attacker if entity @s[predicate=ch_harmonizer:not_invulnerable,type=player,distance=..48] run tag @s add ch_harmonizer.player.attacked_to_harmonizer.$(id)
 # ターゲット設定
  tag @s add ch_harmonizer.root.has_permanent_target
  scoreboard players reset @s ch_harmonizer.target.id
  $execute as @e[tag=ch_custom_entity.collision] if score @s eii.entity_id matches $(id) on attacker if entity @s[predicate=ch_harmonizer:not_invulnerable,type=!#bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision,distance=..48] run function ch_harmonizer:entity/harmonizer/behaivor/targeting
