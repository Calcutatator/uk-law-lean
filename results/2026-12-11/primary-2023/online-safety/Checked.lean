import UKLaw.Interpretation.ProvisionLifecycle

/-!
Online Safety Act 2023. Historical starts for the addresses that the
11 December 2026 territory profiles left open. A section or paragraph
address carries at most its first three lower components. Results are
historical and say nothing about present force.
-/
namespace UKLaw.Legislation.OnlineSafety2023

open Std.Time UKLaw.Interpretation.ProvisionLifecycle

def assent : PlainDate := ⟨2023, 10, 26, by decide +kernel⟩
def firstOrder : PlainDate := ⟨2023, 11, 22, by decide +kernel⟩
def january : PlainDate := ⟨2024, 1, 10, by decide +kernel⟩
def april : PlainDate := ⟨2024, 4, 1, by decide +kernel⟩
def mediaAct : PlainDate := ⟨2024, 8, 23, by decide +kernel⟩
def pornography : PlainDate := ⟨2025, 1, 17, by decide +kernel⟩
def dataResearch : PlainDate := ⟨2025, 8, 20, by decide +kernel⟩
def dataChildDeath : PlainDate := ⟨2025, 9, 30, by decide +kernel⟩
def priorityOffences : PlainDate := ⟨2026, 1, 8, by decide +kernel⟩
def csea : PlainDate := ⟨2026, 4, 7, by decide +kernel⟩
def crimeAssent : PlainDate := ⟨2026, 4, 29, by decide +kernel⟩
def crimeLater : PlainDate := ⟨2026, 6, 29, by decide +kernel⟩
def crimeNovember : PlainDate := ⟨2026, 11, 6, by decide +kernel⟩
def november : PlainDate := ⟨2026, 11, 11, by decide +kernel⟩

inductive Address
  | sec (n : Nat) (letter : String) (path : List String)
  | sch (n : Nat) (para : String) (path : List String)
deriving Repr, DecidableEq

inductive Clock
  | exact (day : PlainDate)
  | upper (day : PlainDate)
  | reserved
deriving Repr, DecidableEq

def under (p q : List String) : Bool := q.isPrefixOf p

/-- Words inserted by later enactments: CPA 2026 s.100, 109, 247(3)(b), 248,
    Sch. 13 para. 24, s.104(5)(b), 106(7), 107(5); CWSA 2026 s.70; DUAA 2025 s.124, 125;
    Media Act 2024 Sch. 7 para. 5; SI 2025/1352. -/
def insertion : Address → Option Clock
  | .sec n l p =>
    if l == "A" then
      some (if n == 20 || n == 31 || n == 217 then .exact crimeLater
        else if n == 214 || n == 216 then .exact crimeAssent
        else if n == 154 then .upper dataResearch else .reserved)
    else if (n == 10 && (under p ["3A"] || under p ["3B"] || under p ["5", "b"])) ||
        (n == 21 && under p ["2A"]) || (n == 27 && (under p ["3A"] || under p ["3B"])) ||
        (n == 32 && under p ["2A"]) || (n == 59 && under p ["10A"]) ||
        (n == 133 && (under p ["4", "ca"] || under p ["7A"] || under p ["7B"])) ||
        (n == 138 && under p ["3A"]) || (n == 101 && under p ["H1"]) ||
        (n == 225 && under p ["1", "ga"]) then some (.exact crimeLater)
    else if n == 225 && (under p ["1", "ea"] || under p ["1", "fa"]) then some (.exact crimeAssent)
    else if n == 10 && under p ["5", "a"] then some .reserved
    else if (n == 100 && under p ["8A"]) || (n == 109 && (under p ["6A"] || under p ["6B"])) ||
        (n == 110 && under p ["6A"]) || (n == 225 && under p ["10", "ca"]) ||
        (n == 101 && ["5A", "A1", "B1", "C1", "D1", "E1", "F1", "G1"].any (under p [·])) ||
        (n == 102 && ["5A", "5B", "5C", "9A"].any (under p [·])) || (n == 102 && under p ["3", "ca"])
      then some (.upper dataChildDeath)
    else if n == 225 && (under p ["8", "a"] || under p ["8", "b"]) then some (.upper dataResearch)
    else if n == 80 && under p ["6A"] then some (.exact mediaAct)
    else none
  | .sch n q p =>
    if n != 7 then none
    else if q == "2A" || (q == "28A" && (under p ["a"] || under p ["b"])) then some (.exact priorityOffences)
    else if q == "28A" && (under p ["c"] || under p ["d"]) then some (.exact crimeLater)
    else if q == "28A" then some .reserved
    else if q == "29" && ["a", "b", "c", "d"].any (under p [·]) then some (.exact crimeNovember)
    else none

/-- SI 2023/1420 reg.2 whole-section entries for the reviewed sections. -/
def januaryWhole (n : Nat) : Bool :=
  (24 ≤ n && n ≤ 33) || n == 77 || n == 78 || (130 ≤ n && n ≤ 150) ||
    [152, 153, 155, 156, 157, 158, 159, 161, 163, 164].contains n

