import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"248", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"249", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"25", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"250", "Housing …", true, ["- rev. 198…"]⟩,
  ⟨"251", "Medicine…", false, []⟩,
  ⟨"252", "Driving …", true, ["- rev. 198…"]⟩,
  ⟨"253", "Workmen'…", true, ["- rev. 198…"]⟩,
  ⟨"254", "Royal Ul…", false, []⟩,
  ⟨"255", "Ulster S…", false, []⟩,
  ⟨"256", "Social S…", false, []⟩,
  ⟨"257", "Statutor…", true, ["- rev. 199…"]⟩,
  ⟨"258", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"259", "Occupati…", false, ["- rev. wit…"]⟩,
  ⟨"26", "Coar's L…", false, []⟩,
  ⟨"260", "Social S…", false, ["Regs. 2,…", "Reg. 5 r…", "Reg. 6 r…"]⟩,
  ⟨"261", "Educatio…", false, []⟩,
  ⟨"262", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"263", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"264", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"265", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"266", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"267", "Measurin…", true, ["- rev. 198…"]⟩,
  ⟨"268", "Pensions…", false, []⟩,
  ⟨"269", "Magistra…", false, []⟩,
  ⟨"27", "Taxis (B…", false, []⟩,
  ⟨"270", "St. Kild…", false, []⟩,
  ⟨"271", "Route DR…", false, []⟩,
  ⟨"272", "Mc Cavan…", false, []⟩,
  ⟨"273", "Ionising…", false, ["Rev. wit…", "Reg. 27 …"]⟩,
  ⟨"274", "McCandle…", false, []⟩,
  ⟨"275", "Roads (S…", false, ["Sch. am.…", "Sch. rev…"]⟩,
  ⟨"276", "Roads (S…", false, ["Sch. rev…"]⟩,
  ⟨"277", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"278", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"279", "Unfair D…", false, []⟩,
  ⟨"28", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"280", "One-Way …", true, ["- rev. 200…"]⟩,
  ⟨"281", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"282", "Housing …", false, ["Reg. 2 a…", "Regs. 5 …", "Reg. 9 s…", "Reg. 12 …", "Reg. 15 …", "Reg. 18 …", "Reg. 20 …", "Reg. 22 …", "Reg. 28 …", "Reg. 36 …", "Reg. 47 …", "Sch. 1 r…", "Sch. 1A …", "Sch. 2 a…", "Sch. 2 r…", "Sch. 3 a…"]⟩,
  ⟨"283", "Import a…", true, ["- rev. 198…"]⟩,
  ⟨"284", "Blood Te…", false, []⟩,
  ⟨"285", "Dead Wil…", false, []⟩,
  ⟨"286", "Traffic …", false, []⟩,
  ⟨"287", "Thistle …", false, []⟩,
  ⟨"288", "Fire Ser…", true, ["- rev. 200…"]⟩,
  ⟨"289", "Medicine…", false, []⟩,
  ⟨"29", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"290", "Medicine…", false, []⟩,
  ⟨"291", "Medicine…", false, []⟩,
  ⟨"292", "Royal Ul…", true, ["- rev. 199…"]⟩
]
private def catalogueNumbers : List String := ["248", "249", "25", "250", "252", "253", "254", "255", "256", "257", "258", "259", "260", "261", "262", "263", "264", "265", "266", "267", "268", "269", "27", "273", "275", "276", "277", "278", "279", "28", "280", "281", "282", "283", "284", "285", "286", "288", "29", "292"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
