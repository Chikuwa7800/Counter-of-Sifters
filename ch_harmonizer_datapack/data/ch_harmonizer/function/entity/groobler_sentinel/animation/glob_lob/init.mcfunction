#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/init
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/summon
#||
#|| ------ End ------ ||#
$data merge entity @s {teleport_duration:1,item:{id:"acacia_button",components:{"item_model":"ch_harmonizer:glob_lob"}},data:{"owner":"$(id)","target":"$(targeting_id)","angle":10},Tags:["ch_groobler_sentinel.glob_lob"],brightness:{block:15,sky:15}}
$execute facing entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] feet run rotate @s ~ ~-60
$scoreboard players set @s ch_harm_eii.entity_id $(id)
scoreboard players set @s ch_harmonizer.check_distance 1
$execute store result entity @s data."set_y" double 1 run data get entity @e[scores={ch_harm_eii.entity_id=$(targeting_id)},limit=1] Pos[1] 1
execute at @s run function ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/check_distance with entity @s data
