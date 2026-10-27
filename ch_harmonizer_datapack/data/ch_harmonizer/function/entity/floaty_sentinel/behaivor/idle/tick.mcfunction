#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/idle/tick
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
## アイドル状態
 # ターゲットを探す
  execute if entity @a[distance=..16,gamemode=!creative,gamemode=!spectator] run function ch_harmonizer:entity/floaty_sentinel/behaivor/idle/find_target

  $execute as @e[tag=ch_custom_entity.collision] if score @s eii.entity_id matches $(id) on attacker if entity @s[gamemode=!creative,gamemode=!spectator,distance=..32] as @n[tag=ch_custom_entity.root] run function ch_harmonizer:entity/floaty_sentinel/behaivor/idle/find_target

 # 停止状態
  execute if entity @s[tag=!ch_harmonizer.root.animation.idle] run function ch_harmonizer:entity/floaty_sentinel/animation/idle/play