#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:player/advancements/tamed_harmonizer
#||
#||    # function
#||        @ch_harmonizer:player/tame/success/main
#||
#|| ------ End ------ ||#
$tag @s remove ch_harmonizer.player.attacked_to_harmonizer.$(id)
$advancement grant @p[scores={eii.entity_id=$(owner)}] only husbandry/tame_an_animal
$advancement grant @p[scores={eii.entity_id=$(owner)}] only ch_harmonizer:tame_harmonzier