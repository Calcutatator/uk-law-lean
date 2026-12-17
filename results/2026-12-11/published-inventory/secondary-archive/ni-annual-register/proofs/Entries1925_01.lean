import UKLaw.Interpretation.HistoricalRuleRegister

open UKLaw.Interpretation.HistoricalRuleTables UKLaw.Interpretation.HistoricalRuleRegister
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def entries : List Entry := [
  ⟨"155", "Contribu…", true, ["- rev. 196…"]⟩,
  ⟨"156", "National…", true, []⟩,
  ⟨"157", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"158", "Contribu…", true, ["- rev. 193…"]⟩,
  ⟨"159", "Contribu…", true, ["- spent"]⟩,
  ⟨"16", "Royal Ul…", true, ["- rev. 194…"]⟩,
  ⟨"160", "Contribu…", true, ["- rev. 192…"]⟩,
  ⟨"161", "Pharmacy…", true, ["- spent"]⟩,
  ⟨"162", "Local", true, ["- rev.1927…"]⟩,
  ⟨"163", "Local", true, ["- spent"]⟩,
  ⟨"164", "Motor Ca…", false, []⟩,
  ⟨"165", "Colorado…", true, []⟩,
  ⟨"166", "Local", false, []⟩,
  ⟨"167", "Public R…", true, ["- rev. 193…"]⟩,
  ⟨"168", "Public H…", false, []⟩,
  ⟨"169", "Public H…", false, []⟩,
  ⟨"17", "Grants t…", true, ["- expired"]⟩,
  ⟨"170", "Public R…", true, ["- rev. 196…"]⟩,
  ⟨"171", "Local", false, ["- rev. 196…"]⟩,
  ⟨"172", "Local", false, []⟩,
  ⟨"173", "Local", false, []⟩,
  ⟨"174", "Local", false, []⟩,
  ⟨"18", "Royal Ul…", true, ["- rev. 192…"]⟩,
  ⟨"19", "Educatio…", true, ["- spent"]⟩,
  ⟨"2", "National…", true, ["- spent"]⟩,
  ⟨"20", "Industri…", true, ["- spent"]⟩,
  ⟨"21", "No Detai…", true, []⟩,
  ⟨"22", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"23", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"24", "Parliame…", true, ["- rev. 192…"]⟩,
  ⟨"25", "Illegiti…", false, ["Am. - 19…", "Ext. wit…"]⟩,
  ⟨"26", "Explosiv…", true, ["- spent"]⟩,
  ⟨"27", "Business…", true, ["- rev. 196…"]⟩,
  ⟨"28", "Trade Bo…", true, ["- spent"]⟩,
  ⟨"29", "Teachers…", true, ["- spent"]⟩,
  ⟨"3", "Pupil Te…", true, ["- rev. 192…"]⟩,
  ⟨"30", "Teachers…", true, ["- rev.1926…"]⟩,
  ⟨"31", "Joint Vi…", true, ["- spent"]⟩,
  ⟨"32", "Educatio…", true, ["- spent"]⟩,
  ⟨"33", "Educatio…", true, ["- rev. 195…"]⟩
]

example : strictlyIncreasing (entries.map Entry.number) = true := by decide +kernel
example : entries.map annotate = [.revocationRecorded, .italicWithoutClassifiedEnding, .revocationRecorded, .revocationRecorded, .spent, .revocationRecorded, .revocationRecorded, .spent, .local, .spent, .noClassifiedEnding, .italicWithoutClassifiedEnding, .local, .revocationRecorded, .noClassifiedEnding, .noClassifiedEnding, .expired, .revocationRecorded, .revocationRecorded, .local, .local, .local, .revocationRecorded, .spent, .spent, .spent, .italicWithoutClassifiedEnding, .spent, .spent, .revocationRecorded, .noClassifiedEnding, .spent, .revocationRecorded, .spent, .spent, .revocationRecorded, .italicWithoutClassifiedEnding, .spent, .spent, .revocationRecorded] := by decide +kernel

example : compare "154" "155" = .lt := by decide +kernel

