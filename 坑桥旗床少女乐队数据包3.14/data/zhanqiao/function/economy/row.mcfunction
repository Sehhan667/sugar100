function zhanqiao:economy/average
tellraw @a[tag=ec_reader] [{selector:"@s"},{text:"   "},{score:{name:"@s",objective:"ec_kills"}},{text:" / "},{score:{name:"@s",objective:"ec_assists"}},{text:" / "},{score:{name:"@s",objective:"ec_deaths"}},{text:"    ADR "},{score:{name:"@s",objective:"ec_adr"}}]
