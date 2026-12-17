import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"190", "Legal Ai…", false, []⟩,
  ⟨"191", "Suppleme…", false, ["Reg. 3 r…", "Reg. 5 r…", "Reg. 6 r…", "Reg. 8 r…"]⟩,
  ⟨"192", "Social S…", false, []⟩,
  ⟨"193", "Social S…", false, []⟩,
  ⟨"194", "Not prin…", true, []⟩,
  ⟨"195", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"196", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"197", "Level Cr…", true, ["- rev. 199…"]⟩,
  ⟨"198", "Traffic …", true, ["- rev. 200…"]⟩,
  ⟨"199", "Not prin…", true, []⟩,
  ⟨"2", "M1-M2 Li…", false, ["Am. - 20…", "Reg. 6 -…"]⟩,
  ⟨"20", "Level Cr…", true, ["- rev. 198…"]⟩,
  ⟨"200", "Poisons …", false, ["Sch. Pt.…", "Sch. Pts…"]⟩,
  ⟨"201", "Poisons …", false, ["Reg. 4 a…", "Reg. 6 a…", "Regs. 7,…", "Reg. 12 …", "Regs. 14…", "Reg. 18 …", "Reg. 19 …", "Regs. 20…", "Reg. 22 …", "Reg. 23 …", "Sch. 1 a…", "Schs. 2,…", "Sch. 4 a…", "Sch. 4 r…", "Schs. 6,…", "Sch. 12 …"]⟩,
  ⟨"202", "Game Bir…", true, ["- expired"]⟩,
  ⟨"203", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"204", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"205", "Not prin…", true, []⟩,
  ⟨"206", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"207", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"208", "Not prin…", true, []⟩,
  ⟨"209", "Diving O…", false, ["- rev. wit…"]⟩,
  ⟨"21", "Level Cr…", true, ["- rev. 198…"]⟩,
  ⟨"210", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"211", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"212", "Barnacle…", true, ["- expired"]⟩,
  ⟨"213", "Local", true, []⟩,
  ⟨"214", "Seeds (F…", true, ["- rev. 198…"]⟩,
  ⟨"215", "Suppleme…", false, ["Reg. 3 -…"]⟩,
  ⟨"216", "Family I…", false, ["Reg. 3 r…"]⟩,
  ⟨"217", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"218", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"219", "Dogs (Ex…", false, []⟩,
  ⟨"22", "Ulster S…", false, []⟩,
  ⟨"220", "Local", true, []⟩,
  ⟨"221", "Local", true, []⟩,
  ⟨"222", "Local", true, []⟩,
  ⟨"223", "Local", true, []⟩,
  ⟨"224", "Local", true, []⟩,
  ⟨"225", "Local", true, []⟩,
  ⟨"226", "Londonde…", false, []⟩,
  ⟨"227", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"228", "Sex Disc…", false, []⟩,
  ⟨"229", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"23", "Pensions…", false, []⟩,
  ⟨"230", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"231", "Industri…", false, []⟩,
  ⟨"232", "Industri…", false, []⟩,
  ⟨"233", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"234", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"235", "Commissi…", false, []⟩,
  ⟨"236", "Water (T…", true, ["- rev. 198…"]⟩,
  ⟨"237", "Child Be…", false, []⟩,
  ⟨"238", "Restrict…", false, ["- spent"]⟩,
  ⟨"239", "Roads (S…", false, ["Sch. ite…"]⟩
]
private def catalogueNumbers : List String := ["190", "191", "192", "193", "195", "196", "197", "198", "2", "20", "200", "201", "202", "203", "204", "206", "207", "209", "21", "210", "212", "214", "215", "216", "217", "218", "219", "22", "226", "227", "228", "23", "230", "231", "232", "233", "235", "237", "238", "239"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .noClassifiedEnding] := by decide +kernel
