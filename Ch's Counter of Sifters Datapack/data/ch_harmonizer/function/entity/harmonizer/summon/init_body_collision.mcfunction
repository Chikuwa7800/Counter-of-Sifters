#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/summon/init_body_collision
#||
#||    # function
#||        @z_ch_harmonizer_model:harmonizer/zzz/summon/on_summon/custom_locator_collision_body
#||
#|| ------ End ------ ||#
data merge entity @s {Silent:1b,PersistenceRequired:1b,NoAI:1b,CanPickUpLoot:false,attributes:[{id:"minecraft:scale",base:9.5},{id:"max_health",base:1000}],active_effects:[{id:"minecraft:invisibility",amplifier:0,duration:-1,show_particles:0b,show_icon:0b,ambient:0b}],Health:1000f,DeathTime:19,drop_chances:{saddle:0}}
item replace entity @s saddle with saddle[enchantments={"ch_harmonizer:harmonizer":1}]
data merge entity @s {CustomName:{translate:"entity.ch_harmonizer.harmonizer"},CustomNameVisible: false}
scoreboard players operation @s ch_harm_eii.entity_id = @n[tag=z_ch_harmonizer_model.harmonizer.root] ch_harm_eii.entity_id
execute store result entity @s data."id" int 1 run scoreboard players get @n[tag=z_ch_harmonizer_model.harmonizer.root] ch_harm_eii.entity_id
scoreboard players operation @s ch_harm.bullet.entity_id = @n[tag=z_ch_harmonizer_model.harmonizer.root] ch_harm.bullet.entity_id
execute store result entity @s data."bullet_id" int 1 run scoreboard players get @n[tag=z_ch_harmonizer_model.harmonizer.root] ch_harm.bullet.entity_id
$team add ch_harmonizer.harmonizer.$(id)
$team modify ch_harmonizer.harmonizer.$(id) seeFriendlyInvisibles false
$team modify ch_harmonizer.harmonizer.$(id) collisionRule always
$team modify ch_harmonizer.harmonizer.$(id) nametagVisibility never
$team modify ch_harmonizer.harmonizer.$(id) deathMessageVisibility never
$team join ch_harmonizer.harmonizer.$(id) @s
tag @s add ch_harmonizer.collision
$tag @s add ch_harmonizer.collision.$(id)
tag @s add ch_sentinels.collision
tag @s add ch_harmonizer.root.untamed