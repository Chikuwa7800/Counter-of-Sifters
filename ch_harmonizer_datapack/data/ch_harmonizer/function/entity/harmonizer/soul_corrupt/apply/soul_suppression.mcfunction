#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/soul_corrupt/apply/soul_suppression
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/select
#||        @ch_harmonizer:entity/harmonizer/soul_corrupt/select_all
#||
#|| ------ End ------ ||#
tag @s add ch_harmonizer.root.condition.soul_corrupted.SoulSuppression
data modify entity @s data."soul_enchant" set value "SoulSuppression"
summon item_display ~ ~ ~ {"item":{id:"acacia_button",components:{"item_model":"ch_harmonizer:soul_suppression"}},Tags:["ch_harmonizer.complex_particle","ch_harmonizer.complex_particle.soul_suppression"],view_range:10,brightness:{block:15,sky:15},transformation:{left_rotation:[0,0,0,1],right_rotation:[0,0,0,1],scale:[3,5,3],translation:[0,5,0]}}
execute on passengers run ride @n[tag=ch_harmonizer.complex_particle.soul_suppression] mount @s[tag=z_ch_harmonizer_model.harmonizer.node.first_joint18]
$scoreboard players set @n[tag=ch_harmonizer.complex_particle.soul_suppression] ch_harm_eii.entity_id $(id)
data modify entity @s data."soul_enchant_value" set value "0"
return 1