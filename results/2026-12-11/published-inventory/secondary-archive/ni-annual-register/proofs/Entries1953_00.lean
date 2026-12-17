import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"1", "Local", true, []⟩,
  ⟨"10", "Primary …", true, ["- rev. 196…"]⟩,
  ⟨"100", "Diseases…", true, ["- spent"]⟩,
  ⟨"101", "Packing …", true, ["- rev. 199…"]⟩,
  ⟨"102", "Conveyan…", true, ["- rev. 200…"]⟩,
  ⟨"103", "Welfare …", true, ["- rev. 195…"]⟩,
  ⟨"104", "General …", true, ["- rev. 195…"]⟩,
  ⟨"105", "Linen an…", true, ["- rev. 195…"]⟩,
  ⟨"106", "Flax (Te…", true, ["- rev. 195…"]⟩,
  ⟨"107", "Family A…", true, ["- rev. 196…"]⟩,
  ⟨"108", "National…", true, ["- rev. 197…"]⟩,
  ⟨"109", "Importat…", true, ["- rev. 195…"]⟩,
  ⟨"11", "Importat…", true, ["- rev. 196…"]⟩,
  ⟨"110", "National…", true, ["- spent"]⟩,
  ⟨"111", "Great No…", true, ["- spent"]⟩,
  ⟨"112", "Juries P…", true, ["- rev. 195…"]⟩,
  ⟨"113", "Local", true, []⟩,
  ⟨"114", "Local", true, []⟩,
  ⟨"115", "Agricult…", true, ["- spent"]⟩,
  ⟨"116", "Transpor…", true, ["- spent"]⟩,
  ⟨"117", "Not prin…", true, []⟩,
  ⟨"118", "Transpor…", true, ["- spent"]⟩,
  ⟨"119", "Bacon In…", true, ["- expired"]⟩,
  ⟨"12", "Nursery …", true, ["- rev. 197…"]⟩,
  ⟨"120", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"121", "National…", true, ["- spent"]⟩,
  ⟨"122", "Marketin…", true, ["- rev. 195…"]⟩,
  ⟨"123", "National…", true, ["- spent"]⟩,
  ⟨"124", "Tobacco …", true, ["- spent"]⟩,
  ⟨"125", "Cinemato…", true, ["- rev. 196…"]⟩,
  ⟨"126", "Electora…", true, ["- rev. 196…"]⟩,
  ⟨"127", "Aid to I…", false, ["- rev. wit…"]⟩,
  ⟨"128", "Agricult…", true, ["- expired"]⟩,
  ⟨"129", "Magazine…", true, ["- rev. 200…"]⟩,
  ⟨"13", "Handicap…", true, ["- rev. 195…"]⟩,
  ⟨"130", "Stores f…", true, ["- rev. 200…"]⟩,
  ⟨"131", "National…", true, ["- spent"]⟩,
  ⟨"132", "National…", true, ["- spent"]⟩,
  ⟨"133", "Agricult…", true, ["- spent"]⟩,
  ⟨"134", "Rate of …", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .revocationRecorded, .local, .local, .spent, .spent, .italicWithoutClassifiedEnding, .spent, .expired, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .expired, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .spent, .spent, .revocationRecorded] := by decide +kernel

