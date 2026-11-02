#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/idle/find_target
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/idle/tick
#||
#|| ------ End ------ ||#
## ターゲティング
 # ターゲット設定
  tag @s add ch_harmonizer.root.has_permanent_target
  scoreboard players reset @s ch_harmonizer.target.id
  $execute as @e[tag=ch_custom_entity.collision] if score @s eii.entity_id matches $(id) on attacker if entity @s[predicate=ch_harmonizer:not_invulnerable,type=!#bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision,distance=..48] run function ch_harmonizer:entity/groobler_sentinel/behaivor/targeting
 # 発見
  function ch_harmonizer:entity/groobler_sentinel/animation/reset
  function ch_harmonizer:entity/groobler_sentinel/animation/idle_hostile/play