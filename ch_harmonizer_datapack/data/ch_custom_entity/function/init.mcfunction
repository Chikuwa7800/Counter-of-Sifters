#|| --- CrossRefs --- ||#
#|| @ch_custom_entity:init
#||
#||    # function
#||        @ch_custom_entity:summon
#||
#|| ------ End ------ ||#
$data merge entity @s {data:{"max_health":"$(max_health)","first_health":"$(health)","model":"$(model)","root_tag":"$(root_tag)","collision_tag":"$(collision_tag)","max_health":$(max_health),"health":$(health),"tick":"$(tick)","death":"$(death)","behavior":"$(behavior)","circulation_count":$(circulation_count),"behaive_1":"$(behaive_1)","behaive_2":"$(behaive_2)","hurt":"$(hurt)","targeting_id":"2147483647"}}

$scoreboard players set @s ch_custom_entity.health.max $(max_health)
$scoreboard players set @s ch_custom_entity.health.now $(health)
tag @s add ch_custom_entity.root
$tag @s add $(tag0)
$tag @s add $(tag1)
$execute as @e[tag=$(collision_tag)] if score @s ch_harm_eii.entity_id = @n[tag=$(root_tag)] ch_harm_eii.entity_id run tag @s add ch_custom_entity.collision
