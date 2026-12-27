function zhanqiao:map/prepare

# 爆破在 6.1 秒时启用模式并自行调用 reset，避免初始化两次。
execute unless data storage zhanqiao:maps active{mode:"csgo"} run schedule function zhanqiao:reset 6s replace
execute if data storage zhanqiao:maps active{mode:"csgo"} run schedule function zhanqiao:csgo_mode/fuckmojang 6.1s replace
schedule function zhanqiao:wait/wait 6.3s replace
