import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"531", "Civil Pa…", false, []⟩,
  ⟨"532", "Civil Pa…", false, []⟩,
  ⟨"533", "Health a…", false, []⟩,
  ⟨"534", "Health a…", false, []⟩,
  ⟨"535", "Sheep an…", false, ["- rev. wit…"]⟩,
  ⟨"536", "Civil Pa…", false, ["Sch. 1 r…", "Sch. 2 r…", "Sch. 3 r…", "Sch. 4 r…"]⟩,
  ⟨"537", "Railways…", true, ["- rev. 201…"]⟩,
  ⟨"538", "Contamin…", true, ["- rev. 200…"]⟩,
  ⟨"539", "Social S…", false, ["Reg. 5 r…"]⟩,
  ⟨"54", "Police (…", false, []⟩,
  ⟨"540", "Financia…", false, []⟩,
  ⟨"541", "Social S…", false, []⟩,
  ⟨"542", "Civil Pa…", false, []⟩,
  ⟨"543", "Pensions…", false, []⟩,
  ⟨"544", "Social S…", false, ["Sch. 2 a…"]⟩,
  ⟨"545", "Feeding …", true, ["- rev. 201…"]⟩,
  ⟨"546", "Feed (Hy…", true, ["- rev. 201…"]⟩,
  ⟨"547", "Police S…", false, ["Reg. 3 a…", "Reg. 4 a…", "Reg. 7 a…", "Reg. 10 …", "Reg. 19A…", "Reg. 21 …", "Reg. 23 …"]⟩,
  ⟨"548", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"549", "Meat (Of…", true, ["- rev. 200…"]⟩,
  ⟨"55", "Pension …", false, ["Reg. 1 a…", "Reg. 2 r…", "Reg. 2 a…", "Reg. 2A …", "Reg. 3 a…", "Reg. 8 a…", "Reg. 10 …"]⟩,
  ⟨"550", "Income-r…", false, ["Reg. 3 r…"]⟩,
  ⟨"551", "Provisio…", true, ["- rev. 201…"]⟩,
  ⟨"552", "Non-Dome…", true, ["- rev. 200…"]⟩,
  ⟨"553", "Rates (A…", true, ["- rev. 200…"]⟩,
  ⟨"554", "Products…", true, ["- rev. 200…"]⟩,
  ⟨"555", "Loading …", false, []⟩,
  ⟨"556", "Meat (Ex…", true, ["- rev. 201…"]⟩,
  ⟨"557", "Medicine…", false, []⟩,
  ⟨"558", "Family P…", false, []⟩,
  ⟨"559", "Magistra…", false, []⟩,
  ⟨"56", "Director…", false, []⟩,
  ⟨"560", "Family P…", false, []⟩,
  ⟨"561", "Supreme …", false, []⟩,
  ⟨"562", "Foyle Ar…", true, ["- rev. 200…"]⟩,
  ⟨"563", "Comber R…", false, []⟩,
  ⟨"564", "Misuse o…", false, []⟩,
  ⟨"565", "Health a…", false, []⟩,
  ⟨"566", "Street W…", false, []⟩,
  ⟨"567", "Occupati…", false, []⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "530" "531" = .lt := by decide +kernel

