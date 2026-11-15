#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/summon
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/tick
#||
#|| ------ End ------ ||#
$execute rotated as @s positioned ^ ^ ^0.1 rotated ~ 0 summon item_display run function ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/init with entity @n[tag=z_ch_harmonizer_model.groobler_sentinel.root,scores={ch_harm_eii.entity_id=$(id)}] data
playsound item.crossbow.shoot hostile @a ~ ~ ~ 1 2
