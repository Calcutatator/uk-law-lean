import Std

namespace EnvironmentWater
set_option maxRecDepth 8192
set_option maxHeartbeats 0

inductive Territory where
  | england | wales | scotland | northernIreland
deriving DecidableEq, BEq

inductive Prior where
  | keep | wholeStarted | fullyStartedBy | noWholeAuthorityLocated
deriving DecidableEq, BEq

inductive Target where
  | industry | resources | drainage | welsh | water03 | water14 | mixed88 | reserved
deriving DecidableEq, BEq

/-- Only over the reviewed text, with the three reserved addresses and mixed scopes preserved. -/
def target (path : List String) : Target :=
  match path with
  | ["schedule", "13"] => .industry
  | "section" :: n :: rest =>
    if ["78","79","80","81","82","83","85"].contains n then .industry
    else if n == "86" && [["1"],["2"],["3"],["4"],["5"],["6"]].contains rest then .industry
    else if n == "88" then
      match rest with
      | [] => .mixed88
      | ["1"] => .resources
      | ["2"] => .water03
      | ["3"] => .water14
      | _ => .reserved
    else if ["94","96","97"].contains n then .drainage
    else if n == "95" then .welsh
    else .reserved
  | _ => .reserved

def excludes (t : Target) (r : Territory) : Bool :=
  match t with
  | .industry | .resources | .drainage | .welsh => r == .scotland || r == .northernIreland
  | .water03 | .water14 | .mixed88 => r == .northernIreland
  | .reserved => false

theorem noEnglandOrWalesExclusions (t : Target) :
    excludes t .england = false ∧ excludes t .wales = false := by cases t <;> decide

theorem exceptions :
    excludes (target ["section", "86", "7"]) .northernIreland = false ∧
    excludes (target ["section", "86"]) .scotland = false ∧
    excludes (target ["section", "87"]) .scotland = false ∧
    excludes (target ["section", "88", "1"]) .scotland = true ∧
    excludes (target ["section", "88", "2"]) .scotland = false ∧
    excludes (target ["section", "88", "3"]) .scotland = false ∧
    excludes (target ["section", "88", "3"]) .northernIreland = true := by decide +kernel

def rows : List (List String × List Prior) := [
  (["schedule", "13"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "78"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "1"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "2"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "2", "a"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "2", "b"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "2", "c"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "2", "c", "i"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "2", "c", "ii"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "2", "d"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "2", "e"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "2", "f"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "3"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "4"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "4", "a"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "4", "b"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "4", "b", "i"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "4", "b", "ii"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "5"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "5", "a"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "5", "b"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "5", "c"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "5", "d"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "5", "d", "i"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "5", "d", "ii"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "5", "e"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "5", "f"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "6"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "78", "7"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "79"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "80"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "80", "1"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "81"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "82"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "82", "1"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "82", "2"], [.keep, .keep, .fullyStartedBy, .fullyStartedBy]),
  (["section", "83"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "85"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "86"], [.keep, .keep, .keep, .keep]),
  (["section", "86", "1"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "86", "2"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "86", "3"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "86", "4"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "86", "5"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "86", "6"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "86", "7"], [.keep, .keep, .keep, .keep]),
  (["section", "87"], [.keep, .keep, .keep, .keep]),
  (["section", "88"], [.keep, .keep, .keep, .wholeStarted]),
  (["section", "88", "1"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "88", "2"], [.keep, .keep, .keep, .wholeStarted]),
  (["section", "88", "3"], [.keep, .keep, .keep, .wholeStarted]),
  (["section", "94"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "94", "1"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "94", "2"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "94", "3"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "94", "4"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "95"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "95", "1"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "95", "2"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "95", "2", "a"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "95", "2", "b"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "95", "2", "b", "i"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "95", "2", "b", "ii"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "95", "2", "b", "iii"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "95", "3"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "96"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "96", "1"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "96", "2"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "96", "3"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "96", "4"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "96", "4", "a"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "96", "4", "b"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "96", "5"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "96", "6"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "96", "6", "a"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "96", "6", "b"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "96", "6", "c"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "96", "7"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "96", "8"], [.keep, .keep, .noWholeAuthorityLocated, .noWholeAuthorityLocated]),
  (["section", "97"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "97", "1"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "97", "2"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "97", "3"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "97", "4"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "97", "4", "a"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "97", "4", "b"], [.keep, .keep, .wholeStarted, .wholeStarted]),
  (["section", "97", "5"], [.keep, .keep, .wholeStarted, .wholeStarted])]

def regions : List Territory := [.england, .wales, .scotland, .northernIreland]

theorem exactDecisions :
    rows.length = 87 ∧
    rows.all (fun r => (r.2.map (· != .keep)) == regions.map (excludes (target r.1))) = true := by
  decide +kernel

def count (p : Prior) := (rows.flatMap Prod.snd).count p

theorem reconciled :
    count .wholeStarted = 49 ∧ count .fullyStartedBy = 2 ∧
    count .noWholeAuthorityLocated = 114 ∧ count .keep = 183 := by decide +kernel

end EnvironmentWater
