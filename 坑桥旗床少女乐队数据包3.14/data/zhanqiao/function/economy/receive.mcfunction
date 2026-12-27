$execute unless data storage zhanqiao:guns weapons.w$(id) run return 0
$execute if data storage zhanqiao:guns weapons.w$(id){side:1} run return run function zhanqiao:economy/exchange {id:$(id),slot:"pistol",side:1}
$function zhanqiao:economy/exchange {id:$(id),slot:"main",side:0}
