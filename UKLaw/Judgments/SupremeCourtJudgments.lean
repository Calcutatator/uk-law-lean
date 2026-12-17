import Std

namespace UKLaw.Judgments.SupremeCourtJudgments

/-- A source is an edition at a court URL. Citation ranks are assigned from the
    written neutral citations and the frozen case catalogue. One judgment can
    have both a PDF edition and an HTML edition. -/
structure Publication where
  index : Nat
  html : Bool
  units : Option Nat
  docketCitations : List Nat
  headingCitations : List Nat
  printedCitations : List (Nat × Nat)
deriving Repr

/-- Only identities appearing in both the docket and the edition's heading
    are confirmed by the two sources. -/
def corroboratedHeading (source : Publication) : List Nat :=
  source.headingCitations.filter source.docketCitations.contains

structure Counts where
  htmlRead : Nat
  pdfRead : Nat
  matchingHeadings : Nat
  printedUKSCOccurrences : Nat
  resolvedUKSCOccurrences : Nat
deriving DecidableEq, Repr

def counts (catalogue : Nat) (sources : List Publication) : Counts :=
  sources.foldl (fun accrued source =>
    let read := source.units.isSome
    let linked := source.printedCitations.filter (fun (rank, _) => catalogue.testBit rank)
    ⟨accrued.htmlRead + (read && source.html).toNat,
      accrued.pdfRead + (read && !source.html).toNat,
      accrued.matchingHeadings + (!((corroboratedHeading source).isEmpty)).toNat,
      accrued.printedUKSCOccurrences + (source.printedCitations.map Prod.snd).sum,
      accrued.resolvedUKSCOccurrences + (linked.map Prod.snd).sum⟩)
    ⟨0, 0, 0, 0, 0⟩

def confirmedIdentities (sources : List Publication) : Nat :=
  let headings := sources.flatMap corroboratedHeading
  let (_, unique) := headings.foldl (fun (seen, count) rank =>
    (seen ||| ((1 : Nat) <<< rank), count + (!seen.testBit rank).toNat)) (0, 0)
  unique

def valid (catalogue : Nat) (sources : List Publication) : Bool :=
  sources.all fun source =>
    source.docketCitations.all catalogue.testBit &&
      (match source.units with
      | none => source.headingCitations.isEmpty && source.printedCitations.isEmpty
      | some units => units > 0) &&
      source.printedCitations.all (fun (_, count) => count > 0)

end UKLaw.Judgments.SupremeCourtJudgments
