import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Statutor…", false, []⟩,
  ⟨"208", "Not prin…", true, []⟩,
  ⟨"209", "Not prin…", true, []⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"210", "Medical …", true, ["- rev. 198…"]⟩,
  ⟨"211", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"212", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Local", true, []⟩,
  ⟨"214", "Not prin…", true, []⟩,
  ⟨"215", "Not prin…", true, []⟩,
  ⟨"216", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"217", "Rules of…", false, []⟩,
  ⟨"218", "Movement…", true, ["- rev. 199…"]⟩,
  ⟨"219", "Local", true, []⟩,
  ⟨"22", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"220", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"221", "Departme…", false, []⟩,
  ⟨"222", "Local", true, []⟩,
  ⟨"223", "Seeds (F…", true, ["- rev. 198…"]⟩,
  ⟨"224", "Not prin…", true, []⟩,
  ⟨"225", "Not prin…", true, []⟩,
  ⟨"226", "Roads (S…", false, []⟩,
  ⟨"227", "Rates Am…", false, []⟩,
  ⟨"228", "Industri…", false, []⟩,
  ⟨"229", "Industri…", false, []⟩,
  ⟨"23", "Unfair D…", false, ["- rev. wit…"]⟩,
  ⟨"230", "Industri…", false, []⟩,
  ⟨"231", "Local", true, []⟩,
  ⟨"232", "Local", true, []⟩,
  ⟨"233", "Bulk Mil…", true, ["- spent"]⟩,
  ⟨"234", "Judgment…", false, []⟩,
  ⟨"235", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"236", "Seed Pot…", true, ["- rev. 200…"]⟩,
  ⟨"237", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"238", "Game Bir…", true, ["- expired"]⟩,
  ⟨"239", "Suppleme…", false, ["Reg. 2 r…", "Reg. 3 r…"]⟩,
  ⟨"24", "Shirtmak…", false, ["Sch. 1 -…", "Sch. 2 -…"]⟩,
  ⟨"240", "Suppleme…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 4 r…", "Reg. 5 a…"]⟩,
  ⟨"241", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"242", "Suppleme…", false, ["Reg. 1 a…", "Regs. 2,…", "Reg. 4 r…", "Sch. 1 r…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .local, .local, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

