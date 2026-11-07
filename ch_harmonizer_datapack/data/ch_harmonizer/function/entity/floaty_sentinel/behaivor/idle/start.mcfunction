#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/behaivor/idle/start
#||
#||    # function
#||        @ch_harmonizer:entity/floaty_sentinel/behaivor/set_target
#||        @ch_harmonizer:entity/floaty_sentinel/_1_summon
#||
#|| ------ End ------ ||#
execute if entity @s[tag=ch_harmonizer.root.behaive.idle] run return fail
function ch_harmonizer:entity/floaty_sentinel/animation/reset
tag @s add ch_harmonizer.root.behaive.idle
tag @s add ch_custom_entity.behaving
tag @s remove ch_harmonizer.root.has_permanent_target