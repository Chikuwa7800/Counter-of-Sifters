#|| --- CrossRefs --- ||#
#|| @ch_custom_entity:load
#||
#||    # tags/function
#||        @minecraft:load
#||
#|| ------ End ------ ||#
scoreboard objectives add ch_custom_entity.animation.tick dummy
scoreboard objectives add ch_custom_entity.health.max dummy
scoreboard objectives add ch_custom_entity.health.now dummy
scoreboard objectives add ch_custom_entity.health.collision dummy
scoreboard objectives add ch_custom_entity.health.collision_damage dummy
scoreboard objectives add ch_custom_entity.number dummy
scoreboard players set $ch.number.1000 ch_custom_entity.number 1000
scoreboard objectives add ch_custom_entity.hurted_damage dummy

scoreboard objectives add ch_custom_entity.behavior.count dummy