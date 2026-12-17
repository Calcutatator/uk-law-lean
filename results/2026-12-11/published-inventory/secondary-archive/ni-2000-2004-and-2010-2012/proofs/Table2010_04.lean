import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"244", "Seahill …", false, []⟩,
  ⟨"245", "Access R…", false, []⟩,
  ⟨"246", "Misuse o…", false, []⟩,
  ⟨"247", "Misuse o…", false, []⟩,
  ⟨"248", "Control …", false, ["Sch. am.…"]⟩,
  ⟨"249", "Occupati…", false, []⟩,
  ⟨"25", "Airports…", false, []⟩,
  ⟨"250", "Pensions…", false, []⟩,
  ⟨"251", "Housing …", false, []⟩,
  ⟨"252", "Local Go…", false, []⟩,
  ⟨"253", "Zoonoses…", true, ["- rev. 201…"]⟩,
  ⟨"254", "Depot Ro…", false, []⟩,
  ⟨"255", "Park Dri…", false, []⟩,
  ⟨"256", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"257", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"258", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"259", "Nutritio…", false, []⟩,
  ⟨"26", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"260", "Moy Road…", false, []⟩,
  ⟨"261", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"262", "Clearway…", false, ["Art. 3 a…"]⟩,
  ⟨"263", "Prohibit…", false, ["Art. 3 a…"]⟩,
  ⟨"264", "Waiting …", true, ["- rev. 201…"]⟩,
  ⟨"265", "Parking …", false, []⟩,
  ⟨"266", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"267", "Taxis (P…", true, ["- rev. 202…"]⟩,
  ⟨"268", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"269", "St. Juli…", false, []⟩,
  ⟨"27", "Electric…", false, []⟩,
  ⟨"270", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"271", "Parking …", false, ["Art. 5 a…", "Art. 6 a…"]⟩,
  ⟨"272", "Medicine…", false, []⟩,
  ⟨"273", "Loading …", false, ["Art. 2 r…", "Sch. 1 -…"]⟩,
  ⟨"274", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"275", "Parking …", false, ["Art. 5 a…", "Art. 6 a…", "Sch. sub…"]⟩,
  ⟨"276", "Bus Lane…", false, []⟩,
  ⟨"277", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"278", "One-Way …", false, []⟩,
  ⟨"279", "Loading …", false, ["Art. 2 r…"]⟩,
  ⟨"28", "Lough Ne…", false, []⟩,
  ⟨"280", "Waiting …", false, ["Art. 3 a…"]⟩
]
private def catalogueNumbers : List String := ["244", "245", "246", "247", "248", "249", "25", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "26", "260", "261", "262", "263", "264", "265", "266", "267", "268", "269", "27", "270", "271", "273", "274", "275", "276", "277", "278", "279", "28", "280"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel
