import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Solid Pa…", false, []⟩,
  ⟨"208", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"209", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"21", "Health a…", false, ["Reg. 2 r…", "Reg. 2 a…"]⟩,
  ⟨"210", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"211", "Sheep Im…", true, ["- rev. 198…"]⟩,
  ⟨"212", "Blackfac…", true, ["- rev. 198…"]⟩,
  ⟨"213", "Electora…", false, []⟩,
  ⟨"214", "Maintena…", true, ["- rev. 197…"]⟩,
  ⟨"215", "Legal Ai…", true, ["- spent"]⟩,
  ⟨"216", "College …", true, ["- rev. 197…"]⟩,
  ⟨"217", "Grammar …", true, ["- rev. 199…"]⟩,
  ⟨"218", "Escallop…", true, ["- spent"]⟩,
  ⟨"219", "Pharmace…", true, ["- rev. 198…"]⟩,
  ⟨"22", "Housing …", false, []⟩,
  ⟨"220", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"221", "Local", true, []⟩,
  ⟨"222", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"223", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"224", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"225", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"226", "Seeds (F…", true, ["- rev. 197…"]⟩,
  ⟨"227", "Coroners…", true, ["- rev. 197…"]⟩,
  ⟨"228", "Warble F…", false, []⟩,
  ⟨"229", "Medicine…", true, ["- rev. 199…"]⟩,
  ⟨"23", "Rates (R…", true, ["- expired"]⟩,
  ⟨"230", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"231", "Payments…", true, ["- rev. 198…"]⟩,
  ⟨"232", "Industri…", false, []⟩,
  ⟨"233", "Code of …", true, ["- rev. 200…"]⟩,
  ⟨"234", "Prohibit…", true, ["- rev. 197…"]⟩,
  ⟨"235", "No Detai…", true, []⟩,
  ⟨"236", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"237", "Marketin…", true, ["- rev. 198…"]⟩,
  ⟨"238", "Family I…", true, ["- rev. 197…"]⟩,
  ⟨"239", "Importat…", true, ["- rev. 198…"]⟩,
  ⟨"24", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"240", "Fertilis…", true, ["- rev. 199…"]⟩,
  ⟨"241", "Dressmak…", true, ["- rev. 198…"]⟩,
  ⟨"242", "Dressmak…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

