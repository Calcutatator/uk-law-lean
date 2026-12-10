namespace UKAudit

/-- A balanced search tree over the identifiers used by one audit batch.
    Values 1 and 2 represent a published record and an ellipsis placeholder.
    A scope key says the inventory has records of that division kind in the act. -/
inductive Inventory where
  | empty
  | entry (left : Inventory) (key value : Nat) (right : Inventory)

def Inventory.lookup (inventory : Inventory) (wanted : Nat) : Nat :=
  match inventory with
  | .empty => 0
  | .entry left key value right =>
    if wanted < key then left.lookup wanted
    else if key < wanted then right.lookup wanted
    else value

def Inventory.ordered (inventory : Inventory) (lo hi : Nat) : Bool :=
  match inventory with
  | .empty => true
  | .entry left key _ right =>
    lo < key && key < hi && left.ordered lo key && right.ordered key hi

structure Query where
  target : Nat
  topLevel : Nat
  scope : Nat
  occurrences : Nat

inductive Outcome where
  | indexed
  | placeholder
  | nestedUnchecked
  | absentInIndex
  | noIndexForKind
deriving DecidableEq

def classify (inventory : Inventory) (query : Query) : Outcome :=
  let exact := inventory.lookup query.target
  let top := inventory.lookup query.topLevel
  if exact == 2 || top == 2 then .placeholder
  else if exact == 1 then .indexed
  else if top == 1 then .nestedUnchecked
  else if query.topLevel != 0 && inventory.lookup query.scope == 1 then .absentInIndex
  else .noIndexForKind

def issues (inventory : Inventory) (queries : List Query) : List (Nat × Outcome) :=
  queries.filterMap fun query =>
    match classify inventory query with
    | .indexed => none
    | outcome => some (query.target, outcome)

def weightedCounts (inventory : Inventory) (queries : List Query) : Nat × Nat × Nat × Nat × Nat :=
  queries.foldl (fun (indexed, placeholder, nested, absent, uncovered) query =>
    let k := query.occurrences
    match classify inventory query with
    | .indexed => (indexed + k, placeholder, nested, absent, uncovered)
    | .placeholder => (indexed, placeholder + k, nested, absent, uncovered)
    | .nestedUnchecked => (indexed, placeholder, nested + k, absent, uncovered)
    | .absentInIndex => (indexed, placeholder, nested, absent + k, uncovered)
    | .noIndexForKind => (indexed, placeholder, nested, absent, uncovered + k))
    (0, 0, 0, 0, 0)

end UKAudit
