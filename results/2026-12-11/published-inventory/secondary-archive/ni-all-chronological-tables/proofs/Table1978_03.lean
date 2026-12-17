import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"235", "No Detai…", true, []⟩,
  ⟨"236", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"237", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"238", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"239", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"24", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"240", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"241", "Dressmak…", true, ["- rev. 198…"]⟩,
  ⟨"242", "Dressmak…", true, ["- rev. 198…"]⟩,
  ⟨"243", "Road Hau…", true, ["- rev. 198…"]⟩,
  ⟨"244", "Local", true, []⟩,
  ⟨"245", "Rent (19…", false, []⟩,
  ⟨"246", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"247", "Sheep Sc…", false, []⟩,
  ⟨"248", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"249", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"250", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"251", "Child Be…", true, ["- rev. 197…"]⟩,
  ⟨"252", "Option M…", false, []⟩,
  ⟨"253", "Rent Boo…", true, ["- rev. 198…"]⟩,
  ⟨"254", "Shirtmak…", true, ["- rev. 198…"]⟩,
  ⟨"255", "Pig Prod…", true, ["- rev. 197…"]⟩,
  ⟨"256", "9% Ulste…", false, []⟩,
  ⟨"257", "9% Ulste…", false, []⟩,
  ⟨"258", "No Detai…", true, []⟩,
  ⟨"259", "Rent Ass…", true, ["- rev. 200…"]⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"260", "Rent (Fo…", true, ["- rev. 198…"]⟩,
  ⟨"261", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"262", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"263", "Boot and…", true, ["- rev. 198…"]⟩,
  ⟨"264", "Shirtmak…", true, ["- rev. 198…"]⟩,
  ⟨"265", "Rent All…", false, []⟩,
  ⟨"266", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"267", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"268", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"269", "Pensions…", false, ["Sch. 1 a…"]⟩,
  ⟨"27", "Industri…", false, []⟩,
  ⟨"270", "Pensions…", false, []⟩,
  ⟨"271", "Adoption…", false, []⟩,
  ⟨"272", "Statisti…", false, []⟩,
  ⟨"273", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"274", "Readymad…", true, ["- rev. 198…"]⟩,
  ⟨"275", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"276", "Matrimon…", false, []⟩
]
private def catalogueNumbers : List String := ["236", "237", "238", "239", "24", "240", "241", "242", "243", "245", "247", "248", "249", "250", "251", "252", "253", "254", "255", "256", "257", "259", "260", "261", "262", "263", "264", "265", "266", "267", "268", "269", "27", "270", "271", "272", "273", "274", "275", "276"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel
