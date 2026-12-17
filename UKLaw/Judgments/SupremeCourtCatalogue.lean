import Std

namespace UKLaw.Judgments.SupremeCourtCatalogue

/-- Separate the docket page identifier and the identifier printed on that
    page. One authoritative report can appear on multiple case pages, and a
    case can have more than one neutral citation. -/
structure Docket where
  sitemapKey : Nat
  printedKey : Option Nat
  statusLabel : String
  hasJudgmentDate : Bool
  hasCourtPdf : Bool
  citations : List Nat
  hasUnparsedCitation : Bool
deriving Repr

private def strictlyIncreasing (keys : List Nat) : Bool :=
  (keys.zip keys.tail).all fun (earlier, later) => earlier < later

/-- Keys are ordered by docket year, number and optional suffix. The HTML
    judgment pages come from an independent set of paths in the sitemap. -/
def reconcile (advertised : Nat) (dockets : List Docket) (judgmentPaths : Array Nat) : Bool :=
  let keys := dockets.map (·.sitemapKey)
  let orderedKeys := keys.toArray
  keys.length == advertised && strictlyIncreasing keys &&
    dockets.all (fun docket => docket.printedKey == some docket.sitemapKey) &&
    strictlyIncreasing judgmentPaths.toList &&
    judgmentPaths.all (fun page => (orderedKeys.binSearch page (· < ·)).isSome)

def statusCountsAgree (dockets : List Docket) (counts : List (String × Nat)) (missingStatusLabels : Nat) : Bool :=
  let labels := counts.map Prod.fst
  labels.length == labels.eraseDups.length &&
    dockets.countP (·.statusLabel.isEmpty) == missingStatusLabels &&
    (counts.map Prod.snd).sum + missingStatusLabels == dockets.length &&
    counts.all fun (label, total) => !label.isEmpty && dockets.countP (·.statusLabel == label) == total

private def countUniqueAndSharedCitations (keys : List Nat) : Nat × Nat :=
  let firstKey := keys.foldl min (keys.headD 0)
  let (_, _, unique, shared) := keys.foldl (fun (seen, repeated, unique, shared) key =>
    let position := key - firstKey
    let bit := (1 : Nat) <<< position
    let seenBefore := seen.testBit position
    let firstRepeat := seenBefore && !repeated.testBit position
    (seen ||| bit, repeated ||| (seen &&& bit), unique + (!seenBefore).toNat, shared + firstRepeat.toNat))
    (0, 0, 0, 0)
  (unique, shared)

def citationListsValid (dockets : List Docket) (firstYear lastYear : Nat) : Bool :=
  dockets.all fun docket => strictlyIncreasing docket.citations && docket.citations.all fun citation =>
    let year := citation / 1000
    firstYear ≤ year && year ≤ lastYear && citation % 1000 > 0

structure Totals where
  judgmentGiven : Nat
  distinctCitations : Nat
  citationsOnMultipleDockets : Nat
  docketsWithMultipleCitations : Nat
  docketsWithUnparsedCitation : Nat
  decidedWithoutCitations : Nat
  decidedWithoutJudgmentDate : Nat
  decidedWithoutCourtCopyLink : Nat
deriving DecidableEq, Repr

/-- A court-copy link is a PDF on the court's site or a listed judgment HTML
    path. Counting links leaves the contents and legal authority of the linked
    judgments to other checks. -/
def totals (dockets : List Docket) (htmlPages : Array Nat) : Totals :=
  let decided := dockets.filter (·.statusLabel == "Judgment given")
  let (distinct, shared) := countUniqueAndSharedCitations (dockets.flatMap (·.citations))
  ⟨decided.length, distinct, shared, dockets.countP (·.citations.length > 1),
    dockets.countP (·.hasUnparsedCitation), decided.countP (·.citations.isEmpty),
    decided.countP (!·.hasJudgmentDate), decided.countP fun docket =>
      !docket.hasCourtPdf && ((htmlPages.binSearch docket.sitemapKey (· < ·)).isNone)⟩

end UKLaw.Judgments.SupremeCourtCatalogue
