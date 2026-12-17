import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Social S…", false, []⟩,
  ⟨"389", "Social F…", false, []⟩,
  ⟨"39", "Motor Ve…", false, []⟩,
  ⟨"390", "Waste In…", true, ["- rev. 201…"]⟩,
  ⟨"391", "Edenderr…", false, []⟩,
  ⟨"392", "Milewate…", false, []⟩,
  ⟨"393", "Welfare …", true, ["- rev. 200…"]⟩,
  ⟨"394", "Pre-Sent…", false, []⟩,
  ⟨"395", "Air Rout…", false, []⟩,
  ⟨"396", "Social S…", false, []⟩,
  ⟨"397", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"398", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"399", "Police S…", false, []⟩,
  ⟨"4", "Companie…", false, []⟩,
  ⟨"40", "Public S…", false, []⟩,
  ⟨"400", "Commissi…", false, []⟩,
  ⟨"401", "Diseases…", false, []⟩,
  ⟨"402", "Allocati…", false, ["- rev. wit…"]⟩,
  ⟨"403", "Homeless…", false, ["- rev. wit…"]⟩,
  ⟨"404", "Controll…", false, []⟩,
  ⟨"405", "Social S…", false, ["Appl. Wi…", "Reg. 1 a…", "Reg. 1 r…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 4 a…", "Reg. 6 a…", "Reg. 6 s…", "Reg. 10 …", "Reg. 11 …"]⟩,
  ⟨"406", "Food (St…", false, []⟩,
  ⟨"407", "Roads (S…", false, ["Art. 2 r…", "Sch. 2 a…"]⟩,
  ⟨"408", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"409", "Injuncti…", false, []⟩,
  ⟨"41", "Planning…", true, ["- rev. 200…"]⟩,
  ⟨"410", "Introduc…", false, []⟩,
  ⟨"411", "Secure T…", true, ["- rev. 201…"]⟩,
  ⟨"412", "Social S…", false, ["Reg. 3 r…"]⟩,
  ⟨"413", "Income S…", false, []⟩,
  ⟨"414", "Laganvie…", false, []⟩,
  ⟨"415", "Notifica…", true, ["- rev. 201…"]⟩,
  ⟨"416", "Justice …", false, []⟩,
  ⟨"417", "Social S…", false, ["Regs. 3,…"]⟩,
  ⟨"418", "Housing …", false, ["Reg. 1 a…", "Regs. 2 …", "Reg. 4 a…"]⟩,
  ⟨"419", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"42", "Seeds (M…", false, ["- rev. wit…"]⟩,
  ⟨"420", "Misuse o…", false, []⟩,
  ⟨"421", "State Pe…", false, ["Reg. 2 r…", "Reg. 4 r…"]⟩,
  ⟨"422", "Measurin…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

