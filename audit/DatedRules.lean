import CorpusRules

namespace UKAudit.Dated

inductive Availability where
  | present
  | omitted
  | prospective
  | inactive
  | conflicting
  | absentInEdition
  | snapshotMissing
  | noTarget
  | unsupportedPointer
  | otherEdition
deriving DecidableEq

inductive Pointer where
  | sameEdition
  | noTarget
  | unsupported
  | otherEdition
deriving DecidableEq

structure Endpoint where
  pointer : Pointer
  completeItem : Nat
  path : List Nat

def explicit : Nat → Option Availability
  | 1 => some .present
  | 2 => some .omitted
  | 3 => some .prospective
  | 4 => some .inactive
  | 5 => some .conflicting
  | _ => none

/-- An omitted, prospective or inactive ancestor limits whether a child can resolve. -/
def restrictedAncestor (inventory : Inventory) (keys : List Nat) : Option Availability :=
  keys.findSome? fun key =>
    match explicit (inventory.lookup key) with
    | some .present => none
    | state => state

def resolve (inventory : Inventory) (row : Endpoint) : Availability :=
  match row.pointer with
  | .noTarget => .noTarget
  | .unsupported => .unsupportedPointer
  | .otherEdition => .otherEdition
  | .sameEdition =>
    match row.path with
    | [] => .noTarget
    | key :: ancestors =>
      (explicit (inventory.lookup key)).orElse (fun _ => restrictedAncestor inventory ancestors)
        |>.getD (if inventory.lookup row.completeItem == 1 then .absentInEdition else .snapshotMissing)

def outcomes (inventory : Inventory) (rows : List Endpoint) : List Availability :=
  rows.map (resolve inventory)

end UKAudit.Dated
