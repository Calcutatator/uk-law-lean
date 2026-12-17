import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"315", "Housing …", false, []⟩,
  ⟨"316", "Friendly…", false, []⟩,
  ⟨"317", "Industri…", true, ["- rev. SI …"]⟩,
  ⟨"318", "Child-Mi…", true, ["- rev. 199…"]⟩,
  ⟨"319", "Teachers…", false, []⟩,
  ⟨"32", "Explosiv…", true, ["- rev. 201…"]⟩,
  ⟨"320", "Cattle (…", true, ["- rev. 197…"]⟩,
  ⟨"321", "Police C…", true, ["- rev. 198…"]⟩,
  ⟨"322", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"323", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"324", "Maintena…", true, ["- rev. 197…"]⟩,
  ⟨"325", "Peripate…", true, ["- rev. 198…"]⟩,
  ⟨"326", "County C…", false, []⟩,
  ⟨"327", "Health S…", false, ["Am.- 197…", "Regs. 19…"]⟩,
  ⟨"328", "Youth Em…", true, ["- spent"]⟩,
  ⟨"329", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"33", "National…", true, ["- spent"]⟩,
  ⟨"330", "Cattle H…", false, []⟩,
  ⟨"331", "Sheep He…", false, []⟩,
  ⟨"332", "Local", true, []⟩,
  ⟨"333", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"334", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"335", "Police (…", true, ["- rev. 199…"]⟩,
  ⟨"336", "Summary …", false, []⟩,
  ⟨"337", "Medicine…", true, ["- rev. 197…"]⟩,
  ⟨"34", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"35", "Local Go…", true, ["- rev. 197…"]⟩,
  ⟨"36", "Wild Bir…", true, ["- expired."]⟩,
  ⟨"37", "Electric…", true, ["- spent"]⟩,
  ⟨"38", "Planning…", true, ["- rev. 199…"]⟩,
  ⟨"39", "Rates (A…", true, ["- rev. 200…"]⟩,
  ⟨"4", "Shirtmak…", true, ["- rev. 198…"]⟩,
  ⟨"40", "Smoke Co…", false, ["- rev. wit…"]⟩,
  ⟨"41", "Local", true, []⟩,
  ⟨"42", "Local", true, []⟩,
  ⟨"43", "Controll…", false, []⟩,
  ⟨"44", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"45", "Angling …", true, ["- rev. 197…"]⟩,
  ⟨"46", "Electric…", true, ["- spent"]⟩,
  ⟨"47", "Domestic…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .spent] := by decide +kernel

example : compare "314" "315" = .lt := by decide +kernel

