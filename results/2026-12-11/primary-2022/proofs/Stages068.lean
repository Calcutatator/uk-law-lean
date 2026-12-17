import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/281"), (some "413/153/17/401/225/360"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"413/153/17/401/225/360", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["412/153/228/405/281"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/300"), (some "413/153/17/401/225/362"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"413/153/17/401/225/362", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["412/153/228/405/300"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/234"), (some "413/153/17/401/258/353"), (some ⟨2022, 11, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/17/401/258/353", ⟨2022, 11, 8, by decide +kernel⟩, ⟨["412/153/228/405/234"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/237"), (some "413/153/17/401/258/360"), (some ⟨2022, 11, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/17/401/258/360", ⟨2022, 11, 8, by decide +kernel⟩, ⟨["412/153/228/405/237"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/240"), (some "413/153/17/401/258/362"), (some ⟨2022, 11, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/17/401/258/362", ⟨2022, 11, 8, by decide +kernel⟩, ⟨["412/153/228/405/240"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/242"), (some "413/153/17/401/258/365"), (some ⟨2022, 11, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/17/401/258/365", ⟨2022, 11, 8, by decide +kernel⟩, ⟨["412/153/228/405/242"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/243"), (some "413/153/17/401/258/367"), (some ⟨2022, 11, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/17/401/258/367", ⟨2022, 11, 8, by decide +kernel⟩, ⟨["412/153/228/405/243"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/244/316"), (some "413/153/17/401/258/369"), (some ⟨2022, 11, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/17/401/258/369", ⟨2022, 11, 8, by decide +kernel⟩, ⟨["412/153/228/405/244/316", "412/153/228/405/244/331", "412/153/228/405/244/1", "412/153/228/405/244/22", "412/153/228/405/244/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/244/331"), (some "413/153/17/401/258/369"), (some ⟨2022, 11, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/17/401/258/369", ⟨2022, 11, 8, by decide +kernel⟩, ⟨["412/153/228/405/244/316", "412/153/228/405/244/331", "412/153/228/405/244/1", "412/153/228/405/244/22", "412/153/228/405/244/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/244/1"), (some "413/153/17/401/258/369"), (some ⟨2022, 11, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/17/401/258/369", ⟨2022, 11, 8, by decide +kernel⟩, ⟨["412/153/228/405/244/316", "412/153/228/405/244/331", "412/153/228/405/244/1", "412/153/228/405/244/22", "412/153/228/405/244/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/244/22"), (some "413/153/17/401/258/369"), (some ⟨2022, 11, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/17/401/258/369", ⟨2022, 11, 8, by decide +kernel⟩, ⟨["412/153/228/405/244/316", "412/153/228/405/244/331", "412/153/228/405/244/1", "412/153/228/405/244/22", "412/153/228/405/244/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/244/41"), (some "413/153/17/401/258/369"), (some ⟨2022, 11, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/17/401/258/369", ⟨2022, 11, 8, by decide +kernel⟩, ⟨["412/153/228/405/244/316", "412/153/228/405/244/331", "412/153/228/405/244/1", "412/153/228/405/244/22", "412/153/228/405/244/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 8, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/245"), (some "413/153/17/401/258/371"), (some ⟨2022, 11, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/17/401/258/371", ⟨2022, 11, 8, by decide +kernel⟩, ⟨["412/153/228/405/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/247"), (some "413/153/17/401/258/373"), (some ⟨2022, 11, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/17/401/258/373", ⟨2022, 11, 8, by decide +kernel⟩, ⟨["412/153/228/405/247", "412/153/228/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/249"), (some "413/153/17/401/225/365"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/153/17/401/225/365", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["412/153/228/405/249"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/405/249"), (some "413/153/17/401/241/353"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/153/17/401/241/353", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/405/249"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/405/330"), (some "413/153/17/401/225/369"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"413/153/17/401/225/369", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["412/153/228/405/330"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/228/404/225/396/0"), (some "413/153/17/401/258/373"), (some ⟨2022, 11, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/17/401/258/373", ⟨2022, 11, 8, by decide +kernel⟩, ⟨["412/153/228/405/247", "412/153/228/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/404/225/396/148"), (some "413/153/17/401/258/373"), (some ⟨2022, 11, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/17/401/258/373", ⟨2022, 11, 8, by decide +kernel⟩, ⟨["412/153/228/405/247", "412/153/228/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/404/225/396/225"), (some "413/153/17/401/258/373"), (some ⟨2022, 11, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"413/153/17/401/258/373", ⟨2022, 11, 8, by decide +kernel⟩, ⟨["412/153/228/405/247", "412/153/228/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 8, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/404/241/395/234"), (some "413/153/17/401/225/367"), (some ⟨2022, 10, 26, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/225/367", ⟨2022, 10, 26, by decide +kernel⟩, ⟨["412/153/228/404/241/395/234"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 26, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/404/241/395/0"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/148"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/225"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/241/395/241"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/258"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/281"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/300"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/316"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/331"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/1"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/22"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/41"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/61"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/79"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/93"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/241/395/104"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/115"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/126"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/137"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/149"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/165"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/176"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/187"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/198"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/209"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/218"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/219"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/241/395/221"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/223"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/226"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/227"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/228"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/229"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/230"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/231"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/404/241/395/232"), (some "413/153/17/401/241/360"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/17/401/241/360", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["412/153/228/404/241"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/228/405/0"), (some "413/153/265/401/258/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/0"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/148"), (some "412/153/228/405/163/258/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/225"), (some "412/153/228/405/163/258/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/241"), (some "412/153/228/405/163/241/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/241/0"), (some "413/153/265/401/258/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/241/148"), (some "413/153/265/401/258/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/241/225"), (some "413/153/265/401/258/362"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/241/241"), (some "413/153/265/401/258/362"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/241/258"), (some "413/153/265/401/258/362"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/241/281"), (some "413/153/265/401/258/362"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/241/300"), (some "413/153/265/401/258/362"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/241/316"), (some "413/153/265/401/258/362"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/258"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/281"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/300"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/316"), (some "412/153/228/405/163/241/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/331"), (some "412/153/228/405/163/241/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/1"), (some "412/153/228/405/163/241/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/22"), (some "412/153/228/405/163/241/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/41"), (some "412/153/228/405/163/241/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/61"), (some "412/153/228/405/163/241/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/61"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/79"), (some "412/153/228/405/163/241/365"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/93"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/104"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/115"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/126"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/137"), (some "412/153/228/405/163/241/367"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/149"), (some "412/153/228/405/163/241/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/165"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/176"), (some "412/153/228/405/163/241/371"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/371", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/176", "412/153/228/405/187"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/187"), (some "412/153/228/405/163/241/371"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/371", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/176", "412/153/228/405/187"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/198"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/209"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/218"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/219"), none, none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/221"), none, none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/223"), none, none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/226"), none, none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
