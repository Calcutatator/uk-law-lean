import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Occupati…", false, []⟩,
  ⟨"389", "Agricult…", true, ["- rev. 202…"]⟩,
  ⟨"39", "Travelli…", false, []⟩,
  ⟨"390", "Trunk Ro…", false, []⟩,
  ⟨"391", "Travelli…", false, []⟩,
  ⟨"392", "Roads (S…", false, []⟩,
  ⟨"393", "Portmore…", false, []⟩,
  ⟨"394", "European…", false, ["- rev. wit…"]⟩,
  ⟨"395", "General …", false, []⟩,
  ⟨"396", "Librarie…", false, []⟩,
  ⟨"397", "Salaries…", true, ["- rev. 200…"]⟩,
  ⟨"398", "Parking …", true, ["- rev. 201…"]⟩,
  ⟨"399", "Child Ma…", false, []⟩,
  ⟨"4", "Loading …", false, []⟩,
  ⟨"40", "Street W…", false, []⟩,
  ⟨"400", "Tullygra…", false, []⟩,
  ⟨"401", "Rules of…", false, []⟩,
  ⟨"402", "Child Su…", false, []⟩,
  ⟨"403", "Child Su…", false, ["Reg. 2 a…", "Reg. 2A …", "Reg. 4 a…", "Reg. 7 a…", "Reg. 9A …", "Reg. 13 …", "Reg. 14 …", "Reg. 14A…", "Reg. 15 …", "Sch. ren…", "Sch. 2 i…"]⟩,
  ⟨"404", "Child Su…", false, ["Regs. 2 …", "Reg. 4 r…", "Regs. 5 …", "Reg. 8 r…"]⟩,
  ⟨"405", "Infant F…", false, ["Reg. 3 r…"]⟩,
  ⟨"406", "Social S…", false, ["Reg. 2 r…", "Reg. 3 r…", "Reg. 70 …", "Reg. 131…", "Reg. 132…", "Sch. 9 a…"]⟩,
  ⟨"407", "Game Pre…", false, []⟩,
  ⟨"408", "Police a…", false, []⟩,
  ⟨"409", "Child Su…", false, ["Reg. 2 r…", "Reg. 3 r…", "Regs. 4 …"]⟩,
  ⟨"41", "Miscella…", true, ["- rev. 200…"]⟩,
  ⟨"410", "Social S…", false, ["Reg. 4 r…"]⟩,
  ⟨"411", "Social F…", true, ["- rev. 201…"]⟩,
  ⟨"412", "Employme…", false, []⟩,
  ⟨"413", "Employme…", false, ["Reg. 3 r…"]⟩,
  ⟨"414", "Traffic …", false, []⟩,
  ⟨"415", "Smoke Co…", true, ["- rev. 201…"]⟩,
  ⟨"416", "Fixed-te…", false, []⟩,
  ⟨"417", "Social S…", false, ["Reg. 2 r…"]⟩,
  ⟨"418", "Motor Ve…", false, []⟩,
  ⟨"419", "Child Ma…", false, []⟩,
  ⟨"42", "Condense…", true, ["- rev. 201…"]⟩,
  ⟨"420", "Ballybol…", false, []⟩,
  ⟨"421", "Donegall…", false, []⟩,
  ⟨"422", "Equipmen…", true, ["- rev. 201…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

