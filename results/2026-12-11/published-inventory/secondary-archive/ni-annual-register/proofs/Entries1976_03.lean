import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"208", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"209", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"21", "Local", true, []⟩,
  ⟨"210", "Resettle…", false, ["- rev. wit…"]⟩,
  ⟨"211", "Game Pre…", true, ["- expired"]⟩,
  ⟨"212", "Labellin…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"214", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"215", "Supreme …", false, ["- rev. wit…"]⟩,
  ⟨"216", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"217", "Coroners…", false, []⟩,
  ⟨"218", "Industri…", true, ["- spent"]⟩,
  ⟨"219", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"22", "Revaluat…", false, ["- rev. wit…"]⟩,
  ⟨"220", "Jurors (…", true, ["- spent"]⟩,
  ⟨"221", "Child Be…", true, ["- spent"]⟩,
  ⟨"222", "Child Be…", false, []⟩,
  ⟨"223", "Child Be…", false, ["Am.- 197…", "Mod. - S…", "Reg. 1 a…", "Reg. 2 a…", "Reg. 2 r…", "Reg. 2 m…", "Reg. 4 r…"]⟩,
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
  ⟨"243", "Social S…", false, ["- rev. wit…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .spent, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "207" "208" = .lt := by decide +kernel

