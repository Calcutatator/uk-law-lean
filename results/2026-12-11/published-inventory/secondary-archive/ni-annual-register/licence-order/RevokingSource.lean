import UKLaw.Interpretation.HistoricalRuleRegister
import UKLaw.Interpretation.ProvisionLifecycle

open Std.Time UKLaw UKLaw.Interpretation.HistoricalRuleRegister
open UKLaw.Interpretation.ProvisionLifecycle

private def revocation : DayBoundary := .beginsDay ⟨2022, 10, 31, by decide +kernel⟩

example : annualMembership ["239", "24", "240", "241", "242", "243", "244", "245", "246", "247", "248", "249", "25", "250", "251", "252", "253", "254", "255", "256", "257", "258", "259", "26", "260", "261", "262", "263", "264", "265", "266", "267", "268", "269", "27", "270", "271", "272", "273", "274", "275", "276", "277", "278", "279", "28", "280", "281", "282", "283", "284", "285", "286", "287", "288", "289", "29", "290", "291", "292", "293", "294", "295", "296", "297", "298", "299", "3", "30", "300", "301", "302", "31", "32"] ["239", "329"] = [true, false] := by
  decide +kernel

example : revocation.hasEndedBy ((⟨2022, 10, 31, by decide +kernel⟩ : PlainDate).addDays (-1)) = .ruledOut ∧
    revocation.hasEndedBy ⟨2022, 10, 31, by decide +kernel⟩ = .established := by decide +kernel
