import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"266", "Local", true, []⟩,
  ⟨"267", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"268", "Health a…", false, ["Regs. 2,…", "Reg. 5 r…"]⟩,
  ⟨"269", "Employer…", false, []⟩,
  ⟨"27", "Baking W…", true, ["- rev. w.e…"]⟩,
  ⟨"270", "Ulster S…", false, []⟩,
  ⟨"271", "Social S…", false, []⟩,
  ⟨"272", "Weight R…", true, ["- rev. 199…"]⟩,
  ⟨"273", "Local", true, []⟩,
  ⟨"274", "Local", true, []⟩,
  ⟨"275", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"276", "Local Bo…", true, ["- spent"]⟩,
  ⟨"277", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"278", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"279", "Social S…", false, []⟩,
  ⟨"28", "Preserva…", true, ["- rev. 198…"]⟩,
  ⟨"280", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"281", "Credit U…", true, ["- rev. SI …"]⟩,
  ⟨"282", "Preventi…", true, ["- rev. 198…"]⟩,
  ⟨"283", "Sealing …", true, ["- rev. 198…"]⟩,
  ⟨"284", "Importat…", true, ["- spent"]⟩,
  ⟨"285", "General …", true, ["- rev. 199…"]⟩,
  ⟨"286", "Milk (Am…", false, ["- rev. reg…"]⟩,
  ⟨"287", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"288", "Public U…", true, ["- rev. 198…"]⟩,
  ⟨"289", "Child Be…", false, []⟩,
  ⟨"29", "Foyle Ar…", true, ["- rev. 198…"]⟩,
  ⟨"290", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"291", "Herring …", false, []⟩,
  ⟨"292", "Meat Ins…", true, ["- rev. 198…"]⟩,
  ⟨"293", "Rates (P…", false, []⟩,
  ⟨"294", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"295", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"296", "Home Pur…", true, ["- rev. 198…"]⟩,
  ⟨"297", "Local", true, []⟩,
  ⟨"298", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"299", "Seeds (F…", true, ["- rev. 198…"]⟩,
  ⟨"3", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"30", "One-Way …", true, ["- rev. 198…"]⟩,
  ⟨"300", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"301", "Local", true, []⟩,
  ⟨"302", "College …", true, ["- rev. 198…"]⟩,
  ⟨"303", "Traffic …", true, ["- rev. 199…"]⟩,
  ⟨"304", "Radioact…", true, ["- rev. 201…"]⟩,
  ⟨"305", "Teachers…", false, ["- rev. wit…"]⟩,
  ⟨"306", "Teachers…", true, ["- rev. 198…"]⟩
]
private def catalogueNumbers : List String := ["267", "268", "269", "27", "270", "271", "272", "275", "276", "277", "278", "279", "28", "280", "281", "282", "283", "284", "285", "286", "287", "288", "289", "29", "291", "292", "293", "294", "295", "296", "298", "299", "3", "30", "300", "302", "303", "304", "305", "306"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
