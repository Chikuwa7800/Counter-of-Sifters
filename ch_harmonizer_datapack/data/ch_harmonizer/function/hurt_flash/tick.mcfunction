#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:hurt_flash/tick
#||
#||    # function
#||        @ch_harmonizer:entity/baby_sentinel/tick
#||        @ch_harmonizer:entity/crested_sentinel/tick
#||        @ch_harmonizer:entity/floaty_sentinel/tick
#||        @ch_harmonizer:entity/groobler_sentinel/tick
#||        @ch_harmonizer:entity/harmonizer/tick
#||        @ch_harmonizer:entity/wild_sentinel/tick
#||
#|| ------ End ------ ||#
scoreboard players add @s ch_harmonizer.hurt_flash 1
$execute if score @s ch_harmonizer.hurt_flash matches 10.. run function $(model)/variants/default/apply
$execute if score @s ch_harmonizer.hurt_flash matches 10.. if entity @s[tag=ch_harmonizer.root.condition.enraged] run function $(model)/variants/enraged/apply
$execute if score @s ch_harmonizer.hurt_flash matches 10.. if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted] run function $(model)/variants/soul_corrupted/apply
$execute if score @s ch_harmonizer.hurt_flash matches 10.. if entity @s[tag=ch_harmonizer.root.animation.buff] if score @s ch_custom_entity.animation.tick matches 50..405 run function $(model)/variants/energy/apply
execute if score @s ch_harmonizer.hurt_flash matches 10.. run tag @s remove ch_harmonizer.root.hurt_flash