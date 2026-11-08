#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:item/lift_wand/used
#||
#||    # function
#||        @ch_harmonizer:item/lift_wand/use
#||
#|| ------ End ------ ||#
function ch_harmonizer:item/lift_wand/cannot_use/check
experience add @s -160 points
scoreboard players reset @s ch_harmonizer.player.use_lift_wand
scoreboard players set @s ch_harmonizer.player.cooldown_lift_wand 6000
execute anchored eyes positioned ^ ^ ^0.1 run function ch_harmonizer:item/lift_wand/rerun_for_summon