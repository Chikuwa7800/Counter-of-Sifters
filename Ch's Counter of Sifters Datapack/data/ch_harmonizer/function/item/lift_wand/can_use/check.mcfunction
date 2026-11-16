#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:item/lift_wand/can_use/check
#||
#||    # function
#||        @ch_harmonizer:item/lift_wand/use
#||
#|| ------ End ------ ||#
execute if predicate ch_harmonizer:has_lift_wand_in_mainhand_cannotuse run function ch_harmonizer:item/lift_wand/can_use/mainhand
execute if predicate ch_harmonizer:has_lift_wand_in_offhand_cannotuse run function ch_harmonizer:item/lift_wand/can_use/offhand