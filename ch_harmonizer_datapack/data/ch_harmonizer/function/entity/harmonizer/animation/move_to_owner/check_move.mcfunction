#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/move_to_owner/check_move
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/move_to_owner/movement
#||
#|| ------ End ------ ||#
#予測で行ける？
    $execute if entity @a[scores={ch_harm_eii.entity_id=$(tamed_by)},distance=..20] at @s positioned ^ ^ ^2.35 positioned ~ ~$(height) ~ if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid \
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
    if block ^ ^ ^-2.35 #ch_harmonizer:no_collision_exclude_liquid \
    if block ^ ^ ^-1.35 #ch_harmonizer:no_collision_exclude_liquid \
    if block ^ ^ ^-0.35 #ch_harmonizer:no_collision_exclude_liquid \
    positioned ^ ^ ^-2 \
    run return run tp @s ~ ~ ~

    $execute if entity @a[scores={ch_harm_eii.entity_id=$(tamed_by)},distance=20..40] at @s positioned ^ ^ ^2.5 positioned ~ ~$(height) ~ if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid \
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
    if block ^ ^ ^-2.5 #ch_harmonizer:no_collision_exclude_liquid \
    if block ^ ^ ^-1.5 #ch_harmonizer:no_collision_exclude_liquid \
    if block ^ ^ ^-0.5 #ch_harmonizer:no_collision_exclude_liquid \
    positioned ^ ^ ^-2 \
    run return run tp @s ~ ~ ~

    $execute if entity @a[scores={ch_harm_eii.entity_id=$(tamed_by)},distance=40..] at @s positioned ^ ^ ^3 positioned ~ ~$(height) ~ if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid \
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
    if block ^ ^ ^-3 #ch_harmonizer:no_collision_exclude_liquid \
    if block ^ ^ ^-2 #ch_harmonizer:no_collision_exclude_liquid \
    if block ^ ^ ^-1 #ch_harmonizer:no_collision_exclude_liquid \
    positioned ^ ^ ^-2 \
    run return run tp @s ~ ~ ~

   #予測無しなら行ける？
    $execute if entity @a[scores={ch_harm_eii.entity_id=$(tamed_by)},distance=..20] if entity @s[tag=!ch_harmonizer.root.behaive.could_move_forward] at @s positioned ^ ^ ^2.35 positioned ~ ~ ~ if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid \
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
    run return run tp @s ~ ~ ~

    $execute if entity @a[scores={ch_harm_eii.entity_id=$(tamed_by)},distance=20..40] if entity @s[tag=!ch_harmonizer.root.behaive.could_move_forward] at @s positioned ^ ^ ^2.5 positioned ~ ~ ~ if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid \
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
    run return run tp @s ~ ~ ~

    $execute if entity @a[scores={ch_harm_eii.entity_id=$(tamed_by)},distance=40..] if entity @s[tag=!ch_harmonizer.root.behaive.could_move_forward] at @s positioned ^ ^ ^3 positioned ~ ~ ~ if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid \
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
    run return run tp @s ~ ~ ~

   #だめかぁ
    execute if block ~ ~11.125 ~ #ch_harmonizer:no_collision_exclude_liquid run tp ~ ~0.125 ~
