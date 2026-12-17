import UKLaw.Interpretation.PrimaryInventory

open Std.Time UKLaw.Interpretation.Scope UKLaw.Interpretation.PrimaryInventory

private def parseDate (value : String) : Option PlainDate := do
  let [y, m, d] := value.splitOn "-" | none
  let year ← y.toNat?
  let m ← m.toNat?
  let d ← d.toNat?
  let month : Month.Ordinal ← Std.Time.Internal.Bounded.ofInt? (Int.ofNat m)
  let day : Day.Ordinal ← Std.Time.Internal.Bounded.ofInt? (Int.ofNat d)
  if year == 0 then none else PlainDate.ofYearMonthDay? (.ofInt (Int.ofNat year)) month day

private def parseChurch (value : String) : Option ChurchMaker :=
  match value with
  | "general_synod" => some .generalSynod
  | "church_assembly" => some .churchAssembly
  | "-" => some .unverified
  | _ => none

private def evaluate (line : String) : Option String := do
  let [id, identity, date, maker] := line.splitOn "\t" | none
  if id.isEmpty then none else do
    let confirmed ← match identity with
      | "1" => some true
      | "0" => some false
      | _ => none
    let assent ← if date == "-" then some .unverified
      else if date.length == 4 then do
        let year ← date.toNat?
        if year > 0 then some (.withinYear (.ofInt (Int.ofNat year))) else none
      else (parseDate date).map LegislativeMoment.day
    let church ← parseChurch maker
    pure s!"{id}\t{routeName (registeredRoute id confirmed assent church)}"

def main : IO Unit := do
  let stdin ← IO.getStdin
  let stdout ← IO.getStdout
  let mut count := 0
  repeat
    let line ← stdin.getLine
    if line.isEmpty then break
    count := count + 1
    match evaluate line.trimAsciiEnd.toString with
    | some result => stdout.putStrLn result
    | none => throw <| IO.userError s!"Invalid input at line {count}"
