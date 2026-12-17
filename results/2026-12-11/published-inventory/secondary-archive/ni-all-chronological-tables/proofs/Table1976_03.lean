import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"224", "Child Be…", true, ["- rev. 198…"]⟩,
  ⟨"225", "Child Be…", true, ["- rev. 198…"]⟩,
  ⟨"226", "Child Be…", true, ["- rev. 197…"]⟩,
  ⟨"227", "Child Be…", false, ["Am. - 19…", "Reg. 2 a…", "Regs. 2,…", "Reg. 6 a…", "Reg. 8 a…", "Reg. 8 r…", "Regs. 10…", "Sch. rev…"]⟩,
  ⟨"228", "Solicito…", false, []⟩,
  ⟨"229", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"23", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"230", "Public H…", true, ["- rev. 197…"]⟩,
  ⟨"231", "Retail B…", true, ["- spent"]⟩,
  ⟨"232", "Readymad…", true, ["- rev. 198…"]⟩,
  ⟨"233", "Shirtmak…", true, ["- rev. 198…"]⟩,
  ⟨"234", "Catering…", true, ["- rev. 198…"]⟩,
  ⟨"235", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"236", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"237", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"238", "Occupati…", true, ["- rev. 199…"]⟩,
  ⟨"239", "Unsolici…", true, ["- rev. 197…"]⟩,
  ⟨"24", "Rates (R…", true, ["- expired"]⟩,
  ⟨"240", "Road Tra…", true, ["- spent"]⟩,
  ⟨"241", "Goods Ve…", false, []⟩,
  ⟨"242", "Heavy Go…", true, ["- rev. 198…"]⟩,
  ⟨"243", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"244", "Sex Disc…", true, ["- spent"]⟩,
  ⟨"245", "Warble F…", false, ["Am. - 19…", "Arts. 7,…"]⟩,
  ⟨"246", "Agricult…", false, []⟩,
  ⟨"247", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"248", "Medicine…", false, ["- rev. wit…"]⟩,
  ⟨"249", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"25", "Johne's …", true, ["- rev. 199…"]⟩,
  ⟨"250", "Roads (T…", true, ["- expired"]⟩,
  ⟨"251", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"252", "Seeds (F…", true, ["- rev. 197…"]⟩,
  ⟨"253", "Maintena…", true, ["- rev. 197…"]⟩,
  ⟨"254", "Students…", true, ["- rev. 197…"]⟩,
  ⟨"255", "Fertilis…", false, ["Am. - 19…"]⟩,
  ⟨"256", "Occupati…", true, ["- rev. 198…"]⟩,
  ⟨"257", "Water (T…", true, ["- rev. 197…"]⟩,
  ⟨"258", "Social S…", false, []⟩,
  ⟨"259", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"26", "Pigs (Fe…", false, []⟩,
  ⟨"260", "Seven Sp…", true, ["- expired"]⟩,
  ⟨"261", "Industri…", true, ["- rev. 199…"]⟩,
  ⟨"262", "Industri…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["224", "225", "226", "227", "228", "229", "23", "230", "231", "232", "233", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242", "243", "244", "245", "246", "247", "249", "25", "250", "251", "252", "253", "254", "255", "256", "258", "259", "26", "261", "262"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel
