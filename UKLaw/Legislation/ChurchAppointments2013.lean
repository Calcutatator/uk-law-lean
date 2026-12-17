import UKLaw.Core

namespace UKLaw.Legislation.ChurchAppointments2013

open Std.Time

structure Appointment where
  articleNumber : Nat
  sectionNumber : Nat
  day : PlainDate
deriving DecidableEq, Repr

def matchesAuthority (order : List Appointment) (claim : Appointment) : Bool :=
  order.contains claim

/-- Agreement about the date of section 2 does not suffice to verify the
    cited article. The lookup includes both the subject and authority. -/
theorem wrongArticle (first second : PlainDate) :
    matchesAuthority [⟨2, 1, first⟩, ⟨3, 2, second⟩] ⟨2, 2, second⟩ = false := by
  simp [matchesAuthority]

inductive ClergyPart where
  | sectionTen | paragraphTen | sectionNineOneForTen | sectionNineOneRest | otherRemainder
deriving DecidableEq, Repr

/-- The second instrument appoints what had not already been brought into
    force. Section 9(1) gives effect to the Schedule. -/
def clergyDay (passing early remainder : PlainDate) : ClergyPart → PlainDate
  | .sectionTen => passing
  | .paragraphTen | .sectionNineOneForTen => early
  | .sectionNineOneRest | .otherRemainder => remainder

theorem earlierPurposeUnaffected (passing early first second : PlainDate) :
    clergyDay passing early first .sectionNineOneForTen =
    clergyDay passing early second .sectionNineOneForTen := rfl

end UKLaw.Legislation.ChurchAppointments2013
