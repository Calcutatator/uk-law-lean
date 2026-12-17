import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"182", "Public H…", true, ["- spent"]⟩,
  ⟨"183", "Housing …", true, ["- spent"]⟩,
  ⟨"184", "Accredit…", true, ["- rev. 196…"]⟩,
  ⟨"185", "Sunday B…", true, ["- expired"]⟩,
  ⟨"186", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"187", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"188", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"189", "Local", true, []⟩,
  ⟨"19", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"190", "Health S…", true, ["- spent"]⟩,
  ⟨"191", "Health S…", true, ["- spent"]⟩,
  ⟨"192", "Local", true, []⟩,
  ⟨"193", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"194", "Linen an…", true, ["- rev. 196…"]⟩,
  ⟨"195", "Wholesal…", true, ["- rev. 196…"]⟩,
  ⟨"196", "Live Sto…", true, ["- rev. 196…"]⟩,
  ⟨"197", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"198", "Tubercul…", true, ["- rev. 196…"]⟩,
  ⟨"199", "Flax (Ge…", true, ["- spent"]⟩,
  ⟨"2", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"20", "Grammar …", true, ["- rev. 196…"]⟩,
  ⟨"200", "Foyle Ar…", true, ["- rev. 196…"]⟩,
  ⟨"201", "Developm…", true, ["- rev. 197…"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"24", "Local", true, []⟩,
  ⟨"25", "Importat…", true, ["- expired"]⟩,
  ⟨"26", "National…", true, ["- spent"]⟩,
  ⟨"27", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"28", "Local", true, []⟩,
  ⟨"29", "Local", true, []⟩,
  ⟨"3", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"30", "Foyle Ar…", false, []⟩,
  ⟨"31", "Educatio…", true, ["- rev. 197…"]⟩,
  ⟨"32", "National…", true, ["- rev. 196…"]⟩,
  ⟨"33", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"34", "Local", true, []⟩,
  ⟨"35", "Betting …", false, []⟩,
  ⟨"36", "Royal Ul…", true, ["- rev. 196…"]⟩,
  ⟨"37", "Training…", true, ["- rev. 196…"]⟩,
  ⟨"38", "Local", true, []⟩,
  ⟨"39", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"4", "Road Hau…", true, ["- rev. 195…"]⟩,
  ⟨"40", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"41", "Baking W…", true, ["- rev. 196…"]⟩,
  ⟨"42", "Parliame…", true, ["- spent"]⟩,
  ⟨"43", "National…", true, ["- rev. 196…"]⟩,
  ⟨"44", "Methylat…", false, []⟩,
  ⟨"45", "Civil Se…", true, ["- spent"]⟩,
  ⟨"46", "Training…", true, ["- expired"]⟩,
  ⟨"47", "Accredit…", true, ["- spent"]⟩
]
private def catalogueNumbers : List String := ["182", "183", "184", "186", "187", "188", "19", "190", "191", "193", "194", "195", "196", "197", "198", "199", "2", "20", "200", "201", "26", "27", "3", "30", "31", "32", "33", "35", "36", "37", "39", "4", "40", "41", "42", "43", "44", "45", "46", "47"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .expired, .spent] := by decide +kernel
