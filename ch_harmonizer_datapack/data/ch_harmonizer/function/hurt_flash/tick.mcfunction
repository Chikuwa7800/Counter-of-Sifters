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
$execute if score @s ch_harmonizer.hurt_flash matches 10.. run function ch_harmonizer:hurt_flash/default {"model":"$(model)"}
execute if score @s ch_harmonizer.hurt_flash matches 10.. run tag @s remove ch_harmonizer.root.hurt_flash