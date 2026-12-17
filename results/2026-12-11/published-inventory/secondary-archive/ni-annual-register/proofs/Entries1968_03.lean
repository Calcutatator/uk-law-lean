import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"208", "Local", true, []⟩,
  ⟨"209", "Control …", true, ["- spent"]⟩,
  ⟨"21", "Foot and…", true, ["- rev. 196…"]⟩,
  ⟨"210", "Accredit…", true, ["- rev. 197…"]⟩,
  ⟨"211", "Public H…", true, ["- rev. 198…"]⟩,
  ⟨"212", "Local", true, []⟩,
  ⟨"213", "County C…", true, ["- spent"]⟩,
  ⟨"214", "Teachers…", true, ["- spent"]⟩,
  ⟨"215", "Game Pre…", true, ["- expired"]⟩,
  ⟨"216", "Road Tra…", true, ["- rev. SI …"]⟩,
  ⟨"217", "Skimmed …", true, ["- rev. 197…"]⟩,
  ⟨"218", "Criminal…", false, ["Am.- 197…", "Rule 2 a…", "Rules 3 …", "Rule 5 a…", "Rule 7 a…", "Rule 7 r…", "Rules 7A…", "Rule 20A…", "Rule 20B…", "Rule 20C…", "Rule 20D…", "Rule 20F…", "Rule 21 …", "Rules 22…", "Rule 24 …", "Rule 30 …", "Rule 32 …", "Rule 33 …", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"219", "Cattle H…", true, ["- spent"]⟩,
  ⟨"22", "Redundan…", true, ["- spent"]⟩,
  ⟨"220", "Retail B…", true, ["- rev. 197…"]⟩,
  ⟨"221", "Catering…", true, ["- rev. 197…"]⟩,
  ⟨"222", "Catering…", true, ["- rev. 197…"]⟩,
  ⟨"223", "Northern…", true, ["- expired"]⟩,
  ⟨"224", "Local", true, []⟩,
  ⟨"225", "Roads (S…", false, ["Sch. 2 a…"]⟩,
  ⟨"226", "Local", true, []⟩,
  ⟨"227", "Road Tra…", true, ["- rev. 197…"]⟩,
  ⟨"228", "Reports …", true, ["- rev. 201…"]⟩,
  ⟨"229", "Hoists a…", false, ["- rev. wit…"]⟩,
  ⟨"23", "Newtowna…", true, ["- spent"]⟩,
  ⟨"230", "Local", true, []⟩,
  ⟨"231", "Industri…", false, []⟩,
  ⟨"232", "Alkali, …", true, ["- rev. 197…"]⟩,
  ⟨"233", "Youth Em…", true, ["- spent"]⟩,
  ⟨"234", "Local", true, []⟩,
  ⟨"235", "Engineer…", true, ["- rev. 199…"]⟩,
  ⟨"236", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"237", "Brucello…", true, ["- rev. 197…"]⟩,
  ⟨"238", "Census o…", true, ["- expired"]⟩,
  ⟨"239", "National…", true, ["- rev. 197…"]⟩,
  ⟨"24", "Salmon R…", true, ["- rev. 196…"]⟩,
  ⟨"240", "National…", true, ["- rev. 197…"]⟩,
  ⟨"241", "Housing …", true, ["- rev. 199…"]⟩,
  ⟨"242", "Housing …", true, ["- rev. 197…"]⟩,
  ⟨"243", "Health S…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .spent, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .local, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .noClassifiedEnding, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "207" "208" = .lt := by decide +kernel

