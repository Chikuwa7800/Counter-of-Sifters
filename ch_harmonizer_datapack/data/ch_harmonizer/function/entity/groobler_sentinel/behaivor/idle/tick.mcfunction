#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/behaivor/idle/tick
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/tick
#||
#|| ------ End ------ ||#
## アイドル状態
 # ターゲットを探す
  execute if entity @a[distance=..16,gamemode=!creative,gamemode=!spectator] run return run function ch_harmonizer:entity/groobler_sentinel/behaivor/idle/find_target

 # 停止状態
  execute if entity @s[tag=!ch_harmonizer.root.animation.idle,tag=!ch_harmonizer.root.animation.move] run function ch_harmonizer:entity/groobler_sentinel/animation/idle/play