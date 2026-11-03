particle heart ~ ~1 ~ 1 1 1 0 20 force
playsound ch_harmonizer:entity.harmonizer.eat hostile @a ~ ~ ~ 1 1.5
tag @s add ch_harmonizer.root.has_owner
$data modify entity @s data."tamed_by" set value $(owner)
$advancement grant @p[scores={eii.entity_id=$(owner)}] only husbandry/tame_an_animal