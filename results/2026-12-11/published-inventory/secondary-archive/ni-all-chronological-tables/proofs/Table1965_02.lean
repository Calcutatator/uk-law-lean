import UKLaw.Interpretation.HistoricalRuleTables

open UKLaw.Interpretation.HistoricalRuleTables

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def table : Option (List Entry) := some [
  ⟨"201", "Housing …", true, ["- rev. 196…"]⟩,
  ⟨"202", "Laundry …", true, ["- rev. 197…"]⟩,
  ⟨"203", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"204", "Dangerou…", true, ["- spent"]⟩,
  ⟨"205", "Magistra…", false, []⟩,
  ⟨"206", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"207", "Superann…", true, ["- rev. 197…"]⟩,
  ⟨"208", "Local", true, []⟩,
  ⟨"209", "Roads (S…", false, ["Am. - 19…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"21", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"210", "Local", true, []⟩,
  ⟨"211", "Local", true, []⟩,
  ⟨"212", "Petty Se…", true, ["- spent"]⟩,
  ⟨"213", "Marketin…", true, ["- rev. 196…"]⟩,
  ⟨"214", "Legal Ai…", false, []⟩,
  ⟨"215", "National…", false, ["- rev. 197…"]⟩,
  ⟨"216", "Contract…", false, []⟩,
  ⟨"217", "Legal Ai…", false, ["Regs. ap…", "Am.- 196…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 3 a…", "Regs. 1 …", "Reg. 3A,…", "Reg. 3B …", "Reg. 4 a…", "Reg. 4 r…", "Reg. 5 a…", "Reg. 5 r…", "Reg. 6 a…", "Reg. 6 r…", "Reg. 7 a…", "Regs. 7 …", "Reg. 8 a…", "Reg. 9 a…", "Reg. 10 …", "Reg. 11 …", "Reg. 12 …", "Reg. 13 …", "Reg. 13A…", "Reg. 14 …", "Reg. 15 …", "Regs. 15…", "Reg. 17 …", "Reg. 18 …", "Regs. 19…", "Reg. 21A…", "Reg. 21B…", "Reg. 22 …", "Regs. 22…", "Reg. 26 …", "Reg. 27 …", "Reg. 28 …", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"218", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"219", "Federate…", false, ["Am.- 197…"]⟩,
  ⟨"22", "Local", true, []⟩,
  ⟨"220", "Order re…", false, []⟩,
  ⟨"221", "Examinat…", true, ["- rev. 199…"]⟩,
  ⟨"222", "Wholesal…", true, ["- rev. 197…"]⟩,
  ⟨"223", "Wholesal…", true, ["- rev. 197…"]⟩,
  ⟨"224", "Local", true, []⟩,
  ⟨"225", "Roads (S…", false, ["Am. - 19…", "Sch. 1 r…"]⟩,
  ⟨"226", "Trade Un…", true, ["- spent"]⟩,
  ⟨"227", "Poisons …", true, ["- spent"]⟩,
  ⟨"228", "Poisons …", true, ["- rev. 196…"]⟩,
  ⟨"229", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"23", "Local", true, []⟩,
  ⟨"230", "Northern…", true, ["- expired"]⟩,
  ⟨"231", "Magistra…", false, ["Rules 6A…"]⟩,
  ⟨"232", "Trade Un…", false, []⟩,
  ⟨"233", "Local", true, []⟩,
  ⟨"234", "Legal Ai…", false, []⟩,
  ⟨"235", "Legal Ai…", true, ["- rev. 201…"]⟩,
  ⟨"236", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"237", "Aerated …", true, ["- rev. 197…"]⟩,
  ⟨"238", "Contract…", false, []⟩,
  ⟨"239", "National…", true, ["- rev. 197…"]⟩,
  ⟨"24", "Roads (S…", false, ["- spent"]⟩,
  ⟨"240", "National…", true, ["- spent"]⟩,
  ⟨"241", "Census o…", true, ["- expired"]⟩,
  ⟨"242", "Methylat…", false, []⟩,
  ⟨"243", "Legal Ai…", false, []⟩,
  ⟨"244", "Legal Ai…", false, ["- rev. wit…"]⟩
]
private def catalogueNumbers : List String := ["201", "202", "203", "204", "205", "206", "207", "209", "21", "212", "213", "214", "215", "216", "217", "218", "219", "220", "221", "222", "223", "225", "226", "227", "228", "229", "231", "232", "234", "235", "236", "237", "238", "239", "24", "240", "241", "242", "243", "244"]

example : strictlyIncreasing ((table.getD []).map Entry.number) = true ∧
    strictlyIncreasing catalogueNumbers = true := by decide +kernel

example : orderedReadings table catalogueNumbers = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .expired, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel
