import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Road Hau…", true, ["- rev. 198…"]⟩,
  ⟨"244", "Local", true, []⟩,
  ⟨"245", "Rent (19…", false, []⟩,
  ⟨"246", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"247", "Sheep Sc…", false, []⟩,
  ⟨"248", "Compulso…", true, ["- rev. 197…"]⟩,
  ⟨"249", "Interest…", true, ["- rev. 197…"]⟩,
  ⟨"25", "Local", true, []⟩,
  ⟨"250", "Paper Bo…", true, ["- rev. 197…"]⟩,
  ⟨"251", "Child Be…", true, ["- rev. 197…"]⟩,
  ⟨"252", "Option M…", false, []⟩,
  ⟨"253", "Rent Boo…", true, ["- rev. 198…"]⟩,
  ⟨"254", "Shirtmak…", true, ["- rev. 198…"]⟩,
  ⟨"255", "Pig Prod…", true, ["- rev. 197…"]⟩,
  ⟨"256", "9% Ulste…", false, []⟩,
  ⟨"257", "9% Ulste…", false, []⟩,
  ⟨"258", "No Detai…", true, []⟩,
  ⟨"259", "Rent Ass…", true, ["- rev. 200…"]⟩,
  ⟨"26", "Local", true, []⟩,
  ⟨"260", "Rent (Fo…", true, ["- rev. 198…"]⟩,
  ⟨"261", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"262", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"263", "Boot and…", true, ["- rev. 198…"]⟩,
  ⟨"264", "Shirtmak…", true, ["- rev. 198…"]⟩,
  ⟨"265", "Rent All…", false, []⟩,
  ⟨"266", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"267", "Housing …", false, ["- rev. wit…"]⟩,
  ⟨"268", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"269", "Pensions…", false, ["Sch. 1 a…"]⟩,
  ⟨"27", "Industri…", false, []⟩,
  ⟨"270", "Pensions…", false, []⟩,
  ⟨"271", "Adoption…", false, []⟩,
  ⟨"272", "Statisti…", false, []⟩,
  ⟨"273", "Off-Stre…", true, ["- spent"]⟩,
  ⟨"274", "Readymad…", true, ["- rev. 198…"]⟩,
  ⟨"275", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"276", "Matrimon…", false, []⟩,
  ⟨"277", "Herring …", true, ["- rev. 197…"]⟩,
  ⟨"278", "Local", true, []⟩,
  ⟨"279", "Ulster P…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .local, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

