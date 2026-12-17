import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"62", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"63", "Industri…", false, ["- rev. wit…"]⟩,
  ⟨"64", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"65", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"66", "Friendly…", true, ["- rev. 198…"]⟩,
  ⟨"67", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"68", "Local", true, []⟩,
  ⟨"69", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"7", "Local", true, []⟩,
  ⟨"70", "Bankrupt…", false, []⟩,
  ⟨"71", "Companie…", false, []⟩,
  ⟨"72", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"73", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"74", "Dressmak…", false, ["Sch. 1 -…", "Sch. 2 -…"]⟩,
  ⟨"75", "Dressmak…", true, ["- rev. by …"]⟩,
  ⟨"76", "Fixed Pe…", true, ["- rev. 198…"]⟩,
  ⟨"77", "Local", true, []⟩,
  ⟨"78", "Motor Ha…", true, ["- rev. 198…"]⟩,
  ⟨"79", "Plant Pe…", true, ["- rev. 198…"]⟩,
  ⟨"8", "Local", true, []⟩,
  ⟨"80", "Fertilis…", false, []⟩,
  ⟨"81", "Building…", true, ["- rev. 199…"]⟩,
  ⟨"82", "Social S…", false, []⟩,
  ⟨"83", "Housing …", true, ["- rev. SI …"]⟩,
  ⟨"84", "Seed Pot…", true, ["- rev. 198…"]⟩,
  ⟨"85", "Not prin…", true, []⟩,
  ⟨"86", "On-Stree…", true, ["- spent"]⟩,
  ⟨"87", "Local", true, []⟩,
  ⟨"88", "Ulster S…", false, []⟩,
  ⟨"89", "Ulster S…", false, []⟩,
  ⟨"9", "Housing …", false, []⟩,
  ⟨"90", "Sea-Fish…", false, []⟩,
  ⟨"91", "Industri…", true, ["- rev. 198…"]⟩,
  ⟨"92", "Ulster S…", true, ["- rev. 198…"]⟩,
  ⟨"93", "Control …", false, []⟩,
  ⟨"94", "Control …", false, []⟩,
  ⟨"95", "Control …", false, []⟩,
  ⟨"96", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"97", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"98", "Lobsters…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .local, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .local, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "61" "62" = .lt := by decide +kernel

