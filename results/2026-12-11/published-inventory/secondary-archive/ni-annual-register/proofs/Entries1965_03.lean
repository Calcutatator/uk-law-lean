import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"242", "Methylat…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .local, .local, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .revocationRecorded, .local, .expired, .noClassifiedEnding, .noClassifiedEnding, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .spent, .expired, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

