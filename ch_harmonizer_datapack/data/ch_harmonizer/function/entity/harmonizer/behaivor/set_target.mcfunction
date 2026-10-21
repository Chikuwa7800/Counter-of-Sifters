#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/set_target
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/random_root
#||
#|| ------ End ------ ||#
## ターゲット選択
 # 行動回数リセット
  scoreboard players reset @s ch_harmonizer.attacked_amount
 # 現ターゲティングを解除
  scoreboard players reset @s ch_harmonizer.target.id
  tag @s remove ch_harmonizer.root.has_target
 # 再ターゲット
  execute as @r[distance=..10,gamemode=!creative,gamemode=!spectator] run return run function ch_harmonizer:entity/harmonizer/behaivor/targeting
  execute as @r[distance=..20,gamemode=!creative,gamemode=!spectator] run return run function ch_harmonizer:entity/harmonizer/behaivor/targeting
  execute as @r[distance=..40,gamemode=!creative,gamemode=!spectator] run return run function ch_harmonizer:entity/harmonizer/behaivor/targeting
  execute as @r[distance=..60,gamemode=!creative,gamemode=!spectator] run return run function ch_harmonizer:entity/harmonizer/behaivor/targeting
  execute as @r[distance=..80,gamemode=!creative,gamemode=!spectator] run return run function ch_harmonizer:entity/harmonizer/behaivor/targeting
 # ターゲットが見つからない場合はアイドル状態へ
  function ch_harmonizer:entity/harmonizer/behaivor/idle/start
