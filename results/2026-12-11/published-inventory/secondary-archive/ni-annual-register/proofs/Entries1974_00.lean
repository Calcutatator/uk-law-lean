import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Electric…", true, ["- rev. 197…"]⟩,
  ⟨"10", "Family I…", true, ["- expired"]⟩,
  ⟨"100", "Medicine…", false, ["- rev with…"]⟩,
  ⟨"101", "Seed Pot…", true, ["- spent"]⟩,
  ⟨"102", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"103", "Road Tra…", true, ["- spent"]⟩,
  ⟨"104", "Nursery …", true, ["- rev. 198…"]⟩,
  ⟨"105", "Primary …", true, ["- rev. 198…"]⟩,
  ⟨"106", "Independ…", false, []⟩,
  ⟨"107", "Secondar…", true, ["- rev. 198…"]⟩,
  ⟨"108", "Further …", true, ["- rev. 199…"]⟩,
  ⟨"109", "Motor Ca…", true, ["- rev. 199…"]⟩,
  ⟨"11", "Payment …", true, ["- rev. 198…"]⟩,
  ⟨"110", "County C…", false, []⟩,
  ⟨"111", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"112", "Magistra…", true, ["- rev. 197…"]⟩,
  ⟨"113", "Legal Ad…", false, []⟩,
  ⟨"114", "Roads (T…", true, ["- spent"]⟩,
  ⟨"115", "Coroners…", false, ["Am.- 197…"]⟩,
  ⟨"116", "National…", true, ["- spent"]⟩,
  ⟨"117", "Shirtmak…", true, ["- rev. 197…"]⟩,
  ⟨"118", "Readymad…", true, ["- rev. 197…"]⟩,
  ⟨"119", "Health a…", true, ["- rev. 197…"]⟩,
  ⟨"12", "Waste Fo…", true, ["- rev. 200…"]⟩,
  ⟨"120", "Industri…", false, []⟩,
  ⟨"121", "Industri…", false, []⟩,
  ⟨"122", "Industri…", false, []⟩,
  ⟨"123", "Industri…", false, []⟩,
  ⟨"124", "Industri…", false, []⟩,
  ⟨"125", "Industri…", false, []⟩,
  ⟨"126", "Legal Ai…", false, []⟩,
  ⟨"127", "Legal Ai…", false, []⟩,
  ⟨"128", "Milk (Am…", true, ["- rev. 198…"]⟩,
  ⟨"129", "Housing …", false, []⟩,
  ⟨"13", "Foyle Ar…", true, ["- rev. 197…"]⟩,
  ⟨"130", "Housing …", false, []⟩,
  ⟨"131", "Housing …", false, []⟩,
  ⟨"132", "Housing …", false, []⟩,
  ⟨"133", "Housing …", false, []⟩,
  ⟨"134", "Institut…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .expired, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .spent, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

