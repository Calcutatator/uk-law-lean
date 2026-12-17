import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"135", "Sunday B…", false, ["- expired"]⟩,
  ⟨"136", "Local", false, []⟩,
  ⟨"137", "Roads (S…", false, ["Am.- 197…", "Sch. 2 a…", "Sch. 2 r…"]⟩,
  ⟨"138", "Health S…", false, ["- rev. 197…"]⟩,
  ⟨"139", "Health S…", false, ["- rev. 197…"]⟩,
  ⟨"14", "National…", true, ["- rev. 197…"]⟩,
  ⟨"140", "5% Ulste…", false, ["- rev. wit…"]⟩,
  ⟨"141", "Readymad…", false, ["- rev. 196…"]⟩,
  ⟨"142", "Readymad…", false, ["- rev. 197…"]⟩,
  ⟨"143", "Dressmak…", false, ["- rev. 196…"]⟩,
  ⟨"144", "Dressmak…", false, ["- rev. 196…"]⟩,
  ⟨"145", "Dressmak…", false, ["- rev. 196…"]⟩,
  ⟨"146", "Civil Au…", false, ["- spent"]⟩,
  ⟨"147", "Local", false, []⟩,
  ⟨"148", "Road Fre…", false, ["- rev. 196…"]⟩,
  ⟨"149", "Rules of…", false, ["- rev. 198…"]⟩,
  ⟨"15", "College …", true, ["- rev. 196…"]⟩,
  ⟨"150", "Marketin…", false, ["Am.- 196…"]⟩,
  ⟨"151", "Abstract…", true, ["- rev. 199…"]⟩,
  ⟨"152", "National…", true, ["- spent"]⟩,
  ⟨"153", "Industri…", false, []⟩,
  ⟨"154", "Industri…", false, []⟩,
  ⟨"155", "Religiou…", true, ["- spent"]⟩,
  ⟨"156", "Secondar…", true, ["- rev. 197…"]⟩,
  ⟨"157", "Primary …", true, ["- rev. 197…"]⟩,
  ⟨"158", "Emergenc…", true, ["- spent"]⟩,
  ⟨"159", "Local", true, []⟩,
  ⟨"16", "Poultry …", true, ["- rev. 196…"]⟩,
  ⟨"160", "Roads (S…", false, ["Am.- 196…", "Sch. 2 r…", "Sch. 3 r…", "Sch. 5 r…"]⟩,
  ⟨"161", "New Town…", false, ["Ext. - 1…"]⟩,
  ⟨"162", "Agricult…", true, ["- spent"]⟩,
  ⟨"163", "Agricult…", true, ["- spent"]⟩,
  ⟨"164", "Agricult…", true, ["- spent"]⟩,
  ⟨"165", "Agricult…", true, ["- spent"]⟩,
  ⟨"166", "Agricult…", true, ["- spent"]⟩,
  ⟨"167", "Fishery …", true, ["- rev. 197…"]⟩,
  ⟨"168", "Skimmed …", true, ["- rev. 196…"]⟩,
  ⟨"169", "Health S…", true, ["- rev. 197…"]⟩,
  ⟨"17", "Cheese R…", true, ["- rev. 197…"]⟩,
  ⟨"170", "National…", true, ["- spent"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.expired, .local, .noClassifiedEnding, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .revocationRecorded, .revocationRecorded, .noClassifiedEnding, .revocationRecorded, .spent, .noClassifiedEnding, .noClassifiedEnding, .spent, .revocationRecorded, .revocationRecorded, .spent, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .spent, .spent, .spent, .spent, .spent, .revocationRecorded, .revocationRecorded, .revocationRecorded, .revocationRecorded, .spent] := by decide +kernel

example : compare "134" "135" = .lt := by decide +kernel

