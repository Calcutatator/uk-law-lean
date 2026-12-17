import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"280", "Marketin…", true, ["- rev. 197…"]⟩,
  ⟨"281", "Sausage …", true, ["- rev. 198…"]⟩,
  ⟨"282", "Canned M…", true, ["- rev. 198…"]⟩,
  ⟨"283", "Local", true, []⟩,
  ⟨"284", "Colleges…", true, ["- rev. 199…"]⟩,
  ⟨"29", "Foot and…", true, ["- rev. 200…"]⟩,
  ⟨"3", "Margarin…", true, ["- rev. 199…"]⟩,
  ⟨"30", "Local", true, []⟩,
  ⟨"31", "General …", true, ["- rev. 196…"]⟩,
  ⟨"32", "Advisory…", true, ["- spent"]⟩,
  ⟨"33", "Cucumber…", true, ["- rev. 197…"]⟩,
  ⟨"34", "Foot and…", true, ["- rev. 200…"]⟩,
  ⟨"35", "Suppleme…", true, ["- spent"]⟩,
  ⟨"36", "Fresh Ho…", true, ["- rev. 197…"]⟩,
  ⟨"37", "Road Veh…", true, ["- rev. 197…"]⟩,
  ⟨"38", "Importat…", true, ["- rev. 197…"]⟩,
  ⟨"39", "Milk and…", true, ["- rev. 196…"]⟩,
  ⟨"4", "Coffee a…", true, ["- rev. 197…"]⟩,
  ⟨"40", "Superann…", false, []⟩,
  ⟨"41", "Institut…", true, ["- rev. 196…"]⟩,
  ⟨"42", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"43", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"44", "Motor Ve…", true, ["- rev. 197…"]⟩,
  ⟨"45", "Road Tra…", false, []⟩,
  ⟨"46", "Wild Bir…", false, []⟩,
  ⟨"47", "Boot and…", true, ["- rev. 196…"]⟩,
  ⟨"48", "Local", true, []⟩,
  ⟨"49", "Dressmak…", true, ["- rev. 197…"]⟩,
  ⟨"5", "College …", true, ["- rev. 197…"]⟩,
  ⟨"50", "6% Ulste…", false, ["- rev. wit…"]⟩,
  ⟨"51", "Hat, Cap…", true, ["- spent"]⟩,
  ⟨"52", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"53", "Public H…", false, []⟩,
  ⟨"54", "Local", true, []⟩,
  ⟨"55", "Ulster S…", false, ["- rev. by …"]⟩,
  ⟨"56", "Industri…", true, ["- spent"]⟩,
  ⟨"57", "Sugar Co…", true, ["- rev. 196…"]⟩,
  ⟨"58", "Sugar Co…", true, ["- rev. 197…"]⟩,
  ⟨"59", "Registra…", true, ["- rev. 201…"]⟩,
  ⟨"6", "Game Pre…", true, ["- expired"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired] := by decide +kernel

example : compare "28" "280" = .lt := by decide +kernel

