import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"388", "Jobseeke…", false, []⟩,
  ⟨"389", "One-Way …", false, []⟩,
  ⟨"39", "Sweetene…", true, ["- rev. 200…"]⟩,
  ⟨"390", "Cycle Tr…", false, []⟩,
  ⟨"391", "Child Su…", false, []⟩,
  ⟨"392", "Social S…", false, []⟩,
  ⟨"393", "Teachers…", true, ["- rev. 201…"]⟩,
  ⟨"394", "Londonde…", false, []⟩,
  ⟨"395", "River Ba…", false, []⟩,
  ⟨"396", "Airports…", false, []⟩,
  ⟨"397", "Pharmace…", false, ["Reg. 4 r…"]⟩,
  ⟨"398", "On-Stree…", false, []⟩,
  ⟨"399", "Off-Stre…", false, []⟩,
  ⟨"4", "Loading …", false, []⟩,
  ⟨"40", "Belfast …", false, []⟩,
  ⟨"400", "Compulso…", false, []⟩,
  ⟨"401", "Compulsa…", false, []⟩,
  ⟨"402", "Route B8…", false, []⟩,
  ⟨"403", "Tax Cred…", false, ["Reg. 1 a…", "Reg. 5 a…", "Reg. 6 a…", "Reg. 9 a…", "Reg. 12 …", "Reg. 16 …", "Reg. 17 …", "Reg. 18 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 26A…", "Reg. 27 …"]⟩,
  ⟨"404", "Forest R…", false, ["Pt. 6 am…", "Reg. 2 a…", "Reg. 4 a…", "Reg. 7 a…", "Reg. 14 …", "Reg. 17 …", "Reg. 18 …", "Reg. 19 …", "Reg. 21 …", "Reg. 22 …", "Reg. 23 …", "Reg. 24 …", "Reg. 25 …", "Reg. 26 …", "Reg. 27 …", "Reg. 33 …", "Sch. 6 a…", "Sch. 7 a…", "Sch. 8 a…", "Sch. 9 a…", "Sch. 10.…", "Sch. 13 …", "Sch. 13.…"]⟩,
  ⟨"405", "Justice …", false, ["Reg. 73F…"]⟩,
  ⟨"406", "Social S…", false, []⟩,
  ⟨"407", "Seeds (F…", false, ["- rev. wit…"]⟩,
  ⟨"408", "Social S…", false, []⟩,
  ⟨"409", "Rates (M…", true, ["- rev. 200…"]⟩,
  ⟨"41", "Londonde…", false, []⟩,
  ⟨"410", "Occupati…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 r…", "Regs. 2,…", "Reg. 4 r…"]⟩,
  ⟨"411", "Medicine…", false, []⟩,
  ⟨"412", "County C…", false, []⟩,
  ⟨"413", "Medicine…", false, []⟩,
  ⟨"414", "Justice …", false, []⟩,
  ⟨"42", "Warrenpo…", false, []⟩,
  ⟨"43", "Nurses, …", false, []⟩,
  ⟨"44", "Foot-and…", true, ["- rev. 200…"]⟩,
  ⟨"45", "Adoption…", false, []⟩,
  ⟨"46", "Travelli…", true, ["- rev. 200…"]⟩,
  ⟨"47", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"48", "Goods Ve…", true, ["- rev. 200…"]⟩,
  ⟨"49", "Public S…", true, ["- rev. 200…"]⟩,
  ⟨"5", "Health a…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding] := by decide +kernel

example : compare "387" "388" = .lt := by decide +kernel

