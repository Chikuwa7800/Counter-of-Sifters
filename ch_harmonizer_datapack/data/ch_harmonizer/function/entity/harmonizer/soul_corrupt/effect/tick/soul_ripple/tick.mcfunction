#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_ripple/tick
#||
#||    # function
#||        @ch_harmonizer:complex_particle/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_custom_entity.animation.tick 1
$execute positioned ^-2 ^ ^3.9 positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0,dy=0,dz=0,type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision] positioned ~0.5 ~0.5 ~0.5 positioned ^ ^ ^-3.9 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_ripple/damage {"id":"$(id)"}
$execute positioned ^-1 ^ ^3.9 positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0,dy=0,dz=0,type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision] positioned ~0.5 ~0.5 ~0.5 positioned ^ ^ ^-3.9 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_ripple/damage {"id":"$(id)"}
$execute positioned ^ ^ ^3.9 positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0,dy=0,dz=0,type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision] positioned ~0.5 ~0.5 ~0.5 positioned ^ ^ ^-3.9 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_ripple/damage {"id":"$(id)"}
$execute positioned ^1 ^ ^3.9 positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0,dy=0,dz=0,type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision] positioned ~0.5 ~0.5 ~0.5 positioned ^ ^ ^-3.9 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_ripple/damage {"id":"$(id)"}
$execute positioned ^2 ^ ^3.9 positioned ~-0.5 ~-0.5 ~-0.5 as @e[dx=0,dy=0,dz=0,type=!#ch_harm_bullet_sample:cannot_hurt_entities,tag=!ch_sentinels.collision] positioned ~0.5 ~0.5 ~0.5 positioned ^ ^ ^-3.9 run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_ripple/damage {"id":"$(id)"}
tp @s ^ ^ ^0.25
execute rotated ~-35 0 positioned ^ ^ ^4 run particle wax_on ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~-35 0 positioned ^ ^ ^4 run particle scrape ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~-30 0 positioned ^ ^ ^4 run particle wax_on ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~-30 0 positioned ^ ^ ^4 run particle scrape ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~-25 0 positioned ^ ^ ^4 run particle wax_on ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~-25 0 positioned ^ ^ ^4 run particle scrape ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~-20 0 positioned ^ ^ ^4 run particle wax_on ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~-20 0 positioned ^ ^ ^4 run particle scrape ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~-15 0 positioned ^ ^ ^4 run particle wax_on ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~-15 0 positioned ^ ^ ^4 run particle scrape ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~-10 0 positioned ^ ^ ^4 run particle wax_on ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~-10 0 positioned ^ ^ ^4 run particle scrape ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~-5 0 positioned ^ ^ ^4 run particle wax_on ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~-5 0 positioned ^ ^ ^4 run particle scrape ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~ 0 positioned ^ ^ ^4 run particle wax_on ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~ 0 positioned ^ ^ ^4 run particle scrape ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~35 0 positioned ^ ^ ^4 run particle wax_on ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~35 0 positioned ^ ^ ^4 run particle scrape ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~30 0 positioned ^ ^ ^4 run particle wax_on ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~30 0 positioned ^ ^ ^4 run particle scrape ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~25 0 positioned ^ ^ ^4 run particle wax_on ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~25 0 positioned ^ ^ ^4 run particle scrape ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~20 0 positioned ^ ^ ^4 run particle wax_on ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~20 0 positioned ^ ^ ^4 run particle scrape ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~15 0 positioned ^ ^ ^4 run particle wax_on ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~15 0 positioned ^ ^ ^4 run particle scrape ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~10 0 positioned ^ ^ ^4 run particle wax_on ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~10 0 positioned ^ ^ ^4 run particle scrape ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~5 0 positioned ^ ^ ^4 run particle wax_on ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute rotated ~5 0 positioned ^ ^ ^4 run particle scrape ~ ~ ~ 0.025 0.025 0.025 0 2 force
execute if score @s ch_custom_entity.animation.tick matches 30.. run kill @s