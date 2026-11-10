#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/summon_ai
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/_1_summon
#||
#|| ------ End ------ ||#
data merge entity @s {Invulnerable:true,IsBaby:false,CanPickUpLoot:false,IsImmuneToZombification:true,CannotHunt:1b,Brain:{memories:{universal_anger:{value:false,ttl:0},"admiring_disabled":{value:true,ttl:2147483647}}},Silent:1b,PersistenceRequired:1b,attributes:[{id:"minecraft:scale",base:0},{id:"max_health",base:1000},{id:"attack_damage",base:0},{"id":"movement_speed",base:0.3}],active_effects:[{id:"minecraft:invisibility",amplifier:0,duration:-1,show_particles:0b,show_icon:0b,ambient:0b},{id:"minecraft:weakness",amplifier:50,duration:-1,show_particles:0b,show_icon:0b,ambient:0b},{id:"minecraft:resistance",amplifier:50,duration:-1,show_particles:0b,show_icon:0b,ambient:0b}],Health:1000f,DeathTime:19,DeathLootTable:"",drop_chances:{saddle:0,mainhand:0,chest:0,feet:0,head:0,legs:0,offhand:0}}
attribute @s follow_range base set 32
item replace entity @s weapon.mainhand with acacia_button[attack_range={max_reach:0,min_reach:1},item_model="air"]
scoreboard players operation @s ch_harm_eii.entity_id = @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] ch_harm_eii.entity_id
execute store result entity @s data."id" int 1 run scoreboard players get @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] ch_harm_eii.entity_id
ride @n[tag=z_ch_harmonizer_model.groobler_sentinel.root] mount @s
tag @s add ch_harmonizer.custom_ai
$team join ch_harmonizer.groobler_sentinel.$(id) @s