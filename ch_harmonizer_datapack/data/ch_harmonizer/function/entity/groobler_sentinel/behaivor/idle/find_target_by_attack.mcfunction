#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/behaivor/idle/find_target_by_attack
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/hurt
#||
#|| ------ End ------ ||#
## ターゲティング
 # ターゲット設定
  tag @s add ch_harmonizer.root.has_permanent_target
  scoreboard players reset @s ch_harmonizer.target.id
  $execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) on attacker if entity @s[predicate=ch_harmonizer:not_invulnerable,type=!#ch_harm_bullet_sample:cannot_hurt_entities,distance=..48] run function ch_harmonizer:entity/groobler_sentinel/behaivor/targeting
