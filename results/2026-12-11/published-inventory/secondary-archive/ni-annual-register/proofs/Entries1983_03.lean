import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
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
  ⟨"239", "Roads (S…", false, ["Sch. ite…"]⟩,
  ⟨"24", "Seed Pot…", false, ["Art. 5 a…", "Art. 5A …"]⟩,
  ⟨"240", "Off-Stre…", true, ["- rev. 199…"]⟩,
  ⟨"241", "Not prin…", true, []⟩,
  ⟨"242", "Seed Pot…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .local, .local, .local, .local, .local, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

