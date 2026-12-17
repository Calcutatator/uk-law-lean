import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"243", "Automati…", false, ["Reg. 5 r…"]⟩,
  ⟨"244", "African …", false, ["Reg. 4 a…", "Reg. 19 …", "Reg. 28 …"]⟩,
  ⟨"245", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"246", "Social S…", false, ["Reg. 11 …"]⟩,
  ⟨"247", "Health a…", false, []⟩,
  ⟨"248", "Waste (F…", false, []⟩,
  ⟨"249", "Criminal…", false, []⟩,
  ⟨"25", "Parental…", false, []⟩,
  ⟨"250", "Jobseeke…", false, []⟩,
  ⟨"251", "Criminal…", false, []⟩,
  ⟨"252", "Justice …", false, []⟩,
  ⟨"253", "Fruit Ju…", false, ["Reg. 15 …", "w/e 3/12…", "Reg. 21 …", "Reg. 22 …", "Sch. 7 a…", "Sch. 9 a…"]⟩,
  ⟨"254", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"255", "Controll…", false, ["Reg. 1 a…", "Reg. 2 a…", "Sch. am.…"]⟩,
  ⟨"256", "M2/Trunk…", false, []⟩,
  ⟨"257", "Traffic …", false, []⟩,
  ⟨"258", "Pharmacy…", false, []⟩,
  ⟨"259", "Health a…", false, []⟩,
  ⟨"26", "Parental…", false, []⟩,
  ⟨"260", "Controll…", false, []⟩,
  ⟨"261", "Weights …", false, []⟩,
  ⟨"262", "Producer…", false, []⟩,
  ⟨"263", "Pensions…", false, []⟩,
  ⟨"264", "Off-Stre…", false, []⟩,
  ⟨"265", "Galwally…", false, []⟩,
  ⟨"266", "Route U6…", false, []⟩,
  ⟨"267", "Loading …", false, []⟩,
  ⟨"268", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"269", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"27", "Limeston…", false, []⟩,
  ⟨"270", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"271", "Waiting …", true, ["- rev. 202…"]⟩,
  ⟨"272", "Legal Ai…", false, []⟩,
  ⟨"273", "Parking …", false, ["Art. 5 a…", "Art. 6 a…", "Art. 11 …", "Art. 12 …", "Sch. 1 a…", "Sch. 3 a…", "Sch. 4 s…"]⟩,
  ⟨"274", "Roads (S…", false, ["Sch. 3 r…", "Sch. 4 r…"]⟩,
  ⟨"275", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"276", "Child Ma…", false, []⟩,
  ⟨"277", "Social S…", false, []⟩,
  ⟨"278", "Insolven…", false, []⟩,
  ⟨"279", "Trunk Ro…", false, []⟩
]
private def catalogueNumbers : List String := ["243", "244", "245", "246", "247", "248", "249", "25", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "26", "260", "261", "262", "263", "264", "265", "266", "267", "268", "269", "27", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
