import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"56", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"57", "Councill…", true, ["- rev. 197…"]⟩,
  ⟨"58", "Animals …", true, ["- rev. 197…"]⟩,
  ⟨"59", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"6", "Misuse o…", true, ["- rev. 197…"]⟩,
  ⟨"60", "Price Ma…", true, ["- rev. 199…"]⟩,
  ⟨"61", "Local", true, []⟩,
  ⟨"62", "Medicine…", true, ["- rev. 198…"]⟩,
  ⟨"63", "Medicine…", false, []⟩,
  ⟨"64", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"65", "No Detai…", true, []⟩,
  ⟨"66", "Recordin…", true, ["- rev. 198…"]⟩,
  ⟨"67", "Beef Her…", false, []⟩,
  ⟨"68", "Sheep He…", false, []⟩,
  ⟨"69", "Linen an…", true, ["- rev. 197…"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Restrict…", true, ["- rev. 198…"]⟩,
  ⟨"71", "Governme…", true, ["- rev. 198…"]⟩,
  ⟨"72", "Criminal…", false, ["Sch. sub…"]⟩,
  ⟨"73", "Royal Ul…", true, ["- rev. 198…"]⟩,
  ⟨"74", "Contract…", true, ["- rev. 198…"]⟩,
  ⟨"75", "New West…", false, []⟩,
  ⟨"76", "Motor Ca…", true, ["- rev. 199…"]⟩,
  ⟨"77", "Social S…", false, ["Am. - 19…", "Reg. 2 r…"]⟩,
  ⟨"78", "Social S…", false, ["Mod. - 1…", "Regs. 2,…"]⟩,
  ⟨"79", "Sugar Co…", true, ["- rev. 198…"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Public S…", true, ["- rev. 198…"]⟩,
  ⟨"81", "Social S…", false, []⟩,
  ⟨"82", "Local", true, []⟩,
  ⟨"83", "Option M…", true, ["- rev. 197…"]⟩,
  ⟨"84", "Option M…", false, []⟩,
  ⟨"85", "Option M…", false, []⟩,
  ⟨"86", "Social S…", false, []⟩,
  ⟨"87", "Social S…", true, ["- rev. 197…"]⟩,
  ⟨"88", "Catering…", true, ["- rev. 198…"]⟩,
  ⟨"89", "Baking W…", true, ["- rev. 198…"]⟩,
  ⟨"9", "Local Go…", true, ["- rev. 198…"]⟩,
  ⟨"90", "Social S…", false, ["Am. - 19…", "Reg. 4 r…", "Reg. 6 r…"]⟩,
  ⟨"91", "Social S…", true, ["- rev. 197…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .local, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "55" "56" = .lt := by decide +kernel