def excepted (n : Nat) (p : List String) : Bool :=
  match n with
  | 7 => p == [] || p == ["5"] || p == ["5", "f"]
  | 20 => p == [] || p == ["7"] || p == ["7", "b"]
  | 21 => p == [] || p == ["6"] || p == ["6", "c"] || p == ["9"] || p == ["9", "b"]
  | 100 => p == [] || p == ["6"] || p == ["6", "a"] || ["ii", "iii", "iv"].any (p == ["6", "a", ·])
  | 104 => p == [] || p == ["13"] || p == ["13", "a"] || ["xi", "xii", "xiii"].any (p == ["13", "a", ·])
  | 120 => p == [] || p == ["2"] || p == ["2", "a"]
  | _ => false

def sectionClock (n : Nat) (p : List String) : Clock :=
  let first := p.head?.getD ""
  if n == 6 || (55 ≤ n && n ≤ 63) || n == 98 || n == 99 then .exact assent
  else if n == 41 || n == 52 || n == 53 then
    if p == [] then .upper january
    else if (n == 41 && first == "4") || (n == 52 && (first == "1" || first == "2")) ||
        (n == 53 && first == "2") then .exact january
    else .exact assent
  else if n == 193 then if p == [] || p == ["2"] || p == ["2", "b"] then .reserved else .exact assent
  else if n == 154 then .upper january
  else if n == 114 then
    if p == [] then .upper january else if first == "2" || first == "7" then .exact firstOrder else .exact january
  else if n == 80 then if p == [] then .upper january else if first == "4" then .exact assent else .exact january
  else if n == 100 && (under p ["6", "a", "v"]) then .exact november
  else if n == 100 && (under p ["6", "a", "vii"]) then .exact pornography
  else if n == 104 && (under p ["13", "a", "xiv"]) then .exact november
  else if n == 104 && (under p ["13", "a", "xvi"]) then .exact pornography
  else if [7, 20, 21, 100, 104, 120].contains n then if excepted n p then .reserved else .exact january
  else if n == 23 then if p == [] || first == "11" then .reserved else .exact january
  else if n == 10 then .exact january
  else if n == 66 then if first == "1" || first == "2" then .exact csea else .reserved
  else if n == 72 then if ["1", "10", "11"].contains first then .exact january else .reserved
  else if n == 102 then .upper april
  else if n == 136 && (p == [] || p == ["2"]) then .upper pornography
  else if n == 136 && under p ["2", "b"] then .exact pornography
  else if n == 138 && (p == [] || p == ["2"]) then .upper pornography
  else if n == 138 && (under p ["2", "c"] || under p ["2", "d"]) then .exact pornography
  else if n == 162 then if p == [] || ["7", "8", "9", "10"].contains first then .reserved else .exact january
  else if januaryWhole n then .exact january
  else .reserved

def scheduleClock (n : Nat) (q : String) : Clock :=
  if [5, 6, 7].contains n then .exact assent
  else if n == 8 then
    if ["", "11", "13", "29"].contains q then .reserved
    else if q == "12" then .exact csea
    else if q == "14" || q == "30" then .exact november
    else .exact january
  else .reserved

def timing (a : Address) : Clock :=
  match insertion a with
  | some c => c
  | none =>
    match a with
    | .sec n l p => if l == "" then sectionClock n p else .reserved
    | .sch n q _ => scheduleClock n q

/-- Section 239(1). No reviewed address falls within section 239(2) to (6). -/
def result (day : PlainDate) (a : Address) : StartReading :=
  match timing a with
  | .exact d => readStart day .insidePublishedExtent [d] []
  | .upper d => readStart day .insidePublishedExtent [] [d]
  | .reserved => .noWholeAuthorityLocated

end UKLaw.Legislation.OnlineSafety2023

open UKLaw.Legislation.OnlineSafety2023
private def snapshot : Std.Time.PlainDate := ⟨2026, 12, 11, by decide +kernel⟩

