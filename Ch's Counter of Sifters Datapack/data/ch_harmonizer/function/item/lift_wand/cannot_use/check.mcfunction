#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:item/lift_wand/cannot_use/check
#||
#||    # function
#||        @ch_harmonizer:item/lift_wand/use
#||        @ch_harmonizer:item/lift_wand/used
#||
#|| ------ End ------ ||#
function ch_harmonizer:item/lift_wand/reset
execute if predicate ch_harmonizer:has_lift_wand_in_mainhand run function ch_harmonizer:item/lift_wand/cannot_use/mainhand
execute if predicate ch_harmonizer:has_lift_wand_in_offhand run function ch_harmonizer:item/lift_wand/cannot_use/offhand