import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"73", "Employme…", true, ["- rev. 202…"]⟩,
  ⟨"74", "Business…", true, ["- rev. 202…"]⟩,
  ⟨"75", "Corporat…", false, []⟩,
  ⟨"76", "Withdraw…", true, []⟩,
  ⟨"77", "Parking …", true, ["- rev. 202…"]⟩,
  ⟨"78", "Parking …", false, []⟩,
  ⟨"79", "Parking …", false, []⟩,
  ⟨"8", "Mental H…", false, []⟩,
  ⟨"80", "Road Rac…", true, []⟩,
  ⟨"81", "Licensin…", false, []⟩,
  ⟨"82", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"83", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"84", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"85", "Educatio…", false, []⟩,
  ⟨"86", "Financia…", false, []⟩,
  ⟨"87", "Financia…", false, []⟩,
  ⟨"88", "Financia…", false, []⟩,
  ⟨"89", "Financia…", false, []⟩,
  ⟨"9", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"90", "Financia…", false, []⟩,
  ⟨"91", "Health P…", true, ["- rev 2021…"]⟩,
  ⟨"92", "Pensions…", false, []⟩,
  ⟨"93", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"94", "Financia…", false, []⟩,
  ⟨"95", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"96", "Health P…", false, []⟩,
  ⟨"97", "Health P…", false, []⟩,
  ⟨"98", "Coronavi…", false, []⟩,
  ⟨"99", "Health P…", true, ["- rev. 202…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "72" "73" = .lt := by decide +kernel

