#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:player/if_function_for_class/2_soldier
#||
#||    # function
#||        @ch_harmonizer:player/check_class
#||
#|| ------ End ------ ||#
execute unless predicate ch_harmonizer:player_class/1_beginner run return fail
execute store result score @s ch_harmonizer.player.armor run attribute @s armor get 100
execute if score @s ch_harmonizer.player.armor matches 1500.. run return 1