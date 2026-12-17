import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"496", "Landfill…", false, ["Mod. - 2…", "Applied …", "Reg. 2 a…", "Reg. 4 a…", "Reg. 7 a…", "Reg. 8 a…", "Reg. 9 a…", "Reg. 9 r…", "Reg. 9A …", "Reg. 10 …", "Reg. 11D…", "Reg. 12 …", "Reg. 13 …", "Reg. 14 …", "Reg. 15 …", "Regs. 15…", "Reg. 17 …", "Reg. 20A…", "Sch. 1 s…", "Sch. 1 a…", "Sch. 2 a…", "Sch. 3 a…", "Sch. 4 a…", "Sch. 5 a…", "Sch. 5 r…"]⟩,
  ⟨"497", "Employme…", false, ["Reg. 3 a…", "Reg. 8 a…", "Reg. 13 …", "Reg. 14 …", "Reg. 14A…", "Reg. 28 …", "Reg. 39 …", "Reg. 41 …", "Reg. 41A…", "Reg. 43 …", "Sch. 1 a…"]⟩,
  ⟨"498", "Industri…", false, ["Reg. 1 a…"]⟩,
  ⟨"499", "In-Shore…", false, []⟩,
  ⟨"5", "Foreign …", false, []⟩,
  ⟨"50", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"500", "Control …", false, []⟩,
  ⟨"501", "Control …", false, []⟩,
  ⟨"502", "Parking …", true, ["- rev. 200…"]⟩,
  ⟨"503", "Domestic…", true, ["- rev. 200…"]⟩,
  ⟨"504", "Animal B…", false, ["Reg. 5 a…"]⟩,
  ⟨"505", "Food (Br…", true, ["- rev. 201…"]⟩,
  ⟨"506", "Land Reg…", true, ["- rev. 200…"]⟩,
  ⟨"507", "Federati…", false, []⟩,
  ⟨"508", "Stanley'…", false, []⟩,
  ⟨"509", "Transmis…", true, ["- rev. 200…"]⟩,
  ⟨"51", "On-Stree…", false, []⟩,
  ⟨"510", "Health a…", true, ["- rev. 200…"]⟩,
  ⟨"511", "Legal Ai…", false, []⟩,
  ⟨"512", "Legal Ai…", true, ["- rev. 201…"]⟩,
  ⟨"513", "Legal Ai…", false, ["- rev. wit…"]⟩,
  ⟨"514", "Legal Ai…", false, []⟩,
  ⟨"515", "Goods Ve…", false, []⟩,
  ⟨"516", "Motor Ve…", false, []⟩,
  ⟨"517", "Motor Ve…", false, []⟩,
  ⟨"518", "Motor Ve…", true, ["- rev. 200…"]⟩,
  ⟨"519", "Jam and …", true, ["- rev. 201…"]⟩,
  ⟨"52", "Health a…", false, ["Reg. 2 a…", "Reg. 2 r…", "Reg. 3 a…"]⟩,
  ⟨"520", "Fair Emp…", false, ["Reg. 30 …"]⟩,
  ⟨"521", "Fair Emp…", true, ["- rev. 200…"]⟩,
  ⟨"522", "Child Su…", true, ["- rev. 200…"]⟩,
  ⟨"523", "Dundrod …", true, ["- rev. 201…"]⟩,
  ⟨"524", "Foyle Ar…", false, []⟩,
  ⟨"525", "Fisherie…", true, ["- rev. 201…"]⟩,
  ⟨"526", "Legal Ai…", false, []⟩,
  ⟨"527", "Social S…", false, []⟩,
  ⟨"528", "Housing …", false, []⟩,
  ⟨"529", "Infant F…", true, ["- rev. 201…"]⟩,
  ⟨"53", "Child Su…", false, ["Art. 6 s…"]⟩,
  ⟨"530", "Processe…", false, ["Reg. 2 a…", "Reg. 8 a…", "Reg. 11 …"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .noClassifiedEnding, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding] := by decide +kernel

example : compare "495" "496" = .lt := by decide +kernel

