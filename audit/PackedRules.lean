namespace UKAudit

/-- In each field, bit i records an inventory observation for query i. -/
structure Observations where
  exactPresent : Nat
  exactPlaceholder : Nat
  ancestorPresent : Nat
  ancestorPlaceholder : Nat
  indexedKind : Nat

def Observations.inRange (facts : Observations) (count : Nat) : Bool :=
  let bound := 2 ^ count
  facts.exactPresent < bound && facts.exactPlaceholder < bound &&
    facts.ancestorPresent < bound && facts.ancestorPlaceholder < bound &&
    facts.indexedKind < bound

structure Dispositions where
  indexed : Nat
  placeholder : Nat
  nestedUnchecked : Nat
  absentInIndex : Nat
  noIndexForKind : Nat
deriving DecidableEq

/-- The masks are the exact result for all the queried positions, in precedence order. -/
def classify (facts : Observations) (count : Nat) : Dispositions :=
  let all := 2 ^ count - 1
  let placeholder := facts.exactPlaceholder ||| facts.ancestorPlaceholder
  let indexed := facts.exactPresent &&& (all ^^^ placeholder)
  let unclassified := all ^^^ (placeholder ||| indexed)
  let nested := facts.ancestorPresent &&& unclassified
  let unclassified := unclassified ^^^ nested
  let absent := facts.indexedKind &&& unclassified
  ⟨indexed, placeholder, nested, absent, unclassified ^^^ absent⟩

/-- The packed calculation applies the same precedence rule at each query position. -/
theorem classify_at (facts : Observations) (count position : Nat) (inside : position < count) :
    let result := classify facts count
    (result.indexed.testBit position, result.placeholder.testBit position,
      result.nestedUnchecked.testBit position, result.absentInIndex.testBit position,
      result.noIndexForKind.testBit position) =
    if facts.exactPlaceholder.testBit position || facts.ancestorPlaceholder.testBit position then
      (false, true, false, false, false)
    else if facts.exactPresent.testBit position then (true, false, false, false, false)
    else if facts.ancestorPresent.testBit position then (false, false, true, false, false)
    else if facts.indexedKind.testBit position then (false, false, false, true, false)
    else (false, false, false, false, true) := by
  cases a : facts.exactPresent.testBit position <;>
    cases b : facts.exactPlaceholder.testBit position <;>
    cases c : facts.ancestorPresent.testBit position <;>
    cases d : facts.ancestorPlaceholder.testBit position <;>
    cases e : facts.indexedKind.testBit position <;>
    simp [classify, Nat.testBit_xor, inside, a, b, c, d, e]

def weighted (mask : Nat) (weights : List Nat) : Nat :=
  let rec go : Nat → Nat → List Nat → Nat
    | _, total, [] => total
    | remaining, total, weight :: rest =>
      go (remaining / 2) (total + (remaining % 2) * weight) rest
  go mask 0 weights

def weightedCounts (outcome : Dispositions) (weights : List Nat) : Nat × Nat × Nat × Nat × Nat :=
  (weighted outcome.indexed weights, weighted outcome.placeholder weights,
    weighted outcome.nestedUnchecked weights, weighted outcome.absentInIndex weights,
    weighted outcome.noIndexForKind weights)

end UKAudit
