import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "Personal…", true, ["- rev. 199…"]⟩,
  ⟨"208", "Horse Ra…", true, ["- rev. 199…"]⟩,
  ⟨"209", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"21", "Health a…", false, []⟩,
  ⟨"210", "Compulso…", false, ["Art. 2 a…"]⟩,
  ⟨"211", "Interest…", false, []⟩,
  ⟨"212", "Rules of…", false, []⟩,
  ⟨"213", "Countrys…", false, ["Reg. 2 a…", "Reg. 5 a…", "Regs. 6,…", "Reg. 10 …", "Regs. 10…"]⟩,
  ⟨"214", "Certific…", true, ["- rev. 199…"]⟩,
  ⟨"215", "Roads (S…", false, ["Sch. 1, …"]⟩,
  ⟨"216", "Gas (199…", false, []⟩,
  ⟨"217", "Protecti…", true, ["- rev. 200…"]⟩,
  ⟨"218", "Income S…", false, ["- rev. wit…"]⟩,
  ⟨"219", "Disabili…", false, []⟩,
  ⟨"22", "Litter (…", false, []⟩,
  ⟨"220", "Sperrin …", false, []⟩,
  ⟨"221", "Housing …", true, ["- rev. 200…"]⟩,
  ⟨"222", "Legal Ai…", false, []⟩,
  ⟨"223", "Street W…", false, []⟩,
  ⟨"224", "Family C…", false, []⟩,
  ⟨"225", "Social S…", false, []⟩,
  ⟨"226", "Road Rac…", true, []⟩,
  ⟨"227", "Road Rac…", true, []⟩,
  ⟨"228", "Offshore…", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 9 a…", "Regs. 12…", "Reg. 18 …", "Reg. 19 …", "Reg. 23 …", "Reg. 24 …", "Reg. 26 …", "Sch. 1 a…", "Sch. 1 r…", "Sch. 1A …", "Sch. 2 r…"]⟩,
  ⟨"229", "Suckler …", false, ["- rev. wit…"]⟩,
  ⟨"23", "Air Qual…", false, []⟩,
  ⟨"230", "Hill Liv…", false, ["- rev. wit…"]⟩,
  ⟨"231", "Game Bir…", false, []⟩,
  ⟨"232", "Planning…", true, ["- rev. 201…"]⟩,
  ⟨"233", "On-Stree…", false, []⟩,
  ⟨"234", "Seymour …", false, []⟩,
  ⟨"235", "Road Rac…", true, []⟩,
  ⟨"236", "Road Rac…", true, []⟩,
  ⟨"237", "Off-Stre…", false, []⟩,
  ⟨"238", "Diseases…", true, ["- rev. 199…"]⟩,
  ⟨"239", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"24", "Social S…", false, ["- rev. wit…"]⟩,
  ⟨"240", "Tubercul…", true, ["- rev. 199…"]⟩,
  ⟨"241", "Parking …", true, ["- rev. 199…"]⟩,
  ⟨"242", "Seed Pot…", true, ["- rev. 200…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

