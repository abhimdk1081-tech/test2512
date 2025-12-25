[DefaultOutputDestinationSettings = [DestinationDefinition = [Kind = "Reference", QueryName = "DefaultDestination", IsNewTarget = true], UpdateMethod = [Kind = "Replace"], DestinationTypeSettings = [Kind = "Table"]], StagingDefinition = [Kind = "FastCopy"]]
section Section1;
shared DefaultDestination = Lakehouse.Contents([EnableFolding = false]){[workspaceId = "8746cd4f-5a0b-4907-b317-d661b5f04bc9"]}[Data]{[lakehouseId = "5cc18198-b11e-4620-9bc4-c8c65afd1aec"]}[Data];
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "DimProduct_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared DimProduct = let
  Source = Csv.Document(File.Contents("C:\Users\testabhi\Downloads\Data250225\Data250225\DimProduct.csv"), [Delimiter = ",", Columns = 36, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"ProductKey", Int64.Type}, {"ProductAlternateKey", type text}, {"ProductSubcategoryKey", type text}, {"WeightUnitMeasureCode", type text}, {"SizeUnitMeasureCode", type text}, {"EnglishProductName", type text}, {"SpanishProductName", type text}, {"FrenchProductName", type text}, {"StandardCost", type text}, {"FinishedGoodsFlag", Int64.Type}, {"Color", type text}, {"SafetyStockLevel", Int64.Type}, {"ReorderPoint", Int64.Type}, {"ListPrice", type text}, {"Size", type text}, {"SizeRange", type text}, {"Weight", Int64.Type}, {"DaysToManufacture", Int64.Type}, {"ProductLine", type text}, {"DealerPrice", type text}, {"Class", type text}, {"Style", type text}, {"ModelName", type text}, {"LargePhoto", type text}, {"EnglishDescription", type text}, {"FrenchDescription", type text}, {"ChineseDescription", type text}, {"ArabicDescription", type text}, {"HebrewDescription", type text}, {"ThaiDescription", type text}, {"GermanDescription", type text}, {"JapaneseDescription", type text}, {"TurkishDescription", type text}, {"StartDate", type text}, {"EndDate", type text}, {"Status", type text}})
in
  #"Changed column type";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "DimProductCategory_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared DimProductCategory = let
  Source = Csv.Document(File.Contents("C:\Users\testabhi\Downloads\Data250225\Data250225\DimProductCategory.csv"), [Delimiter = ",", Columns = 5, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"ProductCategoryKey", Int64.Type}, {"ProductCategoryAlternateKey", Int64.Type}, {"EnglishProductCategoryName", type text}, {"SpanishProductCategoryName", type text}, {"FrenchProductCategoryName", type text}})
in
  #"Changed column type";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "DimProductSubcategory_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared DimProductSubcategory = let
  Source = Csv.Document(File.Contents("C:\Users\testabhi\Downloads\Data250225\Data250225\DimProductSubcategory.csv"), [Delimiter = ",", Columns = 6, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"ProductSubcategoryKey", Int64.Type}, {"ProductSubcategoryAlternateKey", Int64.Type}, {"EnglishProductSubcategoryName", type text}, {"SpanishProductSubcategoryName", type text}, {"FrenchProductSubcategoryName", type text}, {"ProductCategoryKey", Int64.Type}})
in
  #"Changed column type";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "FactInternetSales_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared FactInternetSales = let
  Source = Csv.Document(File.Contents("C:\Users\testabhi\Downloads\Data250225\Data250225\FactInternetSales.csv"), [Delimiter = ",", Columns = 26, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"ProductKey", Int64.Type}, {"OrderDateKey", Int64.Type}, {"DueDateKey", Int64.Type}, {"ShipDateKey", Int64.Type}, {"CustomerKey", Int64.Type}, {"PromotionKey", Int64.Type}, {"CurrencyKey", Int64.Type}, {"SalesTerritoryKey", Int64.Type}, {"SalesOrderNumber", type text}, {"SalesOrderLineNumber", Int64.Type}, {"RevisionNumber", Int64.Type}, {"OrderQuantity", Int64.Type}, {"UnitPrice", type number}, {"ExtendedAmount", type number}, {"UnitPriceDiscountPct", Int64.Type}, {"DiscountAmount", Int64.Type}, {"ProductStandardCost", type number}, {"TotalProductCost", type number}, {"SalesAmount", type number}, {"TaxAmt", type number}, {"Freight", type number}, {"CarrierTrackingNumber", type text}, {"CustomerPONumber", type text}, {"OrderDate", type date}, {"DueDate", type date}, {"ShipDate", type date}})
in
  #"Changed column type";
shared DimProduct_DataDestination = let
  Pattern = Lakehouse.Contents([HierarchicalNavigation = null, CreateNavigationProperties = false, EnableFolding = false]),
  Navigation_1 = Pattern{[workspaceId = "8746cd4f-5a0b-4907-b317-d661b5f04bc9"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "5cc18198-b11e-4620-9bc4-c8c65afd1aec"]}[Data],
  TableNavigation = Navigation_2{[Id = "DimProduct", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared DimProductCategory_DataDestination = let
  Pattern = Lakehouse.Contents([HierarchicalNavigation = null, CreateNavigationProperties = false, EnableFolding = false]),
  Navigation_1 = Pattern{[workspaceId = "8746cd4f-5a0b-4907-b317-d661b5f04bc9"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "5cc18198-b11e-4620-9bc4-c8c65afd1aec"]}[Data],
  TableNavigation = Navigation_2{[Id = "DimProductCategory", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared DimProductSubcategory_DataDestination = let
  Pattern = Lakehouse.Contents([HierarchicalNavigation = null, CreateNavigationProperties = false, EnableFolding = false]),
  Navigation_1 = Pattern{[workspaceId = "8746cd4f-5a0b-4907-b317-d661b5f04bc9"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "5cc18198-b11e-4620-9bc4-c8c65afd1aec"]}[Data],
  TableNavigation = Navigation_2{[Id = "DimProductSubcategory", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared FactInternetSales_DataDestination = let
  Pattern = Lakehouse.Contents([HierarchicalNavigation = null, CreateNavigationProperties = false, EnableFolding = false]),
  Navigation_1 = Pattern{[workspaceId = "8746cd4f-5a0b-4907-b317-d661b5f04bc9"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "5cc18198-b11e-4620-9bc4-c8c65afd1aec"]}[Data],
  TableNavigation = Navigation_2{[Id = "FactInternetSales", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
