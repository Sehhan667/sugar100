# 每张地图只登记一次。id 沿用大厅 *map map，模式字段存在即支持。
# 坐标和扩展方法见数据包根目录 MAPS.md。
data modify storage zhanqiao:maps catalog set value {}
data modify storage zhanqiao:maps pools set value {hotspot:[],csgo:[],flag:[],mowan:[]}

# -1  bridge
function zhanqiao:map/register {"id":-1,"config":{ \
    "name": "bridge", \
    "chunks": "7 -48 60 70", \
    "flag": { \
        "red": "43 100 -32", \
        "red_flag": "41 98 -34", \
        "red_base": "x=40.5,y=99,z=-33.5,dx=0,dy=2,dz=0", \
        "blue": "25 100 56", \
        "blue_flag": "27 98 57", \
        "blue_base": "x=26.5,y=99,z=56.5,dx=0,dy=2,dz=0", \
        "tick": "bridge" \
    } \
}}

# 0  standoff
function zhanqiao:map/register {"id":0,"config":{ \
    "name": "standoff", \
    "chunks": "320 348 460 447", \
    "restore": "standoff", \
    "hotspot": { \
        "red": "341 137 363", \
        "blue": "455 137 433", \
        "points": [ \
            {"pos":"380 136 402","dx":15,"dy":3,"dz":7,"beacon":"387 134 405 389 134 407","off":"minecraft:air"}, \
            {"pos":"399 136 439","dx":5,"dy":3,"dz":15,"beacon":"400 147 445 402 147 447","off":"minecraft:andesite_slab"}, \
            {"pos":"431 136 401","dx":10,"dy":3,"dz":14,"beacon":"430 148 408 432 148 410","off":"minecraft:andesite_slab"}, \
            {"pos":"361 140 377","dx":5,"dy":3,"dz":6,"beacon":"354 146 379 356 146 381","off":"minecraft:air"} \
        ], \
        "spawns": [ \
            {"red":"384 137 430","blue":"455 137 433"}, \
            {"red":"341 137 363","blue":"410 137 371"}, \
            {"red":"410 137 371","blue":"341 137 363"}, \
            {"red":"455 137 433","blue":"384 137 430"} \
        ] \
    }, \
    "csgo": { \
        "attack": "450 137 432", \
        "defend": "342 137 363", \
        "bomb": "438 136 431", \
        "a": "405 136 355", \
        "b": "377 136 398", \
        "a_color": "light_blue", \
        "b_color": "red", \
        "a_glow": "aquaglow", \
        "b_glow": "redglow" \
    }, \
    "flag": { \
        "red": "345 137 363", \
        "red_flag": "363 140 380", \
        "red_base": "x=363,y=140,z=380,dx=0,dy=2,dz=0", \
        "blue": "451 137 432", \
        "blue_flag": "439 136 446", \
        "blue_base": "x=439,y=136,z=446,dx=0,dy=2,dz=0" \
    } \
}}

# 1  nuketown
function zhanqiao:map/register {"id":1,"config":{ \
    "name": "nuketown", \
    "chunks": "467 348 620 431", \
    "restore": "nuketown", \
    "hotspot": { \
        "red": "620 137 411", \
        "blue": "493 137 383", \
        "points": [ \
            {"pos":"544 136 425","dx":19,"dy":3,"dz":5,"beacon":"552 134 429 554 134 431","off":"minecraft:air"}, \
            {"pos":"570 136 402","dx":21,"dy":3,"dz":9,"beacon":"574 147 404 576 147 406","off":"minecraft:andesite_slab"}, \
            {"pos":"520 136 390","dx":15,"dy":3,"dz":10,"beacon":"529 148 395 527 148 397","off":"minecraft:andesite_slab"}, \
            {"pos":"538 136 371","dx":31,"dy":3,"dz":8,"beacon":"555 140 373 557 140 375","off":"minecraft:air"} \
        ], \
        "spawns": [ \
            {"red":"620 137 411","blue":"493 137 383"}, \
            {"red":"575 142 408","blue":"536 143 397"}, \
            {"red":"536 143 397","blue":"575 142 408"}, \
            {"red":"493 137 383","blue":"620 137 411"} \
        ] \
    } \
}}

