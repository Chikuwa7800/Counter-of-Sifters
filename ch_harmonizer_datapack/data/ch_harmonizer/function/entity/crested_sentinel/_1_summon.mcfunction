#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/crested_sentinel/_1_summon
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/roar/summon_crested_sentinel
#||
#|| ------ End ------ ||#
function ch_custom_entity:summon {"tag0":"ch_harmonizer.sifters","tag1":"ch_harmonizer.sifters_without_harmonizer","model":"z_ch_harmonizer_model:crested_sentinel","root_tag":"z_ch_harmonizer_model.crested_sentinel.root","collision_tag":"ch_crested_sentinel.collision","max_health":17,"health":17,"tick":"ch_harmonizer:entity/crested_sentinel/tick","death":"ch_harmonizer:entity/crested_sentinel/animation/death/play with entity @s data","behavior":"custom","circulation_count":0,"behaive_1":"ch_harmonizer:entity/crested_sentinel/behaivor/main with entity @s data","behaive_2":"","hurt":"ch_harmonizer:entity/crested_sentinel/behaivor/hurt"}
summon piglin ~ ~ ~ {Tags:["ch_crested_sentinel.ai"]}
execute as @n[type=piglin,tag=ch_crested_sentinel.ai,distance=..0.001] run function ch_harmonizer:entity/crested_sentinel/summon_ai with entity @n[tag=z_ch_harmonizer_model.crested_sentinel.root] data
execute as @n[tag=z_ch_harmonizer_model.crested_sentinel.root] at @s run function ch_harmonizer:entity/crested_sentinel/behaivor/idle/start
scoreboard players set @n[tag=z_ch_harmonizer_model.crested_sentinel.root] ch_harmonizer.poise 1000
