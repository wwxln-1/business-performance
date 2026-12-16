let
    Joined = Table.NestedJoin(Fact,{"Date","Country","Product"},Targets,{"PlanMonth","Country","Product"},"Target",JoinKind.FullOuter),
    Expanded = Table.ExpandTableColumn(Joined,"Target",{"PlanMonth","Country","Product","PlanSales"},{"PM","PC","PP","PlanSales"}),
    Month = Table.AddColumn(Expanded,"Period",each Date.ToText([Date] ?? [PM],"yyyy-MM"),type text),
    Country = Table.AddColumn(Month,"Market",each [Country] ?? [PC],type text),
    Product = Table.AddColumn(Country,"Item",each [Product] ?? [PP],type text),
    Year = Table.AddColumn(Product,"Year",each Text.Start([Period],4),type text),
    Status = Table.AddColumn(Year,"Coverage",each if [Sales]=null then "Plan only" else if [PlanSales]=null then "Actual only" else "Matched",type text),
    Actual = Table.AddColumn(Status,"MatchedSales",each if [Coverage]="Matched" then [Sales] else null,type number),
    Plan = Table.AddColumn(Actual,"MatchedPlan",each if [Coverage]="Matched" then [PlanSales] else null,type number),
    Gap = Table.AddColumn(Plan,"Variance",each [MatchedSales]-[MatchedPlan],type number),
    Key = Table.AddColumn(Gap,"Key",each Text.Combine({[Period],[Market],[Item]},"|"),type text),
    Fields = Table.SelectColumns(Key,{"Period","Market","Item","Sales","COGS","Profit","PlanSales","Variance","Coverage","MatchedSales","MatchedPlan","Year","Key"}),
    Sorted = Table.Sort(Fields,{{"Period",Order.Descending},{"Market",Order.Ascending},{"Item",Order.Ascending}})
in Sorted
