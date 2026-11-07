#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/swipe/movement
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/swipe/movement
#||        @ch_harmonizer:entity/harmonizer/animation/swipe/tick
#||
#|| ------ End ------ ||#
## 移動
 # 何ブロック進む？
  $data modify entity @s data."move_swipe"."move_for" set value $(block)
  $data modify entity @s data."move_swipe"."move_sign" set value "$(sign)"
  $data modify entity @s data."move_swipe"."move_sign_inversed" set value "$(sign_inversed)"

 # 移動処理
   function ch_harmonizer:entity/harmonizer/animation/swipe/match_height with entity @s data

  # ブロックあるかないか確認して移動
  execute unless entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Speed] run function ch_harmonizer:entity/harmonizer/animation/swipe/check_move with entity @s data."move_swipe"
  execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted.Speed] run function ch_harmonizer:entity/harmonizer/animation/swipe/check_move_fast with entity @s data."move_swipe"

  # 再帰
    scoreboard players add @s ch_harmonizer.movement_rerun 1
    execute if score @s ch_harmonizer.movement_rerun matches ..3 run return run function ch_harmonizer:entity/harmonizer/animation/swipe/movement
    scoreboard players reset ch_harmonizer.movement_rerun