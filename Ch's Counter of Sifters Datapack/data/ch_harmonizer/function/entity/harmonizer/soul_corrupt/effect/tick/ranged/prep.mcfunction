#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/prep
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/check
#||
#|| ------ End ------ ||#
playsound ch_harmonizer:entity.harmonizer.soul_corrupted.reverse hostile @a ~ ~ ~ 2 1
summon marker ~ ~ ~ {Tags:["ch_harmonizer.motion_marker"]}
execute if entity @s[type=#minecraft:arrows] run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/arrow
execute if entity @s[type=fireball] run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/fireball
execute if entity @s[type=firework_rocket] run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/firework_rocket
execute if entity @s[type=small_fireball] run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/small_fireball
execute if entity @s[type=wither_skull] run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/wither_skull
execute if entity @s[type=lingering_potion] run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/potions {"type":"lingering"}
execute if entity @s[type=splash_potion] run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/potions {"type":"splash"}
execute if entity @s[type=wind_charge] run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/others {"projectile":"wind_charge"}
execute if entity @s[type=breeze_wind_charge] run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/others {"projectile":"breeze_wind_charge"}
execute if entity @s[type=dragon_fireball] run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/others {"projectile":"dragon_fireball"}
execute if entity @s[type=snowball] run return run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/others {"projectile":"snowball"}
execute if entity @s[type=egg] run function ch_harmonizer:entity/harmonizer/soul_corrupt/effect/tick/ranged/reflect/others {"projectile":"egg"}
