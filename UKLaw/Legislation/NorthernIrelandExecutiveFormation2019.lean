import UKLaw.Evidence

namespace UKLaw.NorthernIrelandExecutiveFormation2019

open Std.Time

def cutoff : PlainDate := ⟨2019, 10, 21, by decide +kernel⟩

/-- Northern Ireland (Executive Formation etc) Act 2019 s. 13(4)–(5).
    The finding concerns filling all the listed offices by the statutory
    cutoff. The extension of the appointment period under the 2018 Act
    supplies no change to this commencement condition. -/
def specialSectionsStart (executiveFormedByCutoff : Finding) : Assessment PlainDate :=
  match executiveFormedByCutoff with
  | .established => .outsideRule
  | .ruledOut => .established (cutoff.addDays 1)
  | .unverified => .needsEvidence .applicableRegime

end UKLaw.NorthernIrelandExecutiveFormation2019
