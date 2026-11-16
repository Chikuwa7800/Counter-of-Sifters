#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/death/tick
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
execute if score @s ch_custom_entity.animation.tick matches ..10 positioned ^ ^ ^-2.25 if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid \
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
    if block ^ ^ ^-0.25 #ch_harmonizer:no_collision_exclude_liquid run tp @s ^ ^ ^2
execute if score @s ch_custom_entity.animation.tick matches 11..20 positioned ^ ^ ^-2.1 if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid \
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
    if block ^ ^ ^-0.25 #ch_harmonizer:no_collision_exclude_liquid run tp @s ^ ^ ^2
execute if score @s ch_custom_entity.animation.tick matches 21..30 positioned ^ ^ ^-2.05 if block ~ ~ ~ #ch_harmonizer:no_collision_exclude_liquid \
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
    if block ^ ^ ^-0.25 #ch_harmonizer:no_collision_exclude_liquid run tp @s ^ ^ ^2
execute if score @s ch_custom_entity.animation.tick matches 32 run function ch_harmonizer:entity/harmonizer/animation/death/remove with entity @s data