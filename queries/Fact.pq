let
    Dates = Table.TransformColumns(SourceData,{{"Date",Date.StartOfMonth,type date}}),
    Monthly = Table.Group(Dates,{"Date","Country","Product"},{{"Sales",each List.Sum([Sales]),type number},{"COGS",each List.Sum([COGS]),type number}}),
    Result = Table.AddColumn(Monthly,"Profit",each [Sales]-[COGS],type number)
in Result
