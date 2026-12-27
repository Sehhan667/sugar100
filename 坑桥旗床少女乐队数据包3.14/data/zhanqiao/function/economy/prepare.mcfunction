clear @s
execute unless score @s ec_game = #match zq_state run function zhanqiao:economy/new
execute unless score @s ec_half = #half ec run function zhanqiao:economy/half
scoreboard players set @s ec_cut 0
scoreboard players set @s ec_last 0
scoreboard players set @s ec_prev 0
scoreboard players set @s ec_util 0
scoreboard players set @s zq_weapon -1
scoreboard players set @s zq_burst 0
scoreboard players set @s zq_pull 0
scoreboard players set @s cooldown 0
scoreboard players set @s killed 0
attribute @s movement_speed base set 0
attribute @s jump_strength base set 0
effect give @s weakness 20 255 true
effect give @s resistance 20 255 true
execute if entity @s[tag=mowan] run tellraw @s {text:"进攻方  ·  拾取 C4 后在包点潜行安放。",color:"red"}
execute if entity @s[tag=lingzhu] run tellraw @s {text:"防守方  ·  在炸弹旁手持剪刀潜行拆弹，购买拆弹器可缩短时间。",color:"aqua"}
function zhanqiao:economy/balance
