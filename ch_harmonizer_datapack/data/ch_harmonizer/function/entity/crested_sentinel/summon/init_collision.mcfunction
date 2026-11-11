#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/summon/init_collision
#||
#||    # function
#||        @z_ch_harmonizer_model:crested_sentinel/zzz/summon/on_summon/custom_locator_collision_entity
#||
#|| ------ End ------ ||#
data merge entity @s {Silent:1b,NoAI:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:scale",base:1.35},{id:"max_health",base:1000}],active_effects:[{id:"minecraft:invisibility",amplifier:0,duration:-1,show_particles:0b,show_icon:0b,ambient:0b}],Health:1000f,DeathTime:19,drop_chances:{saddle:0}}
item replace entity @s saddle with saddle[enchantments={"ch_harmonizer:sifter":1}]
data merge entity @s {CustomName:{translate:"entity.ch_harmonizer.crested_sentinel"},CustomNameVisible: false}
scoreboard players operation @s ch_harm_eii.entity_id = @n[tag=z_ch_harmonizer_model.crested_sentinel.root] ch_harm_eii.entity_id
execute store result entity @s data."id" int 1 run scoreboard players get @n[tag=z_ch_harmonizer_model.crested_sentinel.root] ch_harm_eii.entity_id
scoreboard players operation @s ch_harm.bullet.entity_id = @n[tag=z_ch_harmonizer_model.crested_sentinel.root] ch_harm.bullet.entity_id
execute store result entity @s data."bullet_id" int 1 run scoreboard players get @n[tag=z_ch_harmonizer_model.crested_sentinel.root] ch_harm.bullet.entity_id
tag @s add ch_crested_sentinel.collision
tag @s add ch_sentinels.collision
$team add ch_harmonizer.crested_sentinel.$(id)
$team modify ch_harmonizer.crested_sentinel.$(id) collisionRule never
$team join ch_harmonizer.crested_sentinel.$(id) @s