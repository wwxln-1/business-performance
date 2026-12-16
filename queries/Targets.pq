let
    LastMonth = List.Max(Fact[Date]),
    Prior = Table.RenameColumns(Table.SelectColumns(Fact,{"Date","Country","Product","Sales"}),{{"Sales","PriorSales"}}),
    NextYear = Table.AddColumn(Prior,"PlanMonth",each Date.AddYears([Date],1),type date),
    InScope = Table.SelectRows(NextYear,each [PlanMonth]<=LastMonth),
    Plan = Table.AddColumn(InScope,"PlanSales",each [PriorSales]*1.05,type number)
in Table.Sort(Plan,{{"PlanMonth",Order.Ascending},{"Country",Order.Ascending},{"Product",Order.Ascending}})
