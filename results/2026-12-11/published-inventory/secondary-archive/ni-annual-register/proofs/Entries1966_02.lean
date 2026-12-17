import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Road Tra…", true, ["- rev. 197…"]⟩,
  ⟨"172", "Marketin…", true, ["- supersed…"]⟩,
  ⟨"173", "Civil Au…", true, ["- spent"]⟩,
  ⟨"174", "Teachers…", true, ["- rev. 196…"]⟩,
  ⟨"175", "Game Pre…", true, ["- spent"]⟩,
  ⟨"176", "Fisherie…", true, ["- spent"]⟩,
  ⟨"177", "Institut…", true, ["- spent"]⟩,
  ⟨"178", "Belfast …", true, ["- spent"]⟩,
  ⟨"179", "Wild Bir…", true, ["- spent"]⟩,
  ⟨"18", "Local", true, []⟩,
  ⟨"180", "Wild Bir…", true, ["- spent"]⟩,
  ⟨"181", "Brucello…", true, ["- rev. 196…"]⟩,
  ⟨"182", "Local Ed…", true, ["- rev. 197…"]⟩,
  ⟨"183", "Suppleme…", false, []⟩,
  ⟨"184", "National…", false, ["- spent"]⟩,
  ⟨"185", "Wild Bir…", false, []⟩,
  ⟨"186", "Warble F…", true, ["- rev. 196…"]⟩,
  ⟨"187", "Agricult…", true, ["- spent"]⟩,
  ⟨"188", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"189", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"19", "Local", true, []⟩,
  ⟨"190", "Warble F…", true, ["- spent"]⟩,
  ⟨"191", "Accredit…", true, ["- rev. 197…"]⟩,
  ⟨"192", "Salad Cr…", false, ["Am.- 196…", "Reg. 2 r…", "Reg. 2A …", "Reg. 3 r…", "Reg. 8A …", "Regs. 8,…"]⟩,
  ⟨"193", "National…", true, ["- rev. 197…"]⟩,
  ⟨"194", "Local", true, []⟩,
  ⟨"195", "Registra…", true, ["- spent"]⟩,
  ⟨"196", "National…", true, ["- rev. 197…"]⟩,
  ⟨"197", "Superann…", false, []⟩,
  ⟨"198", "Superann…", false, []⟩,
  ⟨"199", "Movement…", true, ["- rev. 198…"]⟩,
  ⟨"2", "Road Hau…", true, ["- rev. 196…"]⟩,
  ⟨"20", "Diseases…", true, ["- spent"]⟩,
  ⟨"200", "Mineral …", true, ["- rev. 201…"]⟩,
  ⟨"201", "Local", true, []⟩,
  ⟨"202", "Roads (S…", true, ["- rev. 198…"]⟩,
  ⟨"203", "Pharmace…", false, ["- rev. wit…"]⟩,
  ⟨"204", "Marketin…", true, ["- rev. 199…"]⟩,
  ⟨"205", "Butter R…", true, ["- rev. 199…"]⟩,
  ⟨"206", "Institut…", true, ["- rev. 196…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .spent, .spent, .spent, .spent, .spent, .local, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

