import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "National…", true, ["- spent"]⟩,
  ⟨"244", "Mental H…", true, ["- spent"]⟩,
  ⟨"245", "Mental H…", true, ["- spent"]⟩,
  ⟨"246", "National…", true, ["- rev. 197…"]⟩,
  ⟨"247", "National…", true, ["- spent"]⟩,
  ⟨"248", "National…", true, ["- rev. 196…"]⟩,
  ⟨"249", "National…", true, ["- rev. 194…"]⟩,
  ⟨"25", "Industri…", true, ["- spent"]⟩,
  ⟨"250", "National…", true, ["- rev. 196…"]⟩,
  ⟨"251", "National…", true, ["- rev. 196…"]⟩,
  ⟨"252", "Non-Cont…", true, ["- spent"]⟩,
  ⟨"253", "Public H…", true, ["- spent"]⟩,
  ⟨"254", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"255", "Health S…", true, ["- spent"]⟩,
  ⟨"256", "National…", true, ["- rev. 196…"]⟩,
  ⟨"257", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"258", "National…", true, ["- spent"]⟩,
  ⟨"259", "Electora…", true, ["- rev. 195…"]⟩,
  ⟨"26", "Health A…", true, ["- rev. 196…"]⟩,
  ⟨"260", "Health S…", true, ["- rev.1956…"]⟩,
  ⟨"261", "Health S…", true, ["- rev. 195…"]⟩,
  ⟨"262", "Fire Ser…", true, ["- rev. 194…"]⟩,
  ⟨"263", "National…", false, []⟩,
  ⟨"264", "Sheep Di…", true, ["- expired"]⟩,
  ⟨"265", "General …", true, ["- rev. 197…"]⟩,
  ⟨"266", "Local", true, []⟩,
  ⟨"267", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"268", "Pigs Mar…", false, []⟩,
  ⟨"269", "Ulster T…", true, ["- spent"]⟩,
  ⟨"27", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"270", "Road Veh…", false, []⟩,
  ⟨"271", "Sugar Co…", true, ["- rev. 194…"]⟩,
  ⟨"272", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"273", "Laundry …", true, ["- rev. 194…"]⟩,
  ⟨"274", "General …", true, ["- rev. 194…"]⟩,
  ⟨"275", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"276", "Local", true, []⟩,
  ⟨"277", "Factorie…", true, ["- rev. 195…"]⟩,
  ⟨"278", "Baking W…", true, ["- rev. 194…"]⟩,
  ⟨"279", "Baking W…", true, ["- rev. 194…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .expired, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .spent, .expired, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

