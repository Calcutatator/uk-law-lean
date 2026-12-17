import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"433", "Matrimon…", false, ["- rev. wit…"]⟩,
  ⟨"434", "Eglinton…", true, ["- rev. 201…"]⟩,
  ⟨"435", "Black's …", false, []⟩,
  ⟨"436", "Fair Emp…", false, ["- rev. wit…"]⟩,
  ⟨"437", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"438", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"439", "Dogs (Li…", true, ["- rev. 199…"]⟩,
  ⟨"44", "Roads (T…", true, []⟩,
  ⟨"440", "Road Ser…", false, ["Reg. 10 …"]⟩,
  ⟨"441", "Police a…", false, []⟩,
  ⟨"442", "Northern…", false, []⟩,
  ⟨"443", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"444", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"445", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"446", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"447", "Fair Emp…", false, ["- rev. wit…"]⟩,
  ⟨"448", "Meat (St…", true, ["- rev. 199…"]⟩,
  ⟨"449", "Former R…", false, []⟩,
  ⟨"45", "Register…", false, []⟩,
  ⟨"450", "Catherin…", false, []⟩,
  ⟨"451", "Coolderr…", false, []⟩,
  ⟨"452", "Route C7…", false, []⟩,
  ⟨"453", "Judgment…", false, []⟩,
  ⟨"454", "General …", true, ["- rev. 199…"]⟩,
  ⟨"455", "Fife Str…", false, []⟩,
  ⟨"456", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"457", "Firearms…", false, []⟩,
  ⟨"458", "Beef Spe…", true, ["- rev. 199…"]⟩,
  ⟨"459", "Sheep An…", true, ["- rev. 199…"]⟩,
  ⟨"46", "Rate (Re…", false, []⟩,
  ⟨"460", "Preserva…", true, ["- rev. 199…"]⟩,
  ⟨"461", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"462", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"463", "Foyle Ar…", true, ["- rev. 199…"]⟩,
  ⟨"464", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"465", "Police a…", false, ["Art. 3 a…", "Art. 10 …", "Sch. 1 a…", "Sch. 2 a…"]⟩,
  ⟨"466", "Occupati…", false, []⟩,
  ⟨"467", "Criminal…", false, []⟩,
  ⟨"468", "Erskine …", false, []⟩,
  ⟨"469", "Legal Ad…", false, []⟩,
  ⟨"47", "Agricult…", false, []⟩,
  ⟨"470", "Police a…", true, ["- rev. 199…"]⟩,
  ⟨"471", "Royal Ul…", false, []⟩,
  ⟨"472", "Royal Ul…", true, ["- rev. 200…"]⟩,
  ⟨"473", "Plant He…", true, ["- rev. 199…"]⟩,
  ⟨"474", "Disabled…", false, []⟩,
  ⟨"475", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"476", "Gaming a…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["433", "434", "436", "437", "438", "439", "440", "441", "442", "443", "444", "445", "446", "447", "448", "45", "453", "454", "456", "457", "458", "459", "46", "460", "461", "462", "463", "464", "465", "466", "467", "469", "47", "470", "471", "472", "473", "474", "475", "476"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