example : 7404 + 2064 = 9468 := by decide +kernel
example : result snapshot (.sch 5 "" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["e"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["f"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["g"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["h"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["j"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["k"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["l"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["m"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["n"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["o"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" ["p"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "1" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "2" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "3" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "3" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "3" ["c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "3" ["d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "3" ["e"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "3" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "4" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "4" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "4" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 5 "4" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "1" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "10" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "10" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "10" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "11" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "11" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "11" ["c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "11" ["d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "11" ["e"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "11" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "12" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "12" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "12" ["c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "12" ["d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "12" ["e"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "12" ["f"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "12" ["g"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "12" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "13" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "13" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "13" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "13" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "2" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "3" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "4" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "5" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "5" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "5" ["c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "5" ["d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "5" ["e"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "5" ["f"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "5" ["g"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "5" ["h"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "5" ["i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "5" ["j"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "5" ["k"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "5" ["l"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "5" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "6" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "6" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "6" ["c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "6" ["d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "6" ["e"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "6" ["f"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "6" ["g"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "6" ["h"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "6" ["i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "6" ["j"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "6" ["k"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "6" ["l"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "6" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "7" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "8" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "9" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "9" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "9" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 6 "9" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "1" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "10" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "10" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "10" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "11" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "12" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "12" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "12" ["c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "12" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "13" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "14" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "15" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "15" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "15" ["c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "15" ["d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "15" ["e"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "15" ["f"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "15" ["g"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "15" ["h"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "15" ["i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "15" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "16" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "16" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "16" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "17" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "17" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "17" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "18" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "18" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "18" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "19" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "19" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "19" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "2" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "20" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "20" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "20" ["c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "20" ["d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "20" ["e"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "20" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "21" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "22" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "22" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "22" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "23" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "23" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "23" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "24" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "25" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "26" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "27" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "27" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "27" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "28" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "28" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "28" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "28A" ["a"]) = .wholeStarted priorityOffences := by decide +kernel
example : result snapshot (.sch 7 "28A" ["b"]) = .wholeStarted priorityOffences := by decide +kernel
example : result snapshot (.sch 7 "28A" ["c"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sch 7 "28A" ["d"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sch 7 "29" ["a"]) = .wholeStarted crimeNovember := by decide +kernel
example : result snapshot (.sch 7 "29" ["b"]) = .wholeStarted crimeNovember := by decide +kernel
example : result snapshot (.sch 7 "29" ["c"]) = .wholeStarted crimeNovember := by decide +kernel
example : result snapshot (.sch 7 "29" ["d"]) = .wholeStarted crimeNovember := by decide +kernel
example : result snapshot (.sch 7 "29" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "2A" []) = .wholeStarted priorityOffences := by decide +kernel
example : result snapshot (.sch 7 "3" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "30" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "31" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "32" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "32" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "32" ["c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "32" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "33" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "33" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "33" ["c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "33" ["d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "33" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "34" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "35" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "35" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "35" ["c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "35" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "36" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "36" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "36" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "37" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "38" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "39" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "39" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "39" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "39" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "4" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "4" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "4" ["c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "4" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "5" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "5" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "5" ["c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "5" ["d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "5" ["e"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "5" ["f"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "5" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "6" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "7" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "7" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "7" ["c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "7" ["d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "7" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "8" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "8" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "8" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "9" ["a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "9" ["b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 7 "9" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 8 "1" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "10" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "12" []) = .wholeStarted csea := by decide +kernel
example : result snapshot (.sch 8 "15" ["a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "15" ["b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "15" ["c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "15" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "16" ["a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "16" ["b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "16" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "17" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "18" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "19" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "2" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "20" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "21" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "22" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "23" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "24" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "25" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "26" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "27" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "28" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "3" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "31" ["a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "31" ["b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "31" ["c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "31" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "32" ["a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "32" ["b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "32" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "33" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "34" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "35" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "36" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "37" ["a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "37" ["b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "37" ["c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "37" ["d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "37" ["e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "37" ["f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "37" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "38" ["a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "38" ["b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "38" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "39" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "4" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "40" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "41" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "41" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "41" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "41" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "41" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "42" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "5" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "6" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "7" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "8" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sch 8 "9" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 10 "" ["3A", "a"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 10 "" ["3A", "b"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 10 "" ["3A"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 10 "" ["3B", "a"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 10 "" ["3B", "b", "i"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 10 "" ["3B", "b", "ii"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 10 "" ["3B", "b"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 10 "" ["3B"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 10 "" ["5", "b"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 100 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["10"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["5", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["5", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["5", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "a", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "a", "vi"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "d", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "d", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "e", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "e", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "f", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "f", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "g"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "h"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "j"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "k"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "l"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "m"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "n"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 100 "" ["8A"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 100 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 101 "" ["5A"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["A1", "a"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["A1", "b"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["A1"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["B1", "a"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["B1", "b"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["B1", "c"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["B1", "d"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["B1"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["C1", "a"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["C1", "b"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["C1"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["D1"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["E1", "a"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["E1", "b"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["E1"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["F1", "a"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["F1", "b"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["F1"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["G1"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 101 "" ["H1"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 102 "" ["1"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["10"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["11", "a"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["11", "b"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["11"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["2"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["3", "a"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["3", "b"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["3", "c"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["3", "ca"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 102 "" ["3", "d"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["3"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["4"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["5"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["5A", "a"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 102 "" ["5A", "b"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 102 "" ["5A", "c"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 102 "" ["5A", "d", "i"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 102 "" ["5A", "d", "ii"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 102 "" ["5A", "d"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 102 "" ["5A", "e"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 102 "" ["5A"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 102 "" ["5B"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 102 "" ["5C", "a"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 102 "" ["5C", "b"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 102 "" ["5C"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 102 "" ["6"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["7", "a"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["7", "b"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["7"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["8", "a"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["8", "b"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["8"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["9"]) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 102 "" ["9A"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 102 "" []) = .fullyStartedBy april := by decide +kernel
example : result snapshot (.sec 104 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["1", "b", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["1", "b", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["10", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["10", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["10"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["11"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["12", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["12", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["12"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "a", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "a", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "a", "iii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "a", "iv"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "a", "ix"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "a", "v"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "a", "vi"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "a", "vii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "a", "viii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "a", "x"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "a", "xv"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["6", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["6", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["7", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["7", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["7", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 104 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 109 "" ["6A", "a"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 109 "" ["6A", "b"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 109 "" ["6A"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 109 "" ["6B"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 110 "" ["6A", "a"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 110 "" ["6A", "b"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 110 "" ["6A"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 114 "" []) = .fullyStartedBy january := by decide +kernel
example : result snapshot (.sec 120 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 120 "" ["1", "b", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 120 "" ["1", "b", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 120 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 120 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 120 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 120 "" ["2", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 120 "" ["2", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 120 "" ["2", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 120 "" ["2", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 120 "" ["2", "g"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 120 "" ["2", "h"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 120 "" ["2", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["10"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["11", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["11", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["11", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["11"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["6", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["6", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["7", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["7", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["7", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["7", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["7", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["8", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["8", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 130 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 131 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 131 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 131 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 131 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 131 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 131 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 131 "" ["3", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 131 "" ["3", "d", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 131 "" ["3", "d", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 131 "" ["3", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 131 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 131 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 132 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 132 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 132 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 132 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 132 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 132 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 132 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 132 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 132 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 132 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 132 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 132 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["10"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["4", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["4", "ca"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 133 "" ["4", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["4", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["4", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["4", "g"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["4", "h"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["4", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["7", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["7", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["7A"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 133 "" ["7B", "a"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 133 "" ["7B", "b"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 133 "" ["7B"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 133 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["9", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["9", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["9", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 133 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 134 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 134 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 134 "" ["1", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 134 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 134 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 134 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 134 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 134 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 134 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 134 "" ["3", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 134 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 134 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 134 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 134 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" ["4", "b", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" ["4", "b", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" ["5", "a", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" ["5", "a", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 135 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["10"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["11"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["2"]) = .fullyStartedBy pornography := by decide +kernel
example : result snapshot (.sec 136 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["5", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["5", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["6", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["6", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["8", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["8", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["8", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["8", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["8", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["8", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["8", "g"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["8", "h"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["8", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 136 "" []) = .fullyStartedBy pornography := by decide +kernel
example : result snapshot (.sec 137 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["5", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["5", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["5", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["5", "g"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["8", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["8", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["8", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["8", "d", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["8", "d", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["8", "d", "iii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["8", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 137 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 138 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 138 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 138 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 138 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 138 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 138 "" ["2"]) = .fullyStartedBy pornography := by decide +kernel
example : result snapshot (.sec 138 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 138 "" ["3A"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 138 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 138 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 138 "" ["4", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 138 "" ["4", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 138 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 138 "" []) = .fullyStartedBy pornography := by decide +kernel
example : result snapshot (.sec 139 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["1", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["1", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["4", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["4", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["4", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["4", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 139 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" ["6", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" ["6", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" ["6", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 140 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["10"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["11"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["7", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["7", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["7", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 141 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["2", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["2", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["2", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["2", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["3", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["3", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["3", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["3", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["3", "g"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["3", "h"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["7", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["7", "b", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["7", "b", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["7", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 142 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 143 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["10"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["11"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["12", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["12", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["12", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["12", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["12"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["13", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["13", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["13", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["13"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["3", "c", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["3", "c", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["3", "c", "iii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["3", "c", "iv"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["3", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["5", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["5", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["5", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["5", "g"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["6", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["6", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["6", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["6", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["6", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["7", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["7", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["7", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["8", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["8", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["8", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["8", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["8", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["9", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["9", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 144 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["5", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["5", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["5", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["5", "g"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["6", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["6", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["6", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["6", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["6", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["7", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["7", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 145 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["1", "b", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["1", "b", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["10"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["11", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["11", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["11"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["12"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["3", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["3", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["3", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["3", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["3", "g"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["4", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["4", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["4", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["6", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["6", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["6", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["6", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["6", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["7", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["7", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["7", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 146 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["1", "b", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["1", "b", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["3", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["3", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["3", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["3", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["3", "g"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["4", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["4", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["4", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["4", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 147 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 148 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 148 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 148 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 148 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 148 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 148 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 148 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 148 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 148 "" ["3", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 148 "" ["3", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 148 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 148 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["1", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["1", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 149 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["1", "a", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["1", "a", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["1", "a", "iii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["1", "a", "iv"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["10"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["11", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["11", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["11", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["11"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["12", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["12", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["12"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["2", "a", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["2", "a", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["4", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["4", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["4", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["7", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["7", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["8", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["8", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["9", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["9", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 150 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 152 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 152 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 152 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 152 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 152 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 152 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 152 "" ["3", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 152 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 152 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 152 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 152 "" ["4", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 152 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 152 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 152 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 153 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 153 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 153 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 153 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 153 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 154 "" ["1"]) = .fullyStartedBy january := by decide +kernel
example : result snapshot (.sec 154 "" ["2"]) = .fullyStartedBy january := by decide +kernel
example : result snapshot (.sec 154 "" ["3"]) = .fullyStartedBy january := by decide +kernel
example : result snapshot (.sec 154 "" []) = .fullyStartedBy january := by decide +kernel
example : result snapshot (.sec 154 "A" ["1"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["2", "a"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["2", "b"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["2", "c"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["2", "d"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["2", "e"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["2", "f"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["2", "g"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["2", "h"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["2", "i"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["2", "j"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["2", "k"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["2"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["3", "a"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["3", "b"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["3", "c"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["3", "d"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["3"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["4", "a"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["4", "b"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["4", "c"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["4"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["5", "a"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["5", "b"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["5", "c"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["5", "d"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["5"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["6", "a"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["6", "b"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["6"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["7", "a"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["7", "b"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["7", "c"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["7", "d"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["7", "e"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["7"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["8", "a"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["8", "b", "i"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["8", "b", "ii"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["8", "b"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" ["8"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 154 "A" []) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 155 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 155 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 155 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 155 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 155 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 155 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 155 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 156 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["1", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["6", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["6", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["7", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["7", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 157 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["10"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["4", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["4", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["7", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["7", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 158 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 159 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 159 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 159 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 159 "" ["2", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 159 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 159 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 159 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 159 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 159 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 159 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 159 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 161 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 161 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 161 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 161 "" ["2", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 161 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 161 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 161 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 161 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 161 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 161 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 162 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 162 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 162 "" ["1", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 162 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 162 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 162 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 162 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 162 "" ["3", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 162 "" ["3", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 162 "" ["3", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 162 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 162 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 162 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 162 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 163 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 163 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 163 "" ["1", "c", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 163 "" ["1", "c", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 163 "" ["1", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 163 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 163 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 163 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 163 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["5", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["5", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["5", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["5", "g"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["5", "h"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 164 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 193 "" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 193 "" ["2", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 193 "" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 193 "" ["4"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 20 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 20 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 20 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 20 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 20 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 20 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 20 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 20 "" ["5", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 20 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 20 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 20 "" ["7", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 20 "A" ["1"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 20 "A" ["2", "a"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 20 "A" ["2", "b", "i"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 20 "A" ["2", "b", "ii"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 20 "A" ["2", "b"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 20 "A" ["2", "c", "i"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 20 "A" ["2", "c", "ii"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 20 "A" ["2", "c"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 20 "A" ["2", "d"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 20 "A" ["2", "e"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 20 "A" ["2", "f"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 20 "A" ["2"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 20 "A" ["3"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 20 "A" []) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 21 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["2", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["2A", "a"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 21 "" ["2A", "b"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 21 "" ["2A"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 21 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["4", "b", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["4", "b", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["4", "b", "iii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["4", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["4", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["4", "e", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["4", "e", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["4", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["5", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["5", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["6", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["6", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["6", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["6", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 21 "" ["9", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 214 "A" ["1", "a"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["1", "b"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["1"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["10", "a"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["10", "b"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["10"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["11"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["12"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["2"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["3", "a"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["3", "b"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["3", "c"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["3"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["4", "a"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["4", "b"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["4", "c", "i"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["4", "c", "ii"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["4", "c", "iii"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["4", "c", "iv"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["4", "c"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["4"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["5"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["6", "a"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["6", "b"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["6"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["7", "a"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["7", "b"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["7", "c"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["7", "d"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["7", "e"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["7", "f"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["7"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["8"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["9", "a"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["9", "b"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" ["9"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 214 "A" []) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["1", "a"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["1", "b"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["1"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["10", "a"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["10", "b"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["10"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["11"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["12", "a"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["12", "b"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["12"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["13"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["14", "a"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["14", "b"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["14"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["15", "a"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["15", "b"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["15", "c"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["15", "d"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["15"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["16"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["17"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["2"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["3", "a"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["3", "b"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["3", "c"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["3"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["4", "a"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["4", "b"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["4", "c"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["4"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["5"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["6"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["7"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["8", "a"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["8", "b"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["8", "c", "i"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["8", "c", "ii"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["8", "c"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["8", "d"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["8", "e"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["8"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" ["9"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 216 "A" []) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 217 "A" ["1", "a"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 217 "A" ["1", "b"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 217 "A" ["1"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 217 "A" ["2"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 217 "A" ["3"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 217 "A" ["4"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 217 "A" ["5"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 217 "A" []) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 225 "" ["1", "ea"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 225 "" ["1", "fa"]) = .wholeStarted crimeAssent := by decide +kernel
example : result snapshot (.sec 225 "" ["1", "ga"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 225 "" ["10", "ca"]) = .fullyStartedBy dataChildDeath := by decide +kernel
example : result snapshot (.sec 225 "" ["8", "a"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 225 "" ["8", "b"]) = .fullyStartedBy dataResearch := by decide +kernel
example : result snapshot (.sec 23 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["10"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["4", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["4", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["6", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["6", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 23 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["2", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["2", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["2", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["2", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 24 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 25 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 25 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 25 "" ["1", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 25 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 25 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 25 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 25 "" ["2", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 25 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 25 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" ["5", "a", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" ["5", "a", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" ["5", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" ["7", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" ["7", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 26 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["10", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["10", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["10"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["11"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["12"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["3A", "a"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 27 "" ["3A", "b"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 27 "" ["3A"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 27 "" ["3B", "a"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 27 "" ["3B", "b", "i"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 27 "" ["3B", "b", "ii"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 27 "" ["3B", "b"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 27 "" ["3B"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 27 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["4", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["4", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["4", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["4", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 27 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["5", "a", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["5", "a", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["5", "a", "iii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["5", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["5", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["5", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["7", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["7", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 28 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["4", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["4", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["4", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["4", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 29 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 30 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 30 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 30 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 30 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 30 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 30 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 30 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 30 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 30 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 30 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 30 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 31 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 31 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 31 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 31 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 31 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 31 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 31 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 31 "" ["5", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 31 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 31 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 31 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 31 "A" ["1"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 31 "A" ["2", "a"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 31 "A" ["2", "b", "i"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 31 "A" ["2", "b", "ii"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 31 "A" ["2", "b"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 31 "A" ["2", "c", "i"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 31 "A" ["2", "c", "ii"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 31 "A" ["2", "c"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 31 "A" ["2", "d"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 31 "A" ["2", "e"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 31 "A" ["2", "f"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 31 "A" ["2"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 31 "A" ["3"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 31 "A" []) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 32 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["2", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["2A", "a"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 32 "" ["2A", "b"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 32 "" ["2A"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 32 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["4", "b", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["4", "b", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["4", "b", "iii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["4", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["4", "d", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["4", "d", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["4", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["5", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 32 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 33 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 33 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 33 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 33 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 33 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 41 "" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["10", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["10", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["10", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["10", "d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["10", "e"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["10", "f"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["10", "g"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["10"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["5", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["5", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["5", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["5"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6", "d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6", "e"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6", "f", "i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6", "f", "ii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6", "f"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6", "g"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6", "h"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6", "i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6", "j"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6", "k"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6", "l"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6", "m"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["6"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["7"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["8", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["8", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["8", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["8", "d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["8", "e"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["8"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" ["9"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 41 "" []) = .fullyStartedBy january := by decide +kernel
example : result snapshot (.sec 52 "" []) = .fullyStartedBy january := by decide +kernel
example : result snapshot (.sec 53 "" ["1", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 53 "" ["1", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 53 "" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 53 "" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 53 "" ["4"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 53 "" []) = .fullyStartedBy january := by decide +kernel
example : result snapshot (.sec 55 "" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["10", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["10", "b", "i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["10", "b", "ii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["10", "b", "iii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["10", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["10"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["11"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["12"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["2", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["2", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["2", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["2", "d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["2", "e"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["2", "f"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["2", "g"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["3", "a", "i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["3", "a", "ii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["3", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["3", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["4", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["4", "b", "i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["4", "b", "ii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["4", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["4"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["5", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["5", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["5", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["5"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["6"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["7", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["7", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["7"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["8"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" ["9"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 55 "" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["1", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["1", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["1", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["1", "d", "i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["1", "d", "ii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["1", "d", "iii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["1", "d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["2", "a", "i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["2", "a", "ii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["2", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["2", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["2", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["2", "d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["2", "e"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["2", "f"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["2", "g", "i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["2", "g", "ii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["2", "g"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["3", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["3", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["4", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["4", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["4"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["5", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["5", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["5"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" ["6"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 56 "" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 57 "" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 57 "" ["2", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 57 "" ["2", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 57 "" ["2", "c", "i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 57 "" ["2", "c", "ii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 57 "" ["2", "c", "iii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 57 "" ["2", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 57 "" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 57 "" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 57 "" ["4"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 57 "" ["5", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 57 "" ["5", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 57 "" ["5"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 57 "" ["6"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 57 "" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 58 "" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 58 "" ["2", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 58 "" ["2", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 58 "" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 58 "" ["3", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 58 "" ["3", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 58 "" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 58 "" ["4"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 58 "" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["10", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["10", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["10", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["10"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["10A"]) = .wholeStarted crimeLater := by decide +kernel
example : result snapshot (.sec 59 "" ["11"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["12"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["13"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["14", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["14", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["14"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["15"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["16"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["3", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["3", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["3", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["4", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["4", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["4"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["5", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["5", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["5", "c", "i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["5", "c", "ii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["5", "c", "iii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["5", "c", "iv"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["5", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["5"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["6", "a", "i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["6", "a", "ii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["6", "a", "iii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["6", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["6", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["6"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["7", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["7", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["7", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["7"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["8"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" ["9"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 59 "" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 6 "" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 6 "" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 6 "" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 6 "" ["4"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 6 "" ["5"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 6 "" ["6"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 6 "" ["7"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 6 "" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 60 "" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 60 "" ["2", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 60 "" ["2", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 60 "" ["2", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 60 "" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 60 "" ["3", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 60 "" ["3", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 60 "" ["3", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 60 "" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 60 "" ["4"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 60 "" ["5"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 60 "" ["6", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 60 "" ["6", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 60 "" ["6"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 60 "" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 61 "" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 61 "" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 61 "" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 61 "" ["4"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 61 "" ["5"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 61 "" ["6", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 61 "" ["6", "b", "i"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 61 "" ["6", "b", "ii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 61 "" ["6", "b", "iii"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 61 "" ["6", "b", "iv"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 61 "" ["6", "b", "v"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 61 "" ["6", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 61 "" ["6"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 61 "" ["7"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 61 "" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["10", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["10", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["10", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["10"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["11"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["12", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["12", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["12", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["12"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["13"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["14"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["2", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["2", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["2", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["2", "d"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["2", "e"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["2", "f"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["3", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["3", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["3", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["4"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["5"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["6", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["6", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["6"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["7", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["7", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["7", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["7"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["8"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["9", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["9", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" ["9"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 62 "" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 63 "" ["1", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 63 "" ["1", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 63 "" ["1", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 63 "" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 63 "" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 63 "" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 63 "" ["4"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 63 "" ["5"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 63 "" ["6"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 63 "" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 66 "" ["1"]) = .wholeStarted csea := by decide +kernel
example : result snapshot (.sec 66 "" ["2"]) = .wholeStarted csea := by decide +kernel
example : result snapshot (.sec 7 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["2", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["2", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["2", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["2", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["5", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["5", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["5", "g"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["5", "h"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["5", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["6", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["6", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["6", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["6", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 7 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 72 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 72 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 72 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 72 "" ["10"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 72 "" ["11"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["10", "a", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["10", "a", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["10", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["10", "b", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["10", "b", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["10", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["10"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["11"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["12"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["13"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["14"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["3", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["3", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["3", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["3", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["4", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["4", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["5", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["5", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["5", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["6"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["7"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["8"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" ["9"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 77 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["1", "a", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["1", "a", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["1", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["1", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["1", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["1"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["2", "a"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["2", "b"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["2", "c"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["2", "d", "i"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["2", "d", "ii"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["2", "d"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["2", "e"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["2", "f"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["2", "g"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["2"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["3"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["4"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" ["5"]) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 78 "" []) = .wholeStarted january := by decide +kernel
example : result snapshot (.sec 80 "" ["6A"]) = .wholeStarted mediaAct := by decide +kernel
example : result snapshot (.sec 80 "" []) = .fullyStartedBy january := by decide +kernel
example : result snapshot (.sec 98 "" ["1", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["1", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["1", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["10"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["11"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["12"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["3", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["3", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["4"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["5"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["6", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["6", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["6"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["7"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["8"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["9", "a"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["9", "b"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["9", "c"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" ["9"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 98 "" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 99 "" ["1"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 99 "" ["2"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 99 "" ["3"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 99 "" ["4"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 99 "" ["5"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 99 "" ["6"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 99 "" ["7"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 99 "" ["8"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 99 "" ["9"]) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sec 99 "" []) = .wholeStarted assent := by decide +kernel
example : result snapshot (.sch 1 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "1" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "10" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "10" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "10" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "10" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "11" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "12" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "13" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "14" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "15" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "16" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "17" ["a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "17" ["b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "17" ["c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "17" ["d"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "17" ["e"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "17" ["f"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "17" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "18" ["a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "18" ["b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "18" ["c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "18" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "19" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "2" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "2" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "2" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "2" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "2" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "20" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "21" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "22" ["a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "22" ["b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "22" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "23" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "24" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "25" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "26" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "27" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "28" ["a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "28" ["b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "28" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "29" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "3" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "3" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "3" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "30" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "31" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "32" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "33" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "34" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "35" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "36" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "36" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "36" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "36" ["a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "36" ["b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "36" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "37" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "38" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "39" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "4" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "4" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "4" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "4" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "40" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "41" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "42" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "43" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "44" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "45" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "46" ["a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "46" ["b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "46" ["c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "46" ["d"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "46" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "47" ["a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "47" ["b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "47" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "48" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "49" ["a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "49" ["b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "49" ["c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "49" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "5" ["a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "5" ["b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "5" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "50" ["a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "50" ["b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "50" ["c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "50" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "51" ["a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "51" ["b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "51" ["c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "51" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "6" ["a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "6" ["b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "6" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "7" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "7" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "7" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "7" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "8" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "8" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "8" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "8" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "8" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "9" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "9" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "9" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "9" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 1 "9" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "1" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "10" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "11" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "12" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "12" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "12" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "12" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "13" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "14" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "15" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "16" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "16" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "16" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "16" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "16" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "17" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "17" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "17" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "17" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "18" ["a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "18" ["b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "18" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "19" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "2" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "20" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "21" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "22" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "22" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "22" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "22" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "23" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "23" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "23" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "23" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "23" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "24" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "25" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "3" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "4" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "5" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "6" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "7" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "7" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "7" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "7" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "8" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 14 "9" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 16 "2" ["a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 16 "2" ["b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 2 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 2 "1" ["a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 2 "1" ["b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 2 "1" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 2 "2" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 2 "2" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 2 "2" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 2 "2" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 2 "3" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 2 "3" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 2 "3" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 2 "4" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 2 "5" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 7 "28A" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 8 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 8 "11" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 8 "13" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sch 8 "29" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 10 "" ["5", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "a", "ii"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "a", "iii"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "a", "iv"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 100 "" ["6", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 100 "" ["6"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 100 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "a", "xi"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "a", "xii"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "a", "xiii"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 104 "" ["13", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 104 "" ["13"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 104 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 120 "" ["2", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 120 "" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 120 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["1", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["1", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["10"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["11"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["12"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["13"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["2", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["2", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["2", "c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["5", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["5", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["5", "c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["5", "d"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["5", "e"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["5"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["6"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["7"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["8"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" ["9"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 160 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 162 "" ["10"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 162 "" ["7"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 162 "" ["8"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 162 "" ["9"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 162 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["10"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["11"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["12", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["12", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["12"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["13", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["13", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["13", "c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["13"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["14"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["15"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["16"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["2", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["2", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["3", "a", "i"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["3", "a", "ii"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["3", "a", "iii"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["3", "a", "iv"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["3", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["3", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["3", "c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["5"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["6"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["7", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["7", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["7", "c", "i"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["7", "c", "ii"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["7", "c", "iii"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["7", "c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["7"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["8"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["9", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["9", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" ["9"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 18 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 193 "" ["2", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 193 "" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 193 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" ["1", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" ["1", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" ["1", "c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" ["1", "d"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" ["1", "e"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" ["5", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" ["5", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" ["5"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" ["6", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" ["6", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" ["6"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 199 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 20 "" ["7", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 20 "" ["7"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 20 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 200 "" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 200 "" ["2", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 200 "" ["2", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 200 "" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 200 "" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 200 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 201 "" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 201 "" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 201 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 202 "" ["1", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 202 "" ["1", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 202 "" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 202 "" ["2", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 202 "" ["2", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 202 "" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 202 "" ["3", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 202 "" ["3", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 202 "" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 202 "" ["4", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 202 "" ["4", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 202 "" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 202 "" ["5"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 202 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["1", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["1", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["3", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["3", "b", "i"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["3", "b", "ii"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["3", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["5", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["5", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["5"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["6", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["6", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["6"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["7", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["7", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["7"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["8"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" ["9"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 203 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 204 "" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 204 "" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 204 "" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 204 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 205 "" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 205 "" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 205 "" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 205 "" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 205 "" ["5", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 205 "" ["5", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 205 "" ["5"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 205 "" ["6", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 205 "" ["6", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 205 "" ["6"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 205 "" ["7"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 205 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 21 "" ["6", "c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 21 "" ["6"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 21 "" ["9", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 21 "" ["9"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 21 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 23 "" ["11"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 23 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 64 "" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 64 "" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 64 "" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 64 "" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 64 "" ["5"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 64 "" ["6", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 64 "" ["6", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 64 "" ["6"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 64 "" ["7", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 64 "" ["7", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 64 "" ["7"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 64 "" ["8"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 64 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 66 "" ["10"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 66 "" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 66 "" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 66 "" ["5"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 66 "" ["6"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 66 "" ["7", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 66 "" ["7", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 66 "" ["7"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 66 "" ["8"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 66 "" ["9"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 66 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 69 "" ["1", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 69 "" ["1", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 69 "" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 69 "" ["2", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 69 "" ["2", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 69 "" ["2", "c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 69 "" ["2", "d"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 69 "" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 69 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 7 "" ["5", "f"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 7 "" ["5"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 7 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["1", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["1", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["1", "c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["1"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["2", "a", "i"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["2", "a", "ii"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["2", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["2", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["3", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["3", "b", "i"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["3", "b", "ii"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["3", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["4", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["4", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["5"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["6"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["7"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" ["8"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 71 "" []) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["12"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["2"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["3", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["3", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["3", "c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["3"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["4", "a", "i"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["4", "a", "ii"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["4", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["4", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["4"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["5", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["5", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["5"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["6", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["6", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["6", "c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["6"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["7"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["8", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["8", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["8", "c"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["8", "d"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["8"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["9", "a"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["9", "b"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" ["9"]) = .noWholeAuthorityLocated := by decide +kernel
example : result snapshot (.sec 72 "" []) = .noWholeAuthorityLocated := by decide +kernel
