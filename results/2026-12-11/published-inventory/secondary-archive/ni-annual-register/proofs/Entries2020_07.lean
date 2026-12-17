import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"351", "Statutor…", false, []⟩,
  ⟨"352", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"353", "Animals …", false, []⟩,
  ⟨"354", "Financia…", false, []⟩,
  ⟨"355", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"356", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"357", "Social S…", false, []⟩,
  ⟨"358", "Health P…", true, ["- rev. 202…"]⟩,
  ⟨"359", "Marketin…", false, []⟩,
  ⟨"36", "Mesothel…", true, ["- rev. 202…"]⟩,
  ⟨"360", "Official…", false, []⟩,
  ⟨"37", "Statutor…", false, ["Reg. 3 r…"]⟩,
  ⟨"38", "Parking …", false, []⟩,
  ⟨"39", "Motorway…", false, []⟩,
  ⟨"4", "Industri…", false, []⟩,
  ⟨"40", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"41", "Social S…", true, ["- rev. 202…"]⟩,
  ⟨"42", "Employme…", false, []⟩,
  ⟨"43", "Whole of…", false, []⟩,
  ⟨"44", "Discreti…", false, []⟩,
  ⟨"45", "Employme…", false, []⟩,
  ⟨"46", "Mental H…", false, []⟩,
  ⟨"47", "Pension …", false, []⟩,
  ⟨"48", "Historic…", false, []⟩,
  ⟨"49", "Occupati…", false, []⟩,
  ⟨"5", "Rates (M…", false, ["- rev. wit…"]⟩,
  ⟨"50", "Historic…", false, []⟩,
  ⟨"51", "Automati…", false, []⟩,
  ⟨"52", "Withdraw…", true, []⟩,
  ⟨"53", "Social S…", false, ["Reg. 3 a…", "Reg. 10 …"]⟩,
  ⟨"54", "Statutor…", false, ["Reg. 2 a…", "Reg. 2 c…"]⟩,
  ⟨"55", "Health P…", false, ["- rev. wit…"]⟩,
  ⟨"56", "Single U…", false, []⟩,
  ⟨"57", "Mental C…", true, ["- rev. 202…"]⟩,
  ⟨"58", "Coronavi…", false, []⟩,
  ⟨"59", "Rates (R…", false, []⟩,
  ⟨"6", "State Pe…", false, []⟩,
  ⟨"60", "Establis…", false, []⟩,
  ⟨"61", "Social S…", false, []⟩,
  ⟨"62", "Social F…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .italicWithoutClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "350" "351" = .lt := by decide +kernel

