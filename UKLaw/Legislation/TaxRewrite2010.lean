import UKLaw.Core

/-! Corporation Tax Act 2010 s.1184 and Taxation (International and
Other Provisions) Act 2010 s.381 as enacted. The review concerns the
original addresses, before consolidation and subsequent amendments. -/
namespace UKLaw.Legislation.TaxRewrite2010
open Std.Time

inductive Act | corporation | international
deriving DecidableEq, Repr

inductive Unit
  | sectionNo (n : Nat)
  | subsection (parent n : Nat)
  | schedule (n : Nat)
  | schedule8Paragraph (n : Nat)
deriving DecidableEq, Repr

inductive Start | assent | april | split | unsupported
deriving DecidableEq, Repr

def ordinary (n max : Nat) : Start :=
  if 0 < n ∧ n ≤ max then .april else .unsupported

def classify : Act → Unit → Start
  | .corporation, .sectionNo n =>
    if n ∈ [1178, 1179, 1183, 1184, 1185] then .assent
    else if n = 1180 then .split else ordinary n 1185
  | .corporation, .subsection 1180 n =>
    if n = 1 then .april else if 2 ≤ n ∧ n ≤ 4 then .assent else .unsupported
  | .corporation, .schedule n => ordinary n 4
  | .international, .sectionNo n =>
    if n ∈ [372, 373, 375, 376, 380, 381, 382] then .assent
    else if n = 374 ∨ n = 377 then .split else ordinary n 382
  | .international, .subsection 377 n =>
    if n = 1 then .april else if n = 2 ∨ n = 3 then .assent else .unsupported
  | .international, .schedule n =>
    if n = 8 then .split else ordinary n 11
  | .international, .schedule8Paragraph n =>
    if (317 ≤ n ∧ n ≤ 319) ∨ (326 ≤ n ∧ n ≤ 328) then .assent
    else ordinary n 332
  | _, _ => .unsupported

def april : PlainDate := ⟨2010, 4, 1, by decide⟩
def july : PlainDate := ⟨2010, 7, 1, by decide⟩

def day (act : Act) (unit : Unit) : Option PlainDate :=
  match classify act unit with
  | .assent => some (match act with
    | .corporation => ⟨2010, 3, 3, by decide⟩
    | .international => ⟨2010, 3, 18, by decide⟩)
  | .april => some april
  | _ => none

/-- Only the amendment target within s.374 determines its day. -/
def introducing374 (isTCGAorITAinPart13 : Finding) : Option PlainDate :=
  match isTCGAorITAinPart13 with
  | .established => some ⟨2010, 3, 18, by decide⟩
  | .ruledOut => some april
  | .unverified => none

inductive TaxPeriod
  | corporation (ending : PlainDate)
  | incomeOrCapitalGains (firstYear : Nat)
  | petroleumRevenue (beginning : PlainDate)
deriving DecidableEq, Repr

/-- Test the general s.1184(1) or s.381(1) application gate only.
Special transitional provisions and other taxes need separate evidence. -/
def inPeriod (act : Act) (unit : Unit) (period : TaxPeriod) : Option Bool :=
  if classify act unit != .april then none
  else match period with
    | .corporation ending => some (compare ending april != .lt)
    | .incomeOrCapitalGains year => some (year ≥ 2010)
    | .petroleumRevenue beginning =>
      if act = .international then some (compare beginning july != .lt) else none

theorem no_general_rule_for_early_provisions (act : Act) (unit : Unit) (p : TaxPeriod)
    (early : classify act unit = .assent) : inPeriod act unit p = none := by
  simp [inPeriod, early]

theorem no_split_date (a : Act) (u : Unit) (h : classify a u = .split) :
    day a u = none := by simp [day, h]

theorem sections_must_split :
    day .corporation (.sectionNo 1180) = none ∧
    day .international (.sectionNo 374) = none ∧ day .international (.sectionNo 377) = none ∧
    day .international (.schedule 8) = none ∧
    introducing374 .unverified = none ∧
    introducing374 .established ≠ introducing374 .ruledOut := by decide +kernel

example : inPeriod .corporation (.sectionNo 1) (.corporation ⟨2010, 3, 31, by decide⟩) = some false ∧
    inPeriod .corporation (.sectionNo 1) (.corporation april) = some true ∧
    inPeriod .international (.sectionNo 1) (.petroleumRevenue ⟨2010, 6, 30, by decide⟩) = some false ∧
    inPeriod .international (.sectionNo 1) (.petroleumRevenue july) = some true ∧
    inPeriod .corporation (.sectionNo 1) (.petroleumRevenue july) = none ∧
    inPeriod .corporation (.subsection 1180 1) (.incomeOrCapitalGains 2010) = some true ∧
    inPeriod .corporation (.subsection 1180 2) (.incomeOrCapitalGains 2010) = none := by decide +kernel

end UKLaw.Legislation.TaxRewrite2010
