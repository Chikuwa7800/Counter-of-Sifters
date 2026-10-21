#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/behaivor/set_target
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/main
#||
#|| ------ End ------ ||#
## ターゲット選択
 # 行動回数リセット
  scoreboard players reset @s ch_harmonizer.attacked_amount
 # 現ターゲティングを解除
  scoreboard players reset @s ch_harmonizer.target.id
  tag @s remove ch_harmonizer.root.has_target
 # 再ターゲット
  execute as @p[distance=..16,gamemode=!creative,gamemode=!spectator] run return run function ch_harmonizer:entity/groobler_sentinel/behaivor/targeting
 # ターゲットが見つからない場合はアイドル状態へ
  function ch_harmonizer:entity/groobler_sentinel/behaivor/idle/start