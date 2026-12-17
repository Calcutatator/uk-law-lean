import UKLaw.Core
import UKLaw.SourceDates

namespace UKLaw.TinsleyChord

open Std.Time SourceDates

/-- A provision of the South Yorkshire Light Rail Transit Act 1988, with
    distinct paragraphs for kerb clearance and between-carriage clearance. -/
inductive Provision where
  | section9Paragraph5a
  | section9Paragraph5b
  | section41
  | section44
  | anotherProvision
deriving DecidableEq, Repr

structure PrintedDistance where
  inches : Nat
  millimetres : Nat
deriving DecidableEq, Repr

/-- The distances printed in the original Act, pages 9 and 10. The two
    stated units are preserved as printed. -/
def printedDistance : Provision → Option PrintedDistance
  | .section9Paragraph5a | .section9Paragraph5b => some ⟨15, 380⟩
  | _ => none

inductive RepealEffect where
  | orderHasNotCommenced
  | repealedByArticle4
  | untouchedByArticle4Repeal
deriving DecidableEq, Repr

/-- S.I. 2015/1876 articles 1 and 4(2). This records the repeal by this
    order. It does not determine the effect of other legislation. -/
def repeal (p : Provision) (asOf : PlainDate) : RepealEffect :=
  if compare asOf tinsleyChordOrderCommencement == .lt then .orderHasNotCommenced
  else if p == .section9Paragraph5b then .repealedByArticle4
  else .untouchedByArticle4Repeal

/-- Article 4(1) incorporates applicable Part II text within the Order,
    subject to the express repeal and the provisions of the Order itself. -/
def incorporated (p : Provision) (asOf : PlainDate)
    (partII appliesForOrder consistentAndUnvaried : Finding) : Finding :=
  match repeal p asOf with
  | .orderHasNotCommenced | .repealedByArticle4 => .ruledOut
  | .untouchedByArticle4Repeal => (partII.and appliesForOrder).and consistentAndUnvaried

/-- Article 34(a) applies the two listed provisions with references to the
    LRT system read as references to the authorised tramroad. -/
def substitutesAuthorisedTramroad (p : Provision) (asOf : PlainDate) : Bool :=
  (compare tinsleyChordOrderCommencement asOf).isLE && [.section41, .section44].contains p

theorem passingCarriageRuleIsRepealedPreciselyAtStart :
    repeal .section9Paragraph5b (tinsleyChordOrderCommencement.addDays (-1)) = .orderHasNotCommenced ∧
    repeal .section9Paragraph5b tinsleyChordOrderCommencement = .repealedByArticle4 ∧
    printedDistance .section9Paragraph5b = some ⟨15, 380⟩ := by decide +kernel

theorem theKerbParagraphIsOutsideThisRepeal :
    repeal .section9Paragraph5a tinsleyChordOrderCommencement = .untouchedByArticle4Repeal := by decide +kernel

theorem incorporationCannotBringBackTheRepealedParagraph :
    incorporated .section9Paragraph5b tinsleyChordOrderCommencement .established .established .established =
      .ruledOut := by decide +kernel

theorem section41And44UseTheSeparateSubstitution :
    substitutesAuthorisedTramroad .section41 tinsleyChordOrderCommencement = true ∧
    substitutesAuthorisedTramroad .section44 tinsleyChordOrderCommencement = true ∧
    substitutesAuthorisedTramroad .section9Paragraph5a tinsleyChordOrderCommencement = false := by decide +kernel

end UKLaw.TinsleyChord
