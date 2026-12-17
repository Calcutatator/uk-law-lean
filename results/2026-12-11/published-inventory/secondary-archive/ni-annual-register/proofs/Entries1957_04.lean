import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "National…", true, ["- spent"]⟩,
  ⟨"244", "Registra…", true, ["- rev. 197…"]⟩,
  ⟨"245", "Bakehous…", true, ["- spent"]⟩,
  ⟨"246", "National…", true, ["- rev. 195…"]⟩,
  ⟨"247", "Local", true, []⟩,
  ⟨"248", "Motor Ve…", true, ["- rev. 196…"]⟩,
  ⟨"249", "Public R…", true, ["- rev. 196…"]⟩,
  ⟨"25", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"250", "Housing …", true, ["- expired"]⟩,
  ⟨"251", "Housing …", true, ["- spent"]⟩,
  ⟨"252", "Local", true, []⟩,
  ⟨"253", "Health S…", true, ["- rev. 196…"]⟩,
  ⟨"254", "National…", true, ["- rev. 196…"]⟩,
  ⟨"255", "Non-Cont…", true, ["- rev. 196…"]⟩,
  ⟨"256", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"257", "National…", true, ["- spent"]⟩,
  ⟨"258", "Local", true, []⟩,
  ⟨"259", "National…", false, ["- spent"]⟩,
  ⟨"26", "Rate of …", true, ["- rev. 195…"]⟩,
  ⟨"260", "County C…", false, ["- rev. 196…"]⟩,
  ⟨"261", "Rent Res…", false, ["Am. - 19…"]⟩,
  ⟨"262", "Flax (Ge…", true, ["- rev. 195…"]⟩,
  ⟨"263", "Electora…", true, ["- rev. 196…"]⟩,
  ⟨"264", "National…", true, ["- spent"]⟩,
  ⟨"265", "National…", true, ["- spent"]⟩,
  ⟨"266", "National…", true, ["- rev. 196…"]⟩,
  ⟨"267", "National…", true, ["- rev. 197…"]⟩,
  ⟨"268", "National…", true, ["- rev. 196…"]⟩,
  ⟨"269", "National…", true, ["- spent"]⟩,
  ⟨"27", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"270", "National…", true, ["- rev. 197…"]⟩,
  ⟨"271", "Local", true, []⟩,
  ⟨"28", "Retail B…", true, ["- rev. 196…"]⟩,
  ⟨"29", "Training…", true, ["- rev. 195…"]⟩,
  ⟨"3", "Civil Au…", true, ["- spent"]⟩,
  ⟨"30", "Agricult…", true, ["- expired"]⟩,
  ⟨"31", "Milk Mar…", true, ["- suspende…"]⟩,
  ⟨"32", "Accredit…", true, ["- supersed…"]⟩,
  ⟨"33", "Grammar …", true, ["- rev. 195…"]⟩,
  ⟨"34", "Grammar …", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .spent, .expired, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

