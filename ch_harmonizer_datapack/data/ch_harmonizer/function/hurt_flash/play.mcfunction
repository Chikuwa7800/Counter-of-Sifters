#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:hurt_flash/play
#||
#||    # function
#||        @ch_harmonizer:entity/baby_sentinel/behaivor/hurt
#||        @ch_harmonizer:entity/crested_sentinel/behaivor/hurt
#||        @ch_harmonizer:entity/floaty_sentinel/behaivor/hurt
#||        @ch_harmonizer:entity/groobler_sentinel/behaivor/hurt
#||        @ch_harmonizer:entity/harmonizer/behaivor/hurt
#||        @ch_harmonizer:entity/wild_sentinel/behaivor/hurt
#||
#|| ------ End ------ ||#
scoreboard players set @s ch_harmonizer.hurt_flash 0
tag @s add ch_harmonizer.root.hurt_flash
$execute unless entity @s[tag=ch_harmonizer.root.condition.soul_corrupted] run function $(model)/variants/hurt/apply
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted] run function z_ch_harmonizer_model:harmonizer/variants/hurt_soul_corrupt/apply