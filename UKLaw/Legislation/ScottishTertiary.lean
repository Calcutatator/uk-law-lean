import UKLaw.Interpretation.AppointedCommencement
import UKLaw.Legislation.ScottishTertiarySources

namespace UKLaw.ScottishTertiary

open Std.Time ScottishTertiarySources Interpretation.AppointedCommencement

inductive InsertionReading where
  | beforeOctoberAppointment
  | appointedInOctober
  | requiresSeparateAppointment
  | sectionOnlyPartlyAppointed
  | outsideReviewedInsertions
deriving DecidableEq, Repr

/-- Read an identified provision in the two insertions into the 2005 Act.
    The October table excludes the named limbs, including their descendants.
    The presence of their text in a revised edition supplies no separate appointment. -/
def octoberReading (asOf : PlainDate) (path : String) : InsertionReading :=
  if Provisions.coverage ⟨insertedSections, []⟩ path == .outside then .outsideReviewedInsertions
  else if (compare asOf octoberStart).isLT then .beforeOctoberAppointment
  else match Provisions.coverage ⟨insertedSections, reservedInsertions⟩ path with
    | .outside => .requiresSeparateAppointment
    | .entire => .appointedInOctober
    | .part => .sectionOnlyPartlyAppointed

/-- The two January rows concern membership of the Council under the amending Act. -/
def januaryAppointment (amendingActPath : String) : Assessment PlainDate :=
  if Provisions.coverage ⟨["section/27", "section/29"], []⟩ amendingActPath == .entire then .established januaryStart
  else .outsideRule

theorem theOctoberFundingStartExcludesTheMandatoryPaymentConditions :
    octoberReading (octoberStart.addDays (-1)) "section/12J/4" = .beforeOctoberAppointment ∧
    octoberReading octoberStart "section/12J" = .sectionOnlyPartlyAppointed ∧
    octoberReading octoberStart "section/12J/4" = .appointedInOctober ∧
    octoberReading octoberStart "section/12J/5/a" = .requiresSeparateAppointment := by
  decide +kernel

theorem sustainabilityAndPerformanceReportingHaveDifferentScope :
    octoberReading octoberStart "section/19B/1/a" = .appointedInOctober ∧
    octoberReading octoberStart "section/19B/1/b" = .requiresSeparateAppointment ∧
    octoberReading octoberStart "section/19B/1/b/ii" = .requiresSeparateAppointment ∧
    januaryAppointment "section/27" = .established januaryStart ∧
    januaryAppointment "section/29" = .established januaryStart ∧
    januaryAppointment "section/12" = .outsideRule ∧ januaryAppointment "section/20" = .outsideRule := by
  decide +kernel

end UKLaw.ScottishTertiary
