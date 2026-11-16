#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/move/movement
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/move/movement
#||        @ch_harmonizer:entity/harmonizer/animation/move/tick
#||
#|| ------ End ------ ||#
## 移動
 # 移動処理
   function ch_harmonizer:entity/harmonizer/animation/move/match_height with entity @s data
  # ブロックあるかないか確認して移動
  execute unless entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Speed] run function ch_harmonizer:entity/harmonizer/animation/move/check_move with entity @s data."move"
  execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Speed] run function ch_harmonizer:entity/harmonizer/animation/move/check_move_fast with entity @s data."move"

  # 再帰
    scoreboard players add @s ch_harmonizer.movement_rerun 1
    execute if score @s ch_harmonizer.movement_rerun matches ..3 run return run function ch_harmonizer:entity/harmonizer/animation/move/movement
    scoreboard players reset ch_harmonizer.movement_rerun