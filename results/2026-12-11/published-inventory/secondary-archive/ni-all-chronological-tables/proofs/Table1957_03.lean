import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"235", "National…", false, ["- spent"]⟩,
  ⟨"236", "National…", false, ["- spent"]⟩,
  ⟨"237", "Increase…", false, []⟩,
  ⟨"238", "Census o…", false, ["- expired"]⟩,
  ⟨"239", "National…", false, ["- rev. 197…"]⟩,
  ⟨"24", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"240", "National…", false, ["- rev. 196…"]⟩,
  ⟨"241", "National…", true, ["- rev. 197…"]⟩,
  ⟨"242", "National…", true, ["- rev. 197…"]⟩,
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
  ⟨"32", "Accredit…", true, ["- supersed…"]⟩
]
private def catalogueNumbers : List String := ["235", "236", "237", "238", "239", "24", "240", "241", "242", "243", "244", "245", "246", "248", "249", "25", "250", "251", "253", "254", "255", "256", "257", "259", "260", "261", "262", "263", "264", "265", "266", "267", "268", "269", "270", "28", "29", "3", "31", "32"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.spent, .spent, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding] := by decide +kernel
