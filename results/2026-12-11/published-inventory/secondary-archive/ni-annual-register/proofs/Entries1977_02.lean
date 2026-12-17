import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"171", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"172", "Magistra…", false, ["- rev. wit…"]⟩,
  ⟨"173", "Magistra…", false, []⟩,
  ⟨"174", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"175", "Oil Heat…", false, []⟩,
  ⟨"176", "Waiting …", true, ["- rev. 197…"]⟩,
  ⟨"177", "Labour R…", false, ["Art 4. r…", "Sch. am.…"]⟩,
  ⟨"178", "Secondar…", true, ["- rev. 198…"]⟩,
  ⟨"179", "Medicine…", false, []⟩,
  ⟨"18", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"180", "Roads (T…", true, ["- rev. 198…"]⟩,
  ⟨"181", "Weights …", true, ["- rev. 198…"]⟩,
  ⟨"182", "Fruit Ju…", true, ["- rev. 200…"]⟩,
  ⟨"183", "Local", true, []⟩,
  ⟨"184", "Local", true, []⟩,
  ⟨"185", "Local", true, []⟩,
  ⟨"186", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"187", "Seeds (F…", true, ["- rev. 197…"]⟩,
  ⟨"188", "Salaries…", true, ["- rev. 197…"]⟩,
  ⟨"189", "Lands Tr…", true, ["- rev. 197…"]⟩,
  ⟨"19", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"190", "Motor Ve…", false, []⟩,
  ⟨"191", "Indictme…", true, ["- rev. 197…"]⟩,
  ⟨"192", "Petty Se…", false, []⟩,
  ⟨"193", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"194", "Forest R…", true, ["- rev. 200…"]⟩,
  ⟨"195", "Child Be…", true, ["- rev. 198…"]⟩,
  ⟨"196", "Condense…", true, ["- rev. 200…"]⟩,
  ⟨"197", "Local", true, []⟩,
  ⟨"198", "Seven Sp…", true, ["- expired"]⟩,
  ⟨"199", "Local", true, []⟩,
  ⟨"2", "Social S…", false, []⟩,
  ⟨"20", "Industri…", false, []⟩,
  ⟨"200", "Magistra…", false, ["- rev. wit…"]⟩,
  ⟨"201", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"202", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"203", "Glarryfo…", true, ["- expired"]⟩,
  ⟨"204", "Road Tra…", true, ["- spent"]⟩,
  ⟨"205", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"206", "Coroners…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .expired, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .spent, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "170" "171" = .lt := by decide +kernel

