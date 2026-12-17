import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"243", "Local", true, []⟩,
  ⟨"244", "Milk and…", false, []⟩,
  ⟨"245", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"246", "Local", true, []⟩,
  ⟨"247", "Local", true, []⟩,
  ⟨"248", "Local", true, []⟩,
  ⟨"249", "Local", true, []⟩,
  ⟨"25", "Shirtmak…", true, ["- rev. w.e…"]⟩,
  ⟨"250", "Game Bir…", true, ["- expired"]⟩,
  ⟨"251", "Eggs (Fe…", true, ["- spent"]⟩,
  ⟨"252", "Poultry …", false, []⟩,
  ⟨"253", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"254", "Maintena…", true, ["- rev. 198…"]⟩,
  ⟨"255", "Rules of…", true, ["- rev. 198…"]⟩,
  ⟨"256", "Herring …", false, ["Am. - 19…"]⟩,
  ⟨"257", "Blood Te…", false, []⟩,
  ⟨"258", "Social S…", true, ["- spent"]⟩,
  ⟨"259", "Cysticer…", true, ["- spent"]⟩,
  ⟨"26", "Baking W…", true, ["- rev. Bak…"]⟩,
  ⟨"260", "Family I…", false, []⟩,
  ⟨"261", "Child Be…", false, ["Reg. 5 r…"]⟩,
  ⟨"262", "Motor Ve…", true, ["- rev. 199…"]⟩,
  ⟨"263", "Price Ma…", true, ["- rev. 198…"]⟩,
  ⟨"264", "Supreme …", false, ["- rev. wit…"]⟩,
  ⟨"265", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"266", "Local", true, []⟩,
  ⟨"267", "Social S…", true, ["- rev. 198…"]⟩,
  ⟨"268", "Health a…", false, ["Regs. 2,…", "Reg. 5 r…"]⟩,
  ⟨"269", "Employer…", false, []⟩,
  ⟨"27", "Baking W…", true, ["- rev. w.e…"]⟩,
  ⟨"270", "Ulster S…", false, []⟩,
  ⟨"271", "Social S…", false, []⟩,
  ⟨"272", "Weight R…", true, ["- rev. 199…"]⟩,
  ⟨"273", "Local", true, []⟩,
  ⟨"274", "Local", true, []⟩,
  ⟨"275", "Family I…", true, ["- rev. 198…"]⟩,
  ⟨"276", "Local Bo…", true, ["- spent"]⟩,
  ⟨"277", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"278", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"279", "Social S…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .noClassifiedEnding, .revocationRecorded, .local, .local, .local, .local, .revocationRecorded, .expired, .spent, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .local, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "242" "243" = .lt := by decide +kernel

