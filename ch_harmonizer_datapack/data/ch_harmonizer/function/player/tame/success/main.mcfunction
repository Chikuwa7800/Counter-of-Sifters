#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:player/tame/success/main
#||
#||    # function
#||        @ch_harmonizer:player/tame/random
#||
#|| ------ End ------ ||#
particle heart ~ ~1 ~ 1 1 1 0 20 force
playsound ch_harmonizer:entity.harmonizer.eat hostile @a ~ ~ ~ 1 1.5
tag @s add ch_harmonizer.root.has_owner
function ch_harmonizer:entity/harmonizer/animation/sit/play
$data modify entity @s data."tamed_by" set value $(owner)
$scoreboard players set @s ch_harmonizer.owner $(owner)
$function ch_harmonizer:player/advancements/tame_harmonizer {"owner":$(owner)}
tag @s remove ch_harmonizer.root.untamed