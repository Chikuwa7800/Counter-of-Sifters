#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/animation/move/movement
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/animation/move/movement
#||        @ch_harmonizer:entity/floaty_sentinel/animation/move/tick
#||
#|| ------ End ------ ||#
## 移動
 # 移動処理
   function ch_harmonizer:entity/floaty_sentinel/animation/move/match_height with entity @s data
  # ブロックあるかないか確認して移動
   #予測で行ける？
    $execute at @s positioned ^ ^ ^1.25 positioned ~ ~$(height) ~ if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~1 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~2 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~3 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~4 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~5 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~6 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~7 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~8 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~9 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~10 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~11 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ^ ^ ^-2.25 #ch_harmonizer:no_collision_exclude_liquid \
    if block ^ ^ ^-1.25 #ch_harmonizer:no_collision_exclude_liquid \
    if block ^ ^ ^-0.25 #ch_harmonizer:no_collision_exclude_liquid \
    positioned ^ ^ ^-1 \
    run function ch_harmonizer:entity/floaty_sentinel/animation/move/forward with entity @s data."move"
   #予測無しなら行ける？
    execute if entity @s[tag=!ch_harmonizer.root.behaive.could_move_forward] at @s positioned ^ ^ ^1.25 positioned ~ ~ ~ if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~1 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~2 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~3 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~4 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~5 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~6 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~7 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~8 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~9 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~10 ~ #ch_harmonizer:no_collision_exclude_liquid \
    if block ~ ~11 ~ #ch_harmonizer:no_collision_exclude_liquid \
    positioned ^ ^ ^-1 \
    run function ch_harmonizer:entity/floaty_sentinel/animation/move/forward with entity @s data."move"
   #だめかぁ
    execute if entity @s[tag=!ch_harmonizer.root.behaive.could_move_forward] if block ~ ~11.125 ~ #ch_harmonizer:no_collision_exclude_liquid run tp ~ ~0.125 ~
    tag @s remove ch_harmonizer.root.behaive.could_move_forward

  # 再帰
    scoreboard players add @s ch_harmonizer.movement_rerun 1
    execute if score @s ch_harmonizer.movement_rerun matches ..3 run return run function ch_harmonizer:entity/floaty_sentinel/animation/move/movement
    scoreboard players reset ch_harmonizer.movement_rerun