tag @s add zq_pending
bossbar set time players @a
bossbar set lefttime players @a
tellraw @s {text:"本回合旁观，下回合自动参赛。",color:"yellow"}
function zhanqiao:team/view
