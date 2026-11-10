#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/behaivor/hurt
#||
#|| ------ End ------ ||#
## ダメージ喰らった！痛い！
 # 音
  playsound ch_harmonizer:entity.harmonizer.hurt hostile @a ~ ~ ~ 1 1
 # 見た目
  execute unless score @s ch_custom_entity.health.now matches ..0 run function ch_harmonizer:hurt_flash/play with entity @s data
  
 # ターゲット再設定
  $execute as @e[tag=ch_custom_entity.collision] if score @s ch_harm_eii.entity_id matches $(id) on attacker if entity @s[predicate=ch_harmonizer:not_invulnerable,type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_wild_sentinel.collision,tag=!ch_baby_sentinel.collision,tag=!ch_crested_sentinel.collision,tag=!ch_groobler_sentinel.collision,tag=!ch_floaty_sentinel.collision,tag=!ch_harmonizer.root.untamed,distance=..48] as @n[tag=ch_custom_entity.root,tag=!ch_harmonizer.root.has_permanent_target] if score @s ch_harm_eii.entity_id matches $(id) run function ch_harmonizer:entity/floaty_sentinel/behaivor/idle/find_target_by_attack with entity @s data

 # 耐久力を減少
  execute if score @s[tag=!ch_floaty_sentinel.stuned] ch_custom_entity.hurted_damage >= @s ch_harmonizer.poise run function ch_harmonizer:entity/floaty_sentinel/animation/stun/play
  execute if score @s[tag=!ch_floaty_sentinel.stuned_in_buff,tag=ch_harmonizer.root.animation.buff] ch_custom_entity.health.collision_damage matches 200.. if score @s ch_custom_entity.animation.tick matches 30..300 run function ch_harmonizer:entity/floaty_sentinel/animation/stun_in_buff/play
  
 #デスポーンスコアをリセット
  scoreboard players reset @s ch_harmonizer.despawn
  