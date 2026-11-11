#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:complex_particle/enrage_circle/apply_enrage
#||
#||    # function
#||        @ch_harmonizer:complex_particle/enrage_circle/play
#||
#|| ------ End ------ ||#
$execute if entity @s[tag=!ch_harmonizer.root.condition.soul_corrupted] run function $(model)/variants/enraged/apply
execute if entity @s[tag=ch_harmonizer.root.condition.soul_corrupted] run function z_ch_harmonizer_model:harmonizer/variants/soul_corrupted_enraged/apply
tag @s add ch_harmonizer.root.condition.enraged
playsound ch_harmonizer:entity.sifter.enraged hostile @a ~ ~ ~ 1 1
$execute if entity @s[tag=ch_harmonizer.sifters_without_harmonizer] run return run item replace entity @n[tag=ch_sentinels.collision,scores={ch_harm_eii.entity_id=$(id)}] saddle with saddle[enchantments={"ch_harmonizer:enraged_sifter":1}]
$item replace entity @n[tag=ch_sentinels.collision,tag=aj.global.node.collision_head,scores={ch_harm_eii.entity_id=$(id)}] saddle with saddle[enchantments={"ch_harmonizer:enraged_harmonizer":1}]
$item replace entity @n[tag=ch_sentinels.collision,tag=aj.global.node.collision_body,scores={ch_harm_eii.entity_id=$(id)}] saddle with saddle[enchantments={"ch_harmonizer:enraged_harmonizer":1}]