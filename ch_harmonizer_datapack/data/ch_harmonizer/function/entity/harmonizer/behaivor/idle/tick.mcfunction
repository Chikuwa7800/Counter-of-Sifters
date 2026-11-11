#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/idle/tick
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
## アイドル状態
 # ターゲットを探す
  $execute if entity @s[tag=ch_harmonizer.root.has_owner,tag=!ch_harmonizer.root.animation.sit] as @e[distance=..32,predicate=ch_harmonizer:not_invulnerable,tag=ch_harmonizer.is_violence.$(id),tag=!ch_harmonizer.is_tamed] unless score @s ch_harm_eii.entity_id matches $(tamed_by) as @e[tag=z_ch_harmonizer_model.harmonizer.root,scores={ch_harm_eii.entity_id=$(id)}] run return run function ch_harmonizer:entity/harmonizer/behaivor/idle/find_target with entity @s data
  $execute if entity @s[tag=ch_harmonizer.root.has_owner,tag=!ch_harmonizer.root.animation.sit] as @e[distance=..32,predicate=ch_harmonizer:not_invulnerable,type=#ch_harmonizer:can_be_targeted_by_sifters,type=!player,tag=!ch_harmonizer.is_tamed] unless score @s ch_harm_eii.entity_id matches $(tamed_by) as @e[tag=z_ch_harmonizer_model.harmonizer.root,scores={ch_harm_eii.entity_id=$(id)}] run return run function ch_harmonizer:entity/harmonizer/behaivor/idle/find_target with entity @s data
  $execute unless entity @s[tag=ch_harmonizer.root.has_owner] as @e[distance=..32,predicate=ch_harmonizer:not_invulnerable,type=#ch_harmonizer:can_be_targeted_by_sifters] as @e[tag=z_ch_harmonizer_model.harmonizer.root,scores={ch_harm_eii.entity_id=$(id)}] run return run function ch_harmonizer:entity/harmonizer/behaivor/idle/find_target with entity @s data

  $execute if entity @s[tag=ch_harmonizer.root.has_owner,tag=!ch_harmonizer.root.animation.sit] if entity @a[scores={ch_harm_eii.entity_id=$(tamed_by)},distance=10..40] run return run function ch_harmonizer:entity/harmonizer/animation/move_to_owner/play with entity @s data

 # 停止状態
  execute if entity @s[tag=!ch_harmonizer.root.animation.idle,tag=!ch_harmonizer.root.animation.sit] run function ch_harmonizer:entity/harmonizer/animation/idle/play