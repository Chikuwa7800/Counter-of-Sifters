#|| --- CrossRefs --- ||#
#|| @ch_custom_entity:summon
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/_1_summon
#||        @ch_harmonizer:entity/wild_sentinel/_1_summon
#||
#|| ------ End ------ ||#
$function $(model)/summon {args:{}}
$execute as @n[tag=$(root_tag)] at @s run function ch_custom_entity:init {"model":"$(model)","root_tag":"$(root_tag)","collision_tag":"$(collision_tag)","tags":"$(tags)","max_health":$(max_health)00,"health":$(health)00,"tick":"$(tick)","death":"$(death)","behavior":"$(behavior)","circulation_count":$(circulation_count),"behaive_1":"$(behaive_1)","behaive_2":"$(behaive_2)","hurt":"$(hurt)"}
