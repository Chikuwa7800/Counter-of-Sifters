#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/move_to_owner/movement
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/move_to_owner/movement
#||        @ch_harmonizer:entity/harmonizer/animation/move_to_owner/tick
#||
#|| ------ End ------ ||#
## 移動
 # 移動処理
   function ch_harmonizer:entity/harmonizer/animation/move_to_owner/match_height with entity @s data
  # ブロックあるかないか確認して移動
  function ch_harmonizer:entity/harmonizer/animation/move_to_owner/check_move with entity @s data."move_to_owner"

  # 再帰
    scoreboard players add @s ch_harmonizer.movement_rerun 1
    execute if score @s ch_harmonizer.movement_rerun matches ..3 run return run function ch_harmonizer:entity/harmonizer/animation/move_to_owner/movement
    scoreboard players reset ch_harmonizer.movement_rerun