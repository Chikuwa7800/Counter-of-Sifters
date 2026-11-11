#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/animation/buff/buff_to_sifter/confirm
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/buff/tick
#||
#|| ------ End ------ ||#
$execute unless entity @s[tag=ch_harmonizer.root.has_owner] as @e[tag=ch_harmonizer.sifters_without_harmonizer,tag=!ch_harmonizer.root.has_owner,distance=0.01..20,limit=5,sort=nearest] unless score @s ch_harm_eii.entity_id matches $(id) at @s run function ch_harmonizer:entity/harmonizer/animation/buff/buff_to_sifter/regenation with entity @n[tag=z_ch_harmonizer_model.harmonizer.root,scores={ch_harm_eii.entity_id=$(id)}] data
execute unless entity @s[tag=ch_harmonizer.root.has_owner] run return fail
$execute if entity @s[tag=ch_harmonizer.root.has_owner] as @e[distance=0.01..20,limit=5,sort=nearest,tag=ch_harmonizer.is_tamed] at @s run function ch_harmonizer:entity/harmonizer/animation/buff/buff_to_sifter/regenation with entity @n[tag=z_ch_harmonizer_model.harmonizer.root,scores={ch_harm_eii.entity_id=$(id)}] data
$execute if entity @s[tag=ch_harmonizer.root.has_owner] as @a[distance=0.01..20,limit=5,sort=nearest] if score @s ch_harm_eii.entity_id matches $(tamed_by) at @s run function ch_harmonizer:entity/harmonizer/animation/buff/buff_to_sifter/regenation with entity @n[tag=z_ch_harmonizer_model.harmonizer.root,scores={ch_harm_eii.entity_id=$(id)}] data
