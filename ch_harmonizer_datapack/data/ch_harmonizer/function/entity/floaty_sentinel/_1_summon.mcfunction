#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/floaty_sentinel/_1_summon
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/animation/roar/summon_floaty_sentinel
#||
#|| ------ End ------ ||#
function ch_custom_entity:summon {"tag0":"ch_harmonizer.sifters","tag1":"ch_harmonizer.sifters_without_harmonizer","model":"z_ch_harmonizer_model:floaty_sentinel","root_tag":"z_ch_harmonizer_model.floaty_sentinel.root","collision_tag":"ch_floaty_sentinel.collision","max_health":12,"health":12,"tick":"ch_harmonizer:entity/floaty_sentinel/tick","death":"ch_harmonizer:entity/floaty_sentinel/animation/death/play with entity @s data","behavior":"custom","circulation_count":0,"behaive_1":"ch_harmonizer:entity/floaty_sentinel/behaivor/random_root with entity @s data","behaive_2":"","hurt":"ch_harmonizer:entity/floaty_sentinel/behaivor/hurt"}
execute as @n[tag=z_ch_harmonizer_model.floaty_sentinel.root] at @s run function ch_harmonizer:entity/floaty_sentinel/behaivor/idle/start
scoreboard players set @n[tag=z_ch_harmonizer_model.floaty_sentinel.root] ch_harmonizer.poise 900