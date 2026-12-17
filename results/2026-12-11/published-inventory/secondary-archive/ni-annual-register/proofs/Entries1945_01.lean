import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Police (…", true, ["- spent"]⟩,
  ⟨"136", "Contribu…", true, ["- spent"]⟩,
  ⟨"137", "County O…", true, ["- spent"]⟩,
  ⟨"138", "Family A…", true, ["- spent"]⟩,
  ⟨"139", "Wages Co…", true, ["- rev. 198…"]⟩,
  ⟨"14", "Parliame…", true, ["- spent"]⟩,
  ⟨"15", "Public E…", true, ["- rev. 194…"]⟩,
  ⟨"16", "King's S…", true, ["- expired"]⟩,
  ⟨"17", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"18", "Housing …", true, ["- spent"]⟩,
  ⟨"19", "Electora…", true, ["- expired"]⟩,
  ⟨"2", "Rate of …", true, ["- expired"]⟩,
  ⟨"20", "Furnitur…", true, ["- rev. 194…"]⟩,
  ⟨"21", "Housing …", true, ["- spent"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"23", "Petty Se…", true, ["- rev. 194…"]⟩,
  ⟨"24", "Public U…", true, ["- spent"]⟩,
  ⟨"25", "Parliame…", true, ["- expired"]⟩,
  ⟨"26", "Tillage …", true, ["- spent"]⟩,
  ⟨"27", "Conditio…", true, ["- rev. 195…"]⟩,
  ⟨"28", "Bee Pest…", true, ["- rev. 194…"]⟩,
  ⟨"29", "Utility …", true, ["- rev. 194…"]⟩,
  ⟨"3", "Local", true, []⟩,
  ⟨"30", "Local", true, []⟩,
  ⟨"31", "Contribu…", true, ["- spent"]⟩,
  ⟨"32", "Local", true, []⟩,
  ⟨"33", "Nursery …", true, ["- rev. 194…"]⟩,
  ⟨"34", "Waste of…", true, ["- spent"]⟩,
  ⟨"35", "Ministri…", false, []⟩,
  ⟨"36", "Electora…", true, ["- expired"]⟩,
  ⟨"37", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"38", "Road Veh…", true, ["- spent"]⟩,
  ⟨"39", "Electora…", true, ["- expired"]⟩,
  ⟨"4", "Railways…", true, ["- expired"]⟩,
  ⟨"40", "Road Veh…", true, ["- rev. 194…"]⟩,
  ⟨"41", "Electric…", true, ["- rev. 199…"]⟩,
  ⟨"42", "Local Ca…", true, ["- spent"]⟩,
  ⟨"43", "NI Loans…", true, ["- spent"]⟩,
  ⟨"44", "NI Loans…", true, ["- spent"]⟩,
  ⟨"45", "Ulster L…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .expired, .revocationRecorded, .spent, .expired, .expired, .revocationRecorded, .spent, .local, .revocationRecorded, .spent, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .spent, .local, .revocationRecorded, .spent, .noClassifiedEnding, .expired, .expired, .spent, .expired, .expired, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

