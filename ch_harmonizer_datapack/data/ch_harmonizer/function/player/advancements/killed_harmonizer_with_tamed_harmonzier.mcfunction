#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:player/advancements/killed_harmonizer_with_tamed_harmonzier
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/death/play
#||
#|| ------ End ------ ||#
$execute as @a[tag=ch_harmonizer.player.attacked_to_harmonizer.$(id)] if score @s ch_harm_eii.entity_id = @n[tag=ch_harmonizer.root.has_owner] ch_harmonizer.owner run advancement grant @s only ch_harmonizer:kill_harmonizer_with_tamed_harmonizer