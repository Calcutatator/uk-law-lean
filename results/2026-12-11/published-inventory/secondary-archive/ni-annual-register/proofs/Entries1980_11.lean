import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"73", "Local", true, []⟩,
  ⟨"74", "Building…", true, ["- rev. 198…"]⟩,
  ⟨"75", "Chlorofo…", true, ["- rev. 201…"]⟩,
  ⟨"76", "Charges …", true, ["- rev. 199…"]⟩,
  ⟨"77", "College …", true, ["- rev. 198…"]⟩,
  ⟨"78", "Teachers…", true, ["- rev. 198…"]⟩,
  ⟨"79", "Institut…", true, ["- rev. 198…"]⟩,
  ⟨"8", "Linen an…", true, ["- rev. 198…"]⟩,
  ⟨"80", "Eggs (Fe…", true, ["- rev. 198…"]⟩,
  ⟨"81", "Poultry …", true, ["- rev. 198…"]⟩,
  ⟨"82", "General …", true, ["- rev. 198…"]⟩,
  ⟨"83", "Communit…", true, ["- rev. 198…"]⟩,
  ⟨"84", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"85", "One-Way …", false, ["Sch. am.…", "Sch. 2 a…"]⟩,
  ⟨"86", "Building…", true, ["- rev. 199…"]⟩,
  ⟨"87", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"88", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"89", "Social S…", false, []⟩,
  ⟨"9", "Linen an…", true, ["- rev. w.e…"]⟩,
  ⟨"90", "Intestat…", true, ["- rev. 198…"]⟩,
  ⟨"91", "Firemen'…", true, ["- rev. 200…"]⟩,
  ⟨"92", "Seed Pot…", true, ["- rev. 198…"]⟩,
  ⟨"93", "Social S…", true, ["- rev. SI …"]⟩,
  ⟨"94", "Homes In…", false, []⟩,
  ⟨"95", "Local", true, []⟩,
  ⟨"96", "Not prin…", true, []⟩,
  ⟨"97", "Pollutio…", false, []⟩,
  ⟨"98", "Pollutio…", true, ["- rev. 199…"]⟩,
  ⟨"99", "Royal Ul…", false, ["Pt. III …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "72" "73" = .lt := by decide +kernel

