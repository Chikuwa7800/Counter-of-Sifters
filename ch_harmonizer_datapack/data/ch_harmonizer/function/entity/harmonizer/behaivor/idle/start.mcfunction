#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/idle/start
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/set_target
#||        @ch_harmonizer:entity/harmonizer/_1_summon
#||
#|| ------ End ------ ||#
execute if entity @s[tag=ch_harmonizer.root.behaive.idle] run return fail
function ch_harmonizer:entity/harmonizer/animation/reset
tag @s add ch_harmonizer.root.behaive.idle
tag @s add ch_custom_entity.behaving
tag @s remove ch_harmonizer.root.has_permanent_target
tag @s remove ch_harmonizer.root.has_target
tag @s remove ch_harmonizer.root.has_player_target