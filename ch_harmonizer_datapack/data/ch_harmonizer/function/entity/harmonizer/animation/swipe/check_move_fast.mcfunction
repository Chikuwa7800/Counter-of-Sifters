#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/swipe/check_move_fast
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/swipe/movement
#||
#|| ------ End ------ ||#
#予測で行ける？
    $execute at @s positioned ^ ^ ^$(move_sign)2 positioned ^ ^ ^$(move_sign)$(move_for) positioned ~ ~$(height) ~ if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid \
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
    positioned ^ ^ ^-2 \
    run function ch_harmonizer:entity/harmonizer/animation/move/forward with entity @s data."move"
   #予測無しなら行ける？
    $execute if entity @s[tag=!ch_harmonizer.root.behaive.could_move_forward] at @s positioned ^ ^ ^$(move_sign)2 positioned ^ ^ ^$(move_sign)$(move_for) if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid \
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
    positioned ^ ^ ^-2 \
    run function ch_harmonizer:entity/harmonizer/animation/move/forward with entity @s data."move"
   #だめかぁ
    execute if entity @s[tag=!ch_harmonizer.root.behaive.could_move_forward] if block ~ ~11.125 ~ #ch_harmonizer:no_collision_exclude_liquid run tp ~ ~0.125 ~
    tag @s remove ch_harmonizer.root.behaive.could_move_forward