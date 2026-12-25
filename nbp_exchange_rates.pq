let
    Source = Json.Document(Web.Contents("https://api.nbp.pl/api/exchangerates/tables/A/?format=json")),
    Rates = Source{0}[rates],
    AsTable = Table.FromList(Rates, Splitter.SplitByNothing(), null, null, ExtraValues.Error),
    Expanded = Table.ExpandRecordColumn(AsTable, "Column1", {"currency", "code", "mid"})
in
    Expanded
