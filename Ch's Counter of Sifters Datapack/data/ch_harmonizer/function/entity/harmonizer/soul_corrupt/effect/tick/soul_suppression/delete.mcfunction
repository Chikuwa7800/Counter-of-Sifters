#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_suppression/delete
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_suppression/check
#||
#|| ------ End ------ ||#
function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/soul_suppression/protect
kill @s[type=#ch_harmonizer:delete_projectile]
tag @s add ch_harmonizer.reflected
data merge entity @s[type=!firework_rocket] {Motion:[0,0,0]}
data merge entity @s {LifeTime:0}