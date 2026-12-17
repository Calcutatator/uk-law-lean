import UKLaw.Interpretation.AppointedCommencement

namespace UKLaw.CriminalFinancesCommencement

open Std.Time
open UKLaw.Interpretation.AppointedCommencement (Territory)

inductive Paragraph where
  | six
  | fourteen
  | twentyFour
deriving DecidableEq, Repr

private def englandAndWales : List Territory := [.england, .wales]
private def greatBritain : List Territory := englandAndWales ++ [.scotland]
private def unitedKingdom : List Territory := greatBritain ++ [.northernIreland]

/-- Criminal Finances Act 2017, section 57(1), (2)(a) and (3)(c). -/
def extent : Paragraph → List Territory
  | .six => englandAndWales
  | .fourteen => unitedKingdom
  | .twentyFour => englandAndWales ++ [.northernIreland]

def octoberAppointment : PlainDate := ⟨2017, 10, 31, by decide +kernel⟩
def januaryAppointment : PlainDate := ⟨2018, 1, 31, by decide +kernel⟩
def northernIrelandAppointment : PlainDate := ⟨2021, 6, 28, by decide +kernel⟩

/-- S.I. 2017/991 regs. 1(3), 2(k) and 2(l), S.I. 2018/78 regs. 1(3)(e)
    and 3(aa), and S.I. 2021/724 reg. 3(b). The three instruments appoint
    days within section 58. These appointments do not withdraw one another. -/
def applicableAppointments (paragraph : Paragraph) (territory : Territory) : List PlainDate :=
  if !(extent paragraph).contains territory then []
  else if greatBritain.contains territory then [octoberAppointment, januaryAppointment]
  else [northernIrelandAppointment]

/-- The first whole commencement date in the territory, among the operative
    appointments above. A later overlapping appointment leaves that date in place. -/
def wholeCommencement (paragraph : Paragraph) (territory : Territory) : Option PlainDate :=
  (applicableAppointments paragraph territory).head?

end UKLaw.CriminalFinancesCommencement
