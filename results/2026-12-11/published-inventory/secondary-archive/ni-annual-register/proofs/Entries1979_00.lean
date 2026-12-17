import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Emergenc…", false, []⟩,
  ⟨"10", "Not prin…", true, []⟩,
  ⟨"100", "Poultry …", true, ["- rev. 197…"]⟩,
  ⟨"101", "Eggs (Fe…", true, ["- rev. 197…"]⟩,
  ⟨"102", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"103", "Clerks o…", false, ["Am. - SI…"]⟩,
  ⟨"104", "Juvenile…", false, ["Reg. 3 s…", "Reg. 3 r…", "Reg. 6 a…"]⟩,
  ⟨"105", "Court Fu…", false, ["Rule 2 a…", "Rule 6 a…", "Rule 18 …", "Rule 28 …", "Rules 29…", "Rule 31 …", "Rule 32 …", "Rule 32A…", "Rules 33…", "Rule 38 …", "Rule 41 …", "Rule 43 …", "Rule 50 …", "Rule 54 …", "Form 3 r…", "Form 5 a…", "Form 6 r…", "Form 8 r…", "Form 9 i…"]⟩,
  ⟨"106", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"107", "County C…", false, []⟩,
  ⟨"108", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"109", "County C…", false, []⟩,
  ⟨"11", "Not prin…", true, []⟩,
  ⟨"110", "County C…", false, []⟩,
  ⟨"111", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"112", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"113", "County C…", false, []⟩,
  ⟨"114", "County C…", false, []⟩,
  ⟨"115", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"116", "County C…", true, ["- rev. 197…"]⟩,
  ⟨"117", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"118", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"119", "Judgment…", false, []⟩,
  ⟨"12", "Exported…", false, []⟩,
  ⟨"120", "House-Bu…", false, []⟩,
  ⟨"121", "Communit…", true, ["- rev. 198…"]⟩,
  ⟨"122", "Under-sh…", true, ["- rev. 198…"]⟩,
  ⟨"123", "Local", true, []⟩,
  ⟨"124", "Local", true, []⟩,
  ⟨"125", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"126", "Brucello…", true, ["- rev. 200…"]⟩,
  ⟨"127", "Milk Aid…", true, ["- rev. 198…"]⟩,
  ⟨"128", "Chaff-Cu…", false, []⟩,
  ⟨"129", "Agricult…", false, []⟩,
  ⟨"13", "Movement…", true, ["- spent"]⟩,
  ⟨"130", "Agricult…", true, ["- rev. 199…"]⟩,
  ⟨"131", "Social S…", false, []⟩,
  ⟨"132", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"133", "Magistra…", false, ["- rev. wit…"]⟩,
  ⟨"134", "Magistra…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

