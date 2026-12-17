import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"416", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"417", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"418", "General …", true, ["- rev. 200…"]⟩,
  ⟨"419", "Agricult…", false, []⟩,
  ⟨"42", "Northern…", true, ["- rev. 200…"]⟩,
  ⟨"420", "Upper Ga…", false, []⟩,
  ⟨"421", "Route B1…", false, []⟩,
  ⟨"422", "Route A2…", false, []⟩,
  ⟨"423", "Registra…", false, []⟩,
  ⟨"424", "Land Reg…", false, ["Rules ap…", "Pt. VIIA…", "Rule 2 a…", "Rule 7 s…", "Rule 11 …", "Rule 12 …", "Rule 13 …", "Rule 16 …", "Rule 23 …", "Rule 29 …", "Rule 30 …", "Rule 31 …", "Rule 32 …", "Rule 43 …", "Rule 60 …", "Rule 66 …", "Rule 67 …", "Rule 86 …", "Rule 89 …", "Rule 90 …", "Rules 91…", "Rule 115…", "Rule 116…", "Rules 12…", "Rule 120…", "Rule 121…", "Rule 122…", "Rule 124…", "Rule 128…", "Rule 134…", "Rule 136…", "Rule 137…", "Rule 138…", "Rule 141…", "Rule 144…", "Rule 147…", "Rule 149…", "Rule 153…", "Rule 166…", "Rule 169…", "Rule 173…", "Rules 17…", "Rule 195…", "Rule 202…", "Rules 20…", "Rule 209…", "Sch. 2 F…"]⟩,
  ⟨"425", "Preserve…", false, ["Reg. 5 r…"]⟩,
  ⟨"426", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"427", "Social S…", false, ["Mod. - 1…"]⟩,
  ⟨"428", "Companie…", false, []⟩,
  ⟨"429", "Insuranc…", true, ["- rev. SI …"]⟩,
  ⟨"43", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"430", "Apple Or…", false, ["- rev. wit…"]⟩,
  ⟨"431", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"432", "Royal Ul…", true, ["- rev. 199…"]⟩,
  ⟨"433", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"434", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"435", "Public S…", true, ["- rev. 199…"]⟩,
  ⟨"436", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"437", "Industri…", true, ["- rev. SI …"]⟩,
  ⟨"438", "Eel Fish…", true, ["- rev. 199…"]⟩,
  ⟨"439", "Mallusk …", false, []⟩,
  ⟨"44", "Control …", true, ["- rev. 200…"]⟩,
  ⟨"440", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"441", "Eel Fish…", true, ["- rev. 201…"]⟩,
  ⟨"442", "Cycle Ra…", false, []⟩,
  ⟨"443", "Medicine…", false, []⟩,
  ⟨"444", "Alkali, …", false, []⟩,
  ⟨"445", "Occupati…", false, []⟩,
  ⟨"446", "Criminal…", false, []⟩,
  ⟨"447", "Homes In…", false, []⟩,
  ⟨"448", "Temporar…", false, []⟩,
  ⟨"449", "Litter (…", false, []⟩,
  ⟨"45", "Social S…", false, []⟩,
  ⟨"450", "Social S…", false, []⟩,
  ⟨"451", "Taxis (A…", true, ["- rev. 200…"]⟩,
  ⟨"452", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"453", "One-Way …", false, []⟩,
  ⟨"454", "Traffic …", false, []⟩,
  ⟨"455", "Control …", false, []⟩,
  ⟨"456", "Social S…", false, ["Reg. 2 r…"]⟩
]
private def catalogueNumbers : List String := ["416", "417", "418", "419", "42", "423", "424", "425", "426", "427", "428", "429", "43", "430", "431", "432", "433", "434", "435", "436", "437", "438", "44", "440", "441", "442", "444", "445", "446", "447", "448", "449", "45", "450", "451", "452", "453", "454", "455", "456"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
