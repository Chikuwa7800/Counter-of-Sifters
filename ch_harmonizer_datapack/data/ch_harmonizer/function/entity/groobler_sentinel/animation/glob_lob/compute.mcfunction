#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/compute
#||
#||    # function
#||        @ch_harmonizer:entity/groobler_sentinel/animation/glob_lob/check_distance_rerun
#||
#|| ------ End ------ ||#
$execute store result entity @s data."angle" double 1 run compute entity @s float {type:"pow",base:{"type":"div",left:387.207,right:{type:"sub",left:{type:"div",left:$(angle),right:2},right:3}},exponent:{type:"div",left:1,right:2.261}}
