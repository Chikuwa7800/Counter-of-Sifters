#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/check_distance
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/init
#||
#|| ------ End ------ ||#
$execute positioned ~ $(set_y) ~ facing entity @e[scores={ch_harm_eii.entity_id=$(target)},limit=1] feet run function ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/check_distance_rerun with entity @s data