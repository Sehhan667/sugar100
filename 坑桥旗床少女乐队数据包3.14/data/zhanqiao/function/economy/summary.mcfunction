function zhanqiao:economy/report
tellraw @a [{selector:"@s"},{text:"   "},{score:{name:"@s",objective:"ec_kills"}},{text:" / "},{score:{name:"@s",objective:"ec_assists"}},{text:" / "},{score:{name:"@s",objective:"ec_deaths"}},{text:"    ADR "},{score:{name:"@s",objective:"ec_adr"}}]
