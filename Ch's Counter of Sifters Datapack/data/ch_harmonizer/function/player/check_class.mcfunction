#|| --- CrossRefs --- ||#
#|| @ch_harmonizer:player/check_class
#||
#||    # function
#||        @ch_harmonizer:player_tick
#||
#|| ------ End ------ ||#
## 強さ指数で召喚するハーモナイザーの種類を決定
 # ネザライトの剣以上の武器、20以上の防御力を持っているのならばクラス4
  execute if function ch_harmonizer:player/if_function_for_class/4_hero run return run scoreboard players set @s ch_harmonizer.player.class 4

 # ダイヤの剣以上の武器、20以上の防御力を持っているのならばクラス3
  execute if function ch_harmonizer:player/if_function_for_class/3_knight run return run scoreboard players set @s ch_harmonizer.player.class 3
 
 # 鉄の剣以上の武器、15以上の防御力、かつ盾を持っているのならばクラス2
  execute if function ch_harmonizer:player/if_function_for_class/2_soldier run return run scoreboard players set @s ch_harmonizer.player.class 2
  
 # 鉄の剣以上の武器、12以上の防御力、かつ盾を持っているのならばクラス1
  execute if function ch_harmonizer:player/if_function_for_class/1_begginer run return run scoreboard players set @s ch_harmonizer.player.class 1

 # 以上の何でもないなら0
  scoreboard players set @s ch_harmonizer.player.class 0