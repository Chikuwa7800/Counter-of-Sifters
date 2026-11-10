#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/has_owner
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/tick
#||
#|| ------ End ------ ||#
$execute as @e[type=#ch_harmonizer:can_target_player,distance=..40,tag=!ch_harmonizer.is_violence.$(id),tag=!ch_sentinels.collision,tag=!ch_harmonizer.custom_ai] unless score @s ch_harm_eii.entity_id matches $(id) at @s on target if score @s ch_harm_eii.entity_id matches $(tamed_by) run tag @n[type=#ch_harmonizer:can_target_player,tag=!ch_sentinels.collision] add ch_harmonizer.is_violence.$(id)
$execute as @e[distance=..40,tag=ch_sentinels.collision] unless score @s ch_harm_eii.entity_id matches $(id) at @s if score @s ch_harmonizer.target.id matches $(tamed_by) run tag @n[tag=ch_sentinels.collision] add ch_harmonizer.is_violence.$(id)

$execute if entity @a[scores={ch_harm_eii.entity_id=$(tamed_by)},predicate=ch_harmonizer:has_echo_shard] if score @s ch_harmonizer.harmonizer_amount matches 2.. on passengers run data modify entity @s Glowing set value true
$execute if entity @a[scores={ch_harm_eii.entity_id=$(tamed_by)},predicate=ch_harmonizer:has_echo_shard] unless score @s ch_harmonizer.harmonizer_amount matches 2.. on passengers run data modify entity @s Glowing set value false
$execute if entity @a[scores={ch_harm_eii.entity_id=$(tamed_by)},predicate=!ch_harmonizer:has_echo_shard] on passengers run data modify entity @s Glowing set value false

$execute unless entity @a[scores={ch_harm_eii.entity_id=$(tamed_by)}] run return fail
$execute if entity @a[scores={ch_harm_eii.entity_id=$(tamed_by)},predicate=!ch_harmonizer:has_echo_shard] run return fail
$execute if entity @a[scores={ch_harm_eii.entity_id=$(tamed_by)},distance=32..] run return fail
$execute as @a[scores={ch_harm_eii.entity_id=$(tamed_by)},distance=..32,predicate=ch_harmonizer:has_echo_shard] unless predicate \
{\
    "type":"entity_properties",\
    entity:"this",\
    predicate:{\
        "type_specific/player":{\
            input:{\
                sneak:true\
            },\
            "looking_at":{\
                "entity_tags":{\
                    "all_of":[\
                    "ch_harmonizer.collision",\
                    "ch_harmonizer.collision.$(id)"\
                    ]\
                }\
            }\
        }\
    }\
} run return fail
execute if entity @s[tag=!ch_harmonizer.root.animation.sit] run return run function ch_harmonizer:entity/harmonizer/animation/sit/play
execute if entity @s[tag=ch_harmonizer.root.animation.sit_loop] run function ch_harmonizer:entity/harmonizer/animation/sit/end_play
