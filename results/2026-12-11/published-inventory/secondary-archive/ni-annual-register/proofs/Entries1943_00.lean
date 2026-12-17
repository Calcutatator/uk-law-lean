import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Storage …", true, ["- spent"]⟩,
  ⟨"100", "Waste of…", true, ["- rev. 194…"]⟩,
  ⟨"101", "Resident…", true, ["- rev. 194…"]⟩,
  ⟨"102", "Determin…", true, ["- spent"]⟩,
  ⟨"103", "Suppleme…", true, ["- rev. 194…"]⟩,
  ⟨"104", "County C…", true, ["- spent"]⟩,
  ⟨"105", "King's S…", true, ["- expired"]⟩,
  ⟨"106", "Undertak…", true, ["- spent"]⟩,
  ⟨"107", "Local", true, []⟩,
  ⟨"108", "Malone T…", true, ["- rev. 194…"]⟩,
  ⟨"109", "Ryegrass…", true, ["- expired"]⟩,
  ⟨"11", "Coal Sup…", true, ["- expired"]⟩,
  ⟨"110", "Trade Sc…", true, ["- rev. 195…"]⟩,
  ⟨"111", "Corn, Fe…", true, ["- rev. 194…"]⟩,
  ⟨"112", "Marketin…", true, ["- rev. 194…"]⟩,
  ⟨"113", "Poisons …", true, ["- spent"]⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Local", true, []⟩,
  ⟨"116", "National…", true, ["- spent"]⟩,
  ⟨"117", "Horticul…", true, ["- rev. 194…"]⟩,
  ⟨"118", "Bricks (…", true, ["- rev. 194…"]⟩,
  ⟨"119", "Unemploy…", true, ["- spent"]⟩,
  ⟨"12", "Scutch M…", true, ["- rev. 194…"]⟩,
  ⟨"120", "Petty Se…", true, ["- spent"]⟩,
  ⟨"121", "Grass Se…", true, ["- rev. 194…"]⟩,
  ⟨"122", "Tillage …", true, ["- expired"]⟩,
  ⟨"123", "Bacon In…", true, ["- expired"]⟩,
  ⟨"124", "Contract…", true, ["- rev. 195…"]⟩,
  ⟨"125", "Road Veh…", true, ["- spent"]⟩,
  ⟨"126", "Petty Se…", true, ["- rev. 194…"]⟩,
  ⟨"127", "Exported…", true, ["- expired"]⟩,
  ⟨"128", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"129", "Motor Ve…", true, ["- expired"]⟩,
  ⟨"13", "Unemploy…", true, ["- rev. 194…"]⟩,
  ⟨"130", "Local", true, []⟩,
  ⟨"131", "Local", true, []⟩,
  ⟨"132", "Local", true, []⟩,
  ⟨"133", "Sand and…", true, ["- rev. 194…"]⟩,
  ⟨"134", "Suppleme…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .expired, .spent, .local, .revocationRecorded, .expired, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .local, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .expired, .expired, .revocationRecorded, .spent, .revocationRecorded, .expired, .revocationRecorded, .expired, .revocationRecorded, .local, .local, .local, .revocationRecorded, .spent] := by decide +kernel