# 2  dust2
function zhanqiao:map/register {"id":2,"config":{ \
    "name": "dust2", \
    "chunks": "-300 -182 -191 -98", \
    "csgo": { \
        "attack": "-299 115 -153", \
        "defend": "-202 109 -119", \
        "bomb": "-299 114 -148", \
        "a": "-191 112 -182", \
        "b": "-203 115 -98", \
        "a_color": "light_blue", \
        "b_color": "red", \
        "a_glow": "aquaglow", \
        "b_glow": "redglow" \
    } \
}}

# 3  raid
function zhanqiao:map/register {"id":3,"config":{ \
    "name": "raid", \
    "chunks": "658 117 855 412", \
    "csgo": { \
        "attack": "739 141 168", \
        "defend": "739 145 391", \
        "bomb": "739 141 173", \
        "a": "818 143 275", \
        "b": "691 140 345", \
        "a_color": "red", \
        "b_color": "light_blue", \
        "a_glow": "redglow", \
        "b_glow": "aquaglow" \
    } \
}}

# 4  de_nuke
function zhanqiao:map/register {"id":4,"config":{ \
    "name": "de_nuke", \
    "chunks": "425 536 449 646", \
    "csgo": { \
        "attack": "443 169 646", \
        "defend": "428 171 540", \
        "bomb": "443 169 640", \
        "a": "430 169 579", \
        "b": "449 156 579", \
        "a_color": "light_blue", \
        "b_color": "red", \
        "a_glow": "aquaglow", \
        "b_glow": "redglow" \
    } \
}}

# 5  summit
function zhanqiao:map/register {"id":5,"config":{ \
    "name": "summit", \
    "chunks": "304 798 492 880", \
    "shot": {"pos":"271 190 788","box":"dx=230,dy=3,dz=120"}, \
    "mowan": {"spawn":"398 214 839"}, \
    "hotspot": { \
        "red": "492 202 844", \
        "blue": "312 204 852", \
        "no_build": 1, \
        "points": [ \
            {"pos":"388 201 823","dx":19,"dy":3,"dz":27,"beacon":"398 199 839 396 199 837","off":"minecraft:air"}, \
            {"pos":"393 201 875","dx":11,"dy":3,"dz":5,"beacon":"400 199 877 398 199 879","off":"minecraft:andesite_slab"}, \
            {"pos":"442 201 821","dx":19,"dy":3,"dz":12,"beacon":"445 199 832 447 199 830","off":"minecraft:andesite_slab"}, \
            {"pos":"348 204 813","dx":15,"dy":5,"dz":7,"beacon":"353 212 818 351 212 816","off":"minecraft:air"} \
        ], \
        "spawns": [ \
            {"red":"492 202 844","blue":"312 204 852"}, \
            {"red":"419 195 798","blue":"371 206 847"}, \
            {"red":"371 206 847","blue":"419 195 798"}, \
            {"red":"312 204 852","blue":"492 202 844"} \
        ] \
    }, \
    "csgo": { \
        "attack": "304 202 858", \
        "defend": "492 202 844", \
        "bomb": "312 204 852", \
        "a": "424 201 856", \
        "b": "420 195 801", \
        "a_color": "red", \
        "b_color": "light_blue", \
        "a_glow": "redglow", \
        "b_glow": "aquaglow" \
    } \
}}

# 6  inferno
function zhanqiao:map/register {"id":6,"config":{ \
    "name": "inferno", \
    "chunks": "361 145 505 239", \
    "csgo": { \
        "attack": "505 144 161", \
        "defend": "361 149 208", \
        "bomb": "505 143 154", \
        "a": "431 149 239", \
        "b": "375 149 145", \
        "a_color": "red", \
        "b_color": "light_blue", \
        "a_glow": "redglow", \
        "b_glow": "aquaglow" \
    } \
}}

# 7  琥珀城 / Amber Mirage
function zhanqiao:map/register {"id":7,"config":{ \
    "name":"ambermirage", \
    "chunks":"576 544 719 687", \
    "csgo": { \
        "attack":"648 160 669", \
        "defend":"648 160 560", \
        "bomb":"648 160 665", \
        "a":"693 160 586", \
        "b":"601 160 586", \
        "a_color":"red", "b_color":"light_blue", \
        "a_glow":"redglow", "b_glow":"aquaglow" \
    } \
}}
