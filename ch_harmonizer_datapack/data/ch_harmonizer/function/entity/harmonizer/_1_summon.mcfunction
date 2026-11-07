#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/harmonizer/_1_summon
#||
#||    # function
#||        @ch_harmonizer:entity/harmonizer/about_spawn/type/both
#||        @ch_harmonizer:entity/harmonizer/about_spawn/type/can_summon_floaty_sentinel
#||        @ch_harmonizer:entity/harmonizer/about_spawn/type/normal
#||        @ch_harmonizer:entity/harmonizer/about_spawn/type/soul_corrupted
#||        @ch_harmonizer:entity/harmonizer/about_spawn/type/supreme
#||        @_debug:_1_summon_harmonzier_souled
#||
#|| ------ End ------ ||#
# 剣のコンボ1段の基礎ダメージが14、ハーモナイザーの体力が630、原作の鉄の剣のダメージが6とすると、ハーモナイザーの体力は270が丁度いい
function ch_custom_entity:summon {"tag0":"ch_harmonizer.sifters","tag1":"ch_harmonizer.root.untamed","model":"z_ch_harmonizer_model:harmonizer","root_tag":"z_ch_harmonizer_model.harmonizer.root","collision_tag":"ch_harmonizer.collision","max_health":270,"health":270,"tick":"ch_harmonizer:entity/harmonizer/tick","death":"ch_harmonizer:entity/harmonizer/animation/death/play with entity @s data","behavior":"custom","circulation_count":0,"behaive_1":"ch_harmonizer:entity/harmonizer/behaivor/random_root with entity @s data","behaive_2":"","hurt":"ch_harmonizer:entity/harmonizer/behaivor/hurt"}
data modify entity @n[tag=z_ch_harmonizer_model.harmonizer.root] data."tamed_by" set value 2147483647
execute as @n[tag=z_ch_harmonizer_model.harmonizer.root] at @s run function ch_harmonizer:entity/harmonizer/behaivor/idle/start
scoreboard players set @n[tag=z_ch_harmonizer_model.harmonizer.root] ch_harmonizer.poise 65000