let
    Path = Excel.CurrentWorkbook(){[Name="InputPath"]}[Content]{0}[Column1],
    Book = Excel.Workbook(File.Contents(Path), null, true),
    Raw = Book{[Item="financials",Kind="Table"]}[Data],
    Clean = Table.TransformColumnNames(Raw, Text.Trim),
    Types = Table.TransformColumnTypes(Clean,{{"Date",type date},{"Country",type text},{"Product",type text},{"Sales",type number},{"COGS",type number},{"Profit",type number},{"Gross Sales",type number},{"Discounts",type number}}),
    Trim = Table.TransformColumns(Types,{{"Country",Text.Trim,type text},{"Product",Text.Trim,type text}}),
    Fields = Table.SelectColumns(Trim,{"Date","Country","Product","Sales","COGS","Profit","Gross Sales","Discounts"}),
    Valid = Table.SelectRows(Fields,each if List.Contains(Record.FieldValues(_),null) or [Country]="" or [Product]="" then error "Missing financial input" else true),
    ProfitCheck = Table.AddColumn(Valid,"ProfitError",each Number.Abs([Sales]-[COGS]-[Profit]),type number),
    SalesCheck = Table.AddColumn(ProfitCheck,"SalesError",each Number.Abs([Gross Sales]-[Discounts]-[Sales]),type number)
in SalesCheck
