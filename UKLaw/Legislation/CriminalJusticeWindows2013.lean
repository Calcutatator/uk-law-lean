import UKLaw.Interpretation.NorthernIrelandPeriods

namespace UKLaw.Legislation.CriminalJusticeWindows2013

open Std.Time Interpretation.NorthernIrelandPeriods

/-- Criminal Justice Act (Northern Ireland) 2013 s 13(2)–(4).
    Article 2 of each reviewed order appoints a fresh start for the same
    subsection. Only the first uses s 13(2). The others use s 13(3). -/
structure Appointment where
  instrument : String
  made : PlainDate
  appointed : PlainDate
  renewal : Bool
deriving DecidableEq, Repr

def first : Appointment :=
  ⟨"nisr/2013/162", ⟨2013, 6, 6, by decide⟩, ⟨2013, 6, 8, by decide⟩, false⟩

def second : Appointment :=
  ⟨"nisr/2013/192", ⟨2013, 7, 11, by decide⟩, ⟨2013, 7, 13, by decide⟩, true⟩

def third : Appointment :=
  ⟨"nisr/2015/296", ⟨2015, 7, 7, by decide⟩, ⟨2015, 7, 10, by decide⟩, true⟩

def reviewed := [first, second, third]

/-- The statutory stop is one calendar month after the appointed day.
    Interpretation Act (Northern Ireland) 1954 ss 15(1), 39(6)(c) inform
    the boundary. If the s 15(1) end-of-day rule applies, the cessation
    day is included. Reserve that point when applicability is unproved. -/
def cessationDay (a : Appointment) : PlainDate := a.appointed.addMonthsClip 1

def during (a : Appointment) (day : PlainDate) (includeCessationDay : Finding) : Finding :=
  if compare day a.appointed == .lt then .ruledOut
  else match compare day (cessationDay a) with
    | .lt => .established
    | .eq => includeCessationDay
    | .gt => .ruledOut

def covered (appointments : List Appointment) (day : PlainDate) : Finding :=
  appointments.foldl (fun found a => found.or (during a day .unverified)) .ruledOut

/-- Section 13(3) tests inactivity at the time of making a further order.
    A complete account of other operative windows is an independent premise. -/
def makingCondition (a : Appointment) (prior : List Appointment) (historyComplete : Finding) : Finding :=
  if !a.renewal then .established
  else match covered prior a.made with
    | .established => .ruledOut
    | .unverified => .unverified
    | .ruledOut => if historyComplete == .established then .established else .unverified

/-- Section 13(5). The preambles refer to joint approval, a request and
    consultation. They do not prove all facts, including the Department's
    exceptional-circumstances opinion. -/
def prerequisites (approval request consultation exceptionalOpinion : Finding) : Finding :=
  (approval.and request).and (consultation.and exceptionalOpinion)

/-- Section 13(1)(a),(b) disapplies specified Sunday restrictions only for
    the criminal jurisdiction of a magistrates' court and connected acts.
    A positive result is no general authority to hold a hearing. -/
def disapplication (day : PlainDate) (validWindow qualifyingPurpose : Finding) : Finding :=
  if day.weekday.toOrdinal.val != 7 then .ruledOut
  else (covered reviewed day).and (validWindow.and qualifyingPurpose)

theorem noOperationAfterStop (a : Appointment) (day : PlainDate)
    (after : compare day (cessationDay a) = .gt) (endIncluded : Finding) :
    during a day endIncluded = .ruledOut := by
  simp [during, after]

theorem cessationDates :
    cessationDay first = ⟨2013, 7, 8, by decide⟩ ∧
    cessationDay second = ⟨2013, 8, 13, by decide⟩ ∧
    cessationDay third = ⟨2015, 8, 10, by decide⟩ := by decide +kernel

theorem renewalsMadeInGaps :
    makingCondition second [first] .established = .established ∧
    makingCondition third [first, second] .established = .established ∧
    makingCondition {second with made := first.appointed} [first] .established = .ruledOut ∧
    makingCondition second [first] .unverified = .unverified := by decide +kernel

theorem noSundayBoundary :
    (reviewed.all fun a => (cessationDay a).weekday.toOrdinal.val != 7) = true := by decide +kernel

/-- Potential Sundays only. This calculation does not establish that
    a court sat or that the conditions for the exercise of power were met. -/
def sundays (a : Appointment) : List PlainDate :=
  ((List.range 32).map (fun n => a.appointed.addDays (Day.Offset.ofNat n))).filter
    fun day => day.weekday.toOrdinal.val == 7 && during a day .unverified == .established

theorem fiveSundaysInEachWindow :
    (reviewed.map fun a => (sundays a).length) = [5, 5, 5] := by decide +kernel

theorem historicalStartsDoNotImplyContinuousOperation :
    covered reviewed first.appointed = .established ∧
    covered reviewed (cessationDay first) = .unverified ∧
    covered reviewed second.made = .ruledOut ∧
    covered reviewed second.appointed = .established ∧
    covered reviewed third.made = .ruledOut ∧
    covered reviewed third.appointed = .established ∧
    covered reviewed ⟨2026, 12, 11, by decide⟩ = .ruledOut := by decide +kernel

theorem limitedToScope :
    disapplication ⟨2013, 6, 9, by decide⟩ .established .established = .established ∧
    disapplication ⟨2013, 6, 9, by decide⟩ .established .ruledOut = .ruledOut ∧
    disapplication ⟨2013, 6, 9, by decide⟩ .unverified .established = .unverified ∧
    disapplication ⟨2013, 8, 18, by decide⟩ .established .established = .ruledOut ∧
    prerequisites .established .established .established .unverified = .unverified := by decide +kernel

end UKLaw.Legislation.CriminalJusticeWindows2013
