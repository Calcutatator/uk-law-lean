import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"207", "National…", true, ["- spent"]⟩,
  ⟨"208", "Suppleme…", true, ["- rev. 197…"]⟩,
  ⟨"209", "Roads (T…", true, ["- expired"]⟩,
  ⟨"21", "Electric…", false, []⟩,
  ⟨"210", "General …", true, ["- rev. 197…"]⟩,
  ⟨"211", "Game Pre…", true, ["- expired"]⟩,
  ⟨"212", "Game Pre…", true, ["- expired"]⟩,
  ⟨"213", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"214", "Road Veh…", true, ["- rev. 199…"]⟩,
  ⟨"215", "Foyle Ar…", true, ["- spent"]⟩,
  ⟨"216", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"217", "Wild Bir…", true, ["- expired"]⟩,
  ⟨"218", "Teachers…", true, ["- rev. 197…"]⟩,
  ⟨"219", "Petty Se…", true, ["- rev. 197…"]⟩,
  ⟨"22", "Health S…", true, ["- spent"]⟩,
  ⟨"220", "Children…", false, []⟩,
  ⟨"221", "Magistra…", false, ["- rev. wit…"]⟩,
  ⟨"222", "Road Hau…", true, ["- rev. 197…"]⟩,
  ⟨"223", "Prison (…", true, ["- rev. 198…"]⟩,
  ⟨"224", "Children…", true, ["- rev. 197…"]⟩,
  ⟨"225", "National…", true, ["- rev. 197…"]⟩,
  ⟨"226", "Food (Co…", true, ["- rev. 197…"]⟩,
  ⟨"227", "Measurin…", true, ["- rev. 197…"]⟩,
  ⟨"228", "Royal Ul…", true, ["- spent"]⟩,
  ⟨"229", "Royal Ul…", true, ["- rev. 197…"]⟩,
  ⟨"23", "Londonde…", false, []⟩,
  ⟨"230", "Ulster S…", true, ["- spent"]⟩,
  ⟨"231", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"232", "National…", true, ["- rev. 197…"]⟩,
  ⟨"233", "Meat (St…", true, ["- rev. 198…"]⟩,
  ⟨"234", "Local", true, []⟩,
  ⟨"235", "Teachers…", true, ["- spent"]⟩,
  ⟨"236", "Workmen'…", true, ["- rev. 197…"]⟩,
  ⟨"237", "Roads (S…", false, []⟩,
  ⟨"238", "Industri…", false, []⟩,
  ⟨"239", "Industri…", false, []⟩,
  ⟨"24", "Londonde…", false, []⟩,
  ⟨"240", "Local", true, []⟩,
  ⟨"241", "Insuranc…", true, ["- spent"]⟩,
  ⟨"242", "Insuranc…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.spent, .revocationRecorded, .expired, .noClassifiedEnding, .revocationRecorded, .expired, .expired, .revocationRecorded, .revocationRecorded, .spent, .expired, .expired, .revocationRecorded, .revocationRecorded, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .local, .spent, .revocationRecorded] := by decide +kernel

example : compare "206" "207" = .lt := by decide +kernel

