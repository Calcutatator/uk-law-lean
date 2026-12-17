import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Eel Fish…", true, ["- rev. 198…"]⟩,
  ⟨"389", "Remissio…", true, ["- rev. 198…"]⟩,
  ⟨"39", "Pensione…", false, []⟩,
  ⟨"390", "Legal Ad…", true, ["- rev. 198…"]⟩,
  ⟨"391", "Legal Ai…", false, []⟩,
  ⟨"392", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"393", "Fisherie…", true, ["- rev. 198…"]⟩,
  ⟨"394", "Restrict…", false, []⟩,
  ⟨"395", "Local", true, []⟩,
  ⟨"396", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"397", "Traffic …", true, ["- rev. 198…"]⟩,
  ⟨"398", "Rainbow …", true, ["- rev. 198…"]⟩,
  ⟨"399", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"4", "Pensions…", true, ["- rev. 198…"]⟩,
  ⟨"40", "Local", true, []⟩,
  ⟨"400", "Roads (S…", false, ["Am. - 19…", "Sch. am.…", "Sch. rev…"]⟩,
  ⟨"401", "Roads (S…", false, ["Sch. 1 a…", "Sch. 1 r…", "Sch. 2 r…", "Sch. 2 a…"]⟩,
  ⟨"402", "Legal Ai…", true, ["- rev. 198…"]⟩,
  ⟨"403", "Weights …", true, ["- rev. 199…"]⟩,
  ⟨"404", "Fertilis…", false, []⟩,
  ⟨"405", "Social S…", false, []⟩,
  ⟨"406", "Social S…", false, []⟩,
  ⟨"407", "Payments…", true, ["- spent"]⟩,
  ⟨"408", "Payments…", true, ["- spent"]⟩,
  ⟨"409", "Magistra…", true, ["- rev. 198…"]⟩,
  ⟨"41", "Registra…", true, ["- rev. 198…"]⟩,
  ⟨"410", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"411", "Linen an…", true, ["- rev. 198…"]⟩,
  ⟨"412", "County C…", true, ["- rev. 198…"]⟩,
  ⟨"413", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"414", "Heavy Go…", true, ["- rev. 198…"]⟩,
  ⟨"415", "Suppleme…", false, ["Am. - 19…"]⟩,
  ⟨"416", "Suppleme…", true, ["- rev. 198…"]⟩,
  ⟨"417", "Suppleme…", false, ["Am. - 19…", "Reg. 3 a…", "Reg. 3A …", "Regs. 6,…", "Reg. 7 a…", "Regs. 12…"]⟩,
  ⟨"418", "Welfare …", true, ["- rev. 198…"]⟩,
  ⟨"419", "Social S…", false, []⟩,
  ⟨"42", "Laundry …", true, ["- rev. w.e…"]⟩,
  ⟨"420", "Gas (Met…", false, ["Am. - 19…"]⟩,
  ⟨"421", "Gas (Met…", false, []⟩,
  ⟨"422", "Suppleme…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .local, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

