import UKLaw.Core

namespace UKLaw.Legislation.EntryAndTribunalSources

open Std.Time

def reviewedDay : PlainDate := ⟨2026, 12, 11, by decide +kernel⟩
def footballEntryStart : PlainDate := ⟨2026, 3, 22, by decide +kernel⟩
def welshTribunalAssent : PlainDate := ⟨2026, 1, 21, by decide +kernel⟩
def reportDueMonths : Nat := 12
def tribunalEnglishTitle : String := "Mental Health Review Tribunal for Wales (Membership) Act 2026"
def tribunalWelshTitle : String := "Deddf Tribiwnlys Adolygu Iechyd Meddwl Cymru (Aelodaeth) 2026"

end UKLaw.Legislation.EntryAndTribunalSources
