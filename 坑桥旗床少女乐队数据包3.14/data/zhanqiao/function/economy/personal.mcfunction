function zhanqiao:economy/average
tellraw @s [{text:"战绩  K/A/D  ",color:"aqua"},{score:{name:"@s",objective:"ec_kills"}},{text:" / "},{score:{name:"@s",objective:"ec_assists"}},{text:" / "},{score:{name:"@s",objective:"ec_deaths"}},{text:"   爆头击杀 "},{score:{name:"@s",objective:"ec_hs"}},{text:"   枪伤 ADR "},{score:{name:"@s",objective:"ec_adr"}}]
