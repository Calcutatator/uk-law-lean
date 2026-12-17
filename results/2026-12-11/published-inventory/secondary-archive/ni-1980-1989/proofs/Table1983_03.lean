import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"24", "Seed Pot…", false, ["Art. 5 a…", "Art. 5A …"]⟩,
  ⟨"240", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"241", "Not prin…", true, []⟩,
  ⟨"242", "Seed Pot…", false, []⟩,
  ⟨"243", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"244", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"245", "Not prin…", true, []⟩,
  ⟨"246", "Local", true, []⟩,
  ⟨"247", "Suppleme…", false, ["Reg. 3 r…"]⟩,
  ⟨"248", "Prison R…", true, ["- rev. 199…"]⟩,
  ⟨"249", "Young Of…", true, ["- rev. 199…"]⟩,
  ⟨"25", "Misuse o…", true, ["- rev. 198…"]⟩,
  ⟨"250", "Industri…", false, []⟩,
  ⟨"251", "Not prin…", true, []⟩,
  ⟨"252", "Roads (C…", false, ["Order am…", "Sch. rev…"]⟩,
  ⟨"253", "Local", true, []⟩,
  ⟨"254", "Local", true, []⟩,
  ⟨"255", "Control …", false, []⟩,
  ⟨"256", "Not prin…", true, []⟩,
  ⟨"257", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"258", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"259", "Not prin…", true, []⟩,
  ⟨"26", "Condense…", true, ["- rev. 200…"]⟩,
  ⟨"260", "Social S…", false, ["- rev. 198…"]⟩,
  ⟨"261", "Not prin…", true, []⟩,
  ⟨"262", "Local", true, []⟩,
  ⟨"263", "Protecte…", false, []⟩,
  ⟨"264", "Road Tra…", true, ["- rev. 198…"]⟩,
  ⟨"265", "Sweetene…", true, ["- rev. 199…"]⟩,
  ⟨"266", "Rent (Fo…", true, ["- rev. 200…"]⟩,
  ⟨"267", "Rent Boo…", true, ["- rev. 200…"]⟩,
  ⟨"268", "Housing …", false, []⟩,
  ⟨"269", "Local", true, []⟩,
  ⟨"27", "Rates (R…", true, ["- expired"]⟩,
  ⟨"270", "Supreme …", false, []⟩,
  ⟨"271", "Local", true, []⟩,
  ⟨"272", "Local", true, []⟩,
  ⟨"273", "Local", true, []⟩,
  ⟨"274", "Local", true, []⟩,
  ⟨"275", "Local", true, []⟩,
  ⟨"276", "Housing …", false, []⟩,
  ⟨"277", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"278", "Not prin…", true, []⟩,
  ⟨"279", "Local", true, []⟩,
  ⟨"28", "Material…", true, ["- rev. 198…"]⟩,
  ⟨"280", "Local", true, []⟩,
  ⟨"281", "Local", true, []⟩,
  ⟨"282", "Insolven…", true, ["- rev. 199…"]⟩,
  ⟨"283", "Local", true, []⟩,
  ⟨"284", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"285", "Secure T…", true, ["- rev. 201…"]⟩,
  ⟨"286", "Packagin…", true, ["- rev. 198…"]⟩,
  ⟨"287", "Locomoti…", true, ["- rev. 201…"]⟩,
  ⟨"288", "Office a…", true, ["- rev. 199…"]⟩,
  ⟨"289", "Pensions…", false, []⟩,
  ⟨"29", "Legal Ad…", false, []⟩,
  ⟨"290", "Suppleme…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 5 r…"]⟩,
  ⟨"291", "Suppleme…", false, ["Reg. 3 r…"]⟩,
  ⟨"292", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"293", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"294", "Local", true, []⟩,
  ⟨"295", "Motor Ve…", false, []⟩,
  ⟨"296", "Level Cr…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["24", "240", "242", "243", "244", "247", "248", "249", "25", "250", "255", "257", "258", "26", "260", "263", "264", "265", "266", "267", "268", "27", "270", "276", "277", "28", "282", "284", "285", "286", "287", "288", "289", "29", "290", "291", "292", "293", "295", "296"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
