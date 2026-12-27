execute if entity @s[team=red] run tellraw @s {text:"你在红队。输入 /trigger zq_watch 可旁观。",color:"red"}
execute if entity @s[team=blue] run tellraw @s {text:"你在蓝队。输入 /trigger zq_watch 可旁观。",color:"aqua"}
execute if entity @s[team=spectator] run tellraw @s {text:"你已选择旁观。输入 /trigger zq_play 可重新参赛。",color:"gray"}
