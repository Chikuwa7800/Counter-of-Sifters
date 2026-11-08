#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:block/soul_protector/place
#||
#||    # function
#||        @ch_harmonizer:tick
#||
#|| ------ End ------ ||#
summon item_display ~ ~ ~ {"Tags":["ch_harmonizer.soul_protector"],item:{id:"acacia_button",components:{"item_model":"ch_harmonizer:soul_protector"}},transformation:{left_rotation:[0,0,0,1],right_rotation:[0,0,0,1],scale:[1,1,1],translation:[0,0.5,0]},Passengers:[{id:"interaction",width:0.875,height:0.875}]}
advancement grant @a[distance=..32] only ch_harmonizer:place_soul_protector
kill @s