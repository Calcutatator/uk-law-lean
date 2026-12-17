import UKLaw.Core

namespace UKLaw.Legislation.ScottishExpirySources

open Std.Time

def championshipAssent : PlainDate := ⟨2026, 2, 27, by decide +kernel⟩
def championshipFirstOrder : PlainDate := ⟨2026, 9, 20, by decide +kernel⟩
def championshipRepealDay : PlainDate := ⟨2028, 12, 31, by decide +kernel⟩
def championshipReportDeadline : PlainDate := ⟨2030, 12, 31, by decide +kernel⟩
def levyAssent : PlainDate := ⟨2026, 5, 13, by decide +kernel⟩
def levyFirstOrder : PlainDate := ⟨2026, 12, 1, by decide +kernel⟩
def levyTermYears : Nat := 15
def reviewDay : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

end UKLaw.Legislation.ScottishExpirySources
