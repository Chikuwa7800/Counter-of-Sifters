#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/behaivor/random
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/behaivor/attack
#||        @ch_harmonizer:entity/harmonizer/behaivor/random_root
#||        @ch_harmonizer:entity/harmonizer/behaivor/special
#||
#|| ------ End ------ ||#
execute if entity @s[tag=ch_harmonizer.root.has_owner] store result score @s ch_harmonizer.random run return run random value 1..2
$execute if entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1,type=player] store result score @s ch_harmonizer.random run return run random value 1..2
execute store result score @s ch_harmonizer.random run random value 1..3