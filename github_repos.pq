let
    Source = Json.Document(Web.Contents(
        "https://api.github.com/user/repos?per_page=100",
        [Headers = [
            Authorization = "Bearer " & GitApiToken,
            Accept = "application/vnd.github+json",
            #"User-Agent" = "powerbi-practice"
        ]]
    )),
    AsTable = Table.FromList(Source, Splitter.SplitByNothing(), null, null, ExtraValues.Error),
    Expanded = Table.ExpandRecordColumn(AsTable, "Column1",
        {"name", "private", "language", "updated_at", "size"}),
  #"Filtered rows" = Table.SelectRows(Expanded, each ([private] = false))
in
    #"Filtered rows"
