import UKLaw.Interpretation.Periods

/-! Sunday Trading (London Olympic Games and Paralympic Games) Act 2012.
Local civil dates in England and Wales. The ceremony dates are historical inputs. -/
namespace UKLaw.Legislation.OlympicTrading2012

open Std.Time

structure Ceremonies where
  olympicOpening : PlainDate
  paralympicClosing : PlainDate
deriving DecidableEq, Repr

def london : Ceremonies := ⟨⟨2012, 7, 27, by decide⟩, ⟨2012, 9, 9, by decide⟩⟩

-- London Olympic Games and Paralympic Games Act 2006 s.1(3)(c)
def begins (c : Ceremonies) := c.olympicOpening.addDays (-28)
def ends (c : Ceremonies) := c.paralympicClosing.addDays 5

def assent : PlainDate := ⟨2012, 5, 1, by decide⟩
def lastNotice : PlainDate := ⟨2012, 7, 9, by decide⟩
def first : PlainDate := ⟨2012, 7, 22, by decide⟩
def last : PlainDate := ⟨2012, 9, 9, by decide⟩
def repeal := last.addDays 1

def inclusive (lo hi day : PlainDate) : Bool :=
  compare day lo != .lt && compare day hi != .gt

/-- 1978 Act s.4(b), 2012 Act s.3(1). Only sections 1 and 2. -/
def live (day : PlainDate) : Bool := inclusive assent last day

def suspended (day : PlainDate) : Bool :=
  live day && inclusive (begins london) (ends london) day && inclusive first last day

def days : Nat := (last.toEpochDay.val - first.toEpochDay.val + 1).toNat

def sunday (day : PlainDate) : Bool := day.weekday.toOrdinal.val == 7

def sundays : List PlainDate :=
  ((List.range days).map fun i => first.addDays (Day.Offset.ofNat i)).filter
    fun d => suspended d && sunday d

/-- An otherwise applicable Schedule 1 paragraph 2(1) restriction is displaced.
No decision on other legal rules governing opening. -/
def openingRelief (d : PlainDate) (otherwiseApplies : Finding) : Finding :=
  if suspended d && sunday d then otherwiseApplies else .ruledOut

/-- S.1(2) keeps Schedule 3 applicable on its own counterfactual conditions.
The first argument supplies the shop and opening conditions in paragraph 1(a). -/
def loadingSchedule (shopAndOpening designatedArea : Finding) : Finding :=
  shopAndOpening.and designatedArea

/-- Schedule 3 paragraph 2 during suspension. The activity must be the specified
vehicle loading or unloading. Permission includes compliance with conditions. -/
def loadingBar (when : CivilInstant) (schedule activity compliantPermission : Finding) : Finding :=
  if suspended when.day && sunday when.day && when.secondOfDay.val < 9 * 3600 then
    (schedule.and activity).and (match compliantPermission with
      | .established => .ruledOut
      | .ruledOut => .established
      | .unverified => .unverified)
  else .ruledOut

theorem permissionPrecludesBar (t : CivilInstant) (s a : Finding) :
    loadingBar t s a .established = .ruledOut := by
  cases s <;> cases a <;> simp [loadingBar, Finding.and]

/-- S.2(1), (4) and (5). Assume an ERA shop worker and valid opting-out
notice, with the indicated work at a qualifying shop. -/
def qualifies (given : PlainDate) (workerNotice exemptedShop : Finding) : Finding :=
  if inclusive assent lastNotice given then workerNotice.and exemptedShop else .ruledOut

/-- End of the modified period. The s.42(2) exception has a separate
one-month period beginning with the given day. All possible ordinary dates
in this May–July window have a corresponding day two months later. -/
def noticeEnd (given : PlainDate) (eligibility oneMonth : Finding) : Option PlainDate :=
  if eligibility != .established || !inclusive assent lastNotice given then none
  else match oneMonth with
    | .unverified => none
    | .established => some (Interpretation.Periods.lastDayBeginningWith given 1)
    | .ruledOut =>
      let floor := first.addDays (-1)
      let afterTwo := given.addMonthsClip 2
      some (if compare afterTwo floor == .lt then floor else afterTwo)

/-- S.2(3) only deems a notice given. It does not assert that the worker
has agreed to Sunday work. The returned date denotes the end of that day. -/
def deemedNoticeAtEnd (given : PlainDate) (workerNotice exemptedShop expressOnly : Finding) :
    Option PlainDate :=
  if ((qualifies given workerNotice exemptedShop).and expressOnly) == .established
    then some last else none

/-- S.3(2)–(3) addresses the reversion after repeal. The strict three-month
test is an independent premise, avoiding a guess on disputed boundary times. -/
def transitionalEnd (eligibility lessThanThreeMonths oneMonth : Finding) : Finding :=
  (eligibility.and lessThanThreeMonths).and (match oneMonth with
    | .established => .ruledOut
    | .ruledOut => .established
    | .unverified => .unverified)

theorem noDeemingWithoutExpressStatement (d : PlainDate) (w shop : Finding) :
    deemedNoticeAtEnd d w shop .ruledOut = none := by
  unfold deemedNoticeAtEnd
  cases qualifies d w shop <;> decide +kernel

end UKLaw.Legislation.OlympicTrading2012
