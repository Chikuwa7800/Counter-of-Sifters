#|| --- CrossRefs --- ||#
#|| @ch_custom_entity:init
#||
#||    # function
#||        @ch_custom_entity:summon
#||
#|| ------ End ------ ||#
$data merge entity @s {data:{"root_tag":"$(root_tag)","collision_tag":"$(collision_tag)","max_health":$(max_health),"health":$(health),"tick":"$(tick)","death":"$(death)","behavior":"$(behavior)","circulation_count":$(circulation_count),"behaive_1":"$(behaive_1)","behaive_2":"$(behaive_2)","hurt":"$(hurt)"}}
$scoreboard players set @s ch_custom_entity.health.max $(max_health)
$scoreboard players set @s ch_custom_entity.health.now $(health)
tag @s add ch_custom_entity.root
$tag @s add ch_custom_entity.root.$(tags)
$execute as @e[tag=$(collision_tag)] if score @s eii.entity_id = @n[tag=$(root_tag)] eii.entity_id run tag @s add ch_custom_entity.collision
