import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"228", "National…", true, ["- rev. 197…"]⟩,
  ⟨"229", "Fire Ser…", true, ["- rev. 197…"]⟩,
  ⟨"23", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"230", "Employme…", false, ["Am.- 197…"]⟩,
  ⟨"231", "Ulster C…", true, ["- spent"]⟩,
  ⟨"232", "No Detai…", true, []⟩,
  ⟨"233", "Retail B…", true, ["- rev. 197…"]⟩,
  ⟨"234", "Training…", true, ["- rev. 197…"]⟩,
  ⟨"235", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"236", "National…", true, ["- rev. 197…"]⟩,
  ⟨"237", "National…", true, ["- spent"]⟩,
  ⟨"238", "Carcase …", true, ["- rev. 197…"]⟩,
  ⟨"239", "Educatio…", false, []⟩,
  ⟨"24", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"240", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"241", "Welfare …", true, ["- rev. 197…"]⟩,
  ⟨"242", "Housing …", false, []⟩,
  ⟨"243", "Belfast …", true, ["- spent"]⟩,
  ⟨"244", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"245", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"246", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"247", "Accredit…", true, ["- rev. 197…"]⟩,
  ⟨"248", "Friendly…", false, ["Am.-1975…", "Sch. 2 a…"]⟩,
  ⟨"249", "Local", true, []⟩,
  ⟨"25", "Electric…", true, ["- rev. 197…"]⟩,
  ⟨"250", "Local", true, []⟩,
  ⟨"251", "Local", true, []⟩,
  ⟨"252", "Ministri…", false, []⟩,
  ⟨"253", "Ministri…", false, []⟩,
  ⟨"254", "Coroners…", false, []⟩,
  ⟨"255", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"256", "Aid to I…", false, ["- rev. wit…"]⟩,
  ⟨"257", "Local", true, []⟩,
  ⟨"258", "Local", true, []⟩,
  ⟨"259", "Local", true, []⟩,
  ⟨"26", "Emergenc…", true, ["- rev. 197…"]⟩,
  ⟨"260", "Local", true, []⟩,
  ⟨"261", "Local", true, []⟩,
  ⟨"262", "Local", true, []⟩,
  ⟨"263", "Pensions…", false, ["Am. - SI…"]⟩,
  ⟨"264", "Pensions…", false, []⟩,
  ⟨"265", "Increase…", false, []⟩,
  ⟨"266", "Royal Ul…", false, ["- rev. 197…"]⟩,
  ⟨"267", "Pensions…", false, ["- rev. 198…"]⟩,
  ⟨"268", "Livestoc…", false, []⟩,
  ⟨"269", "Road Tra…", false, ["- rev. 197…"]⟩,
  ⟨"27", "Judgemen…", true, ["- spent"]⟩,
  ⟨"270", "Medicine…", false, []⟩,
  ⟨"271", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"272", "Local", true, []⟩,
  ⟨"273", "Local", true, []⟩,
  ⟨"274", "Local", true, []⟩,
  ⟨"275", "Bread an…", true, ["- rev. 198…"]⟩,
  ⟨"276", "Suppleme…", true, ["- rev. 197…"]⟩
]
private def catalogueNumbers : List String := ["228", "229", "23", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242", "243", "244", "245", "246", "247", "248", "252", "253", "254", "255", "256", "26", "263", "264", "265", "266", "267", "268", "269", "27", "271", "275", "276"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel
