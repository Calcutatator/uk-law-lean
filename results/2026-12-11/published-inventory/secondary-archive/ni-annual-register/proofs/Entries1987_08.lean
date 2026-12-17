import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"389", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"39", "Old Rout…", false, []⟩,
  ⟨"390", "Motor Ve…", true, ["- rev. 198…"]⟩,
  ⟨"391", "Social S…", true, ["- rev. 200…"]⟩,
  ⟨"392", "Jonesbor…", false, []⟩,
  ⟨"393", "Rehabili…", false, []⟩,
  ⟨"394", "Industri…", false, []⟩,
  ⟨"395", "Food Pro…", true, ["- rev. 198…"]⟩,
  ⟨"396", "Bookmaki…", false, []⟩,
  ⟨"397", "Gaming (…", true, ["- rev. 198…"]⟩,
  ⟨"398", "Gaming (…", true, ["- rev. 198…"]⟩,
  ⟨"399", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"4", "Prohibit…", true, ["- rev. 200…"]⟩,
  ⟨"40", "Control …", false, ["Art. 2 r…"]⟩,
  ⟨"400", "Compulso…", true, ["- rev. 198…"]⟩,
  ⟨"401", "Interest…", true, ["- rev. 198…"]⟩,
  ⟨"402", "Social S…", false, ["Am. - 19…"]⟩,
  ⟨"403", "Canada G…", false, []⟩,
  ⟨"404", "Social S…", false, []⟩,
  ⟨"405", "Upper Me…", false, []⟩,
  ⟨"406", "Former B…", false, []⟩,
  ⟨"407", "Eggs (Ma…", true, ["- rev. 199…"]⟩,
  ⟨"408", "Cinemato…", true, ["- rev. 199…"]⟩,
  ⟨"409", "Export o…", true, ["- rev. 199…"]⟩,
  ⟨"41", "Salaries…", true, ["- rev. 198…"]⟩,
  ⟨"410", "On-Stree…", false, ["Art. 15 …", "Bye-laws…", "Bye-law …", "Sch. am.…", "Sch. 1 a…", "Sch. 4 a…"]⟩,
  ⟨"411", "Control …", false, ["Art. 2 r…", "Sch. rev…"]⟩,
  ⟨"412", "Supreme …", true, ["- rev. 199…"]⟩,
  ⟨"413", "Social S…", true, ["- rev. 199…"]⟩,
  ⟨"414", "Control …", false, ["Reg. 2 a…", "Reg. 3 a…", "Reg. 8 a…"]⟩,
  ⟨"415", "Welfare …", true, ["- rev. 201…"]⟩,
  ⟨"416", "One-Way …", false, []⟩,
  ⟨"417", "Magistra…", false, []⟩,
  ⟨"418", "Companie…", false, ["Reg. 3 a…"]⟩,
  ⟨"419", "Bankrupt…", false, ["Reg. 3 a…"]⟩,
  ⟨"42", "Register…", false, []⟩,
  ⟨"420", "Students…", true, ["- rev. 198…"]⟩,
  ⟨"421", "Former R…", false, []⟩,
  ⟨"422", "Rainbow …", true, ["- rev. 198…"]⟩,
  ⟨"423", "Eel Fish…", true, ["- rev. 198…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded] := by decide +kernel

example : compare "388" "389" = .lt := by decide +kernel

