function ch_harmonizer:item/lift_wand/cannot_use/check
scoreboard players reset @s ch_harmonizer.player.use_lift_wand
scoreboard players set @s ch_harmonizer.player.cooldown_lift_wand 6000
execute summon area_effect_cloud run function ch_harmonizer:item/lift_wand/set_entity_id
execute anchored eyes positioned ^ ^ ^0.1 run function ch_harmonizer:item/lift_wand/rerun_for_summon