$execute if score *c4team c4team matches 1 run function zhanqiao:map/go/teams {red:"$(attack)",blue:"$(defend)"}
$execute if score *c4team c4team matches 0 run function zhanqiao:map/go/teams {red:"$(defend)",blue:"$(attack)"}
