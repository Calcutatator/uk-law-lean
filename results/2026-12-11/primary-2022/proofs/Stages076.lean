import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/405/247"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/249"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/251"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/254"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/255"), (some "412/153/231/405/260/225/365"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/365", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/255"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/231/405/256"), (some "412/153/231/405/260/0/365"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/0/365", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/231/396/225", "412/153/231/405/256", "412/153/231/405/259", "412/153/231/405/260", "412/153/231/405/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/231/405/259"), (some "412/153/231/405/260/0/365"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/0/365", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/231/396/225", "412/153/231/405/256", "412/153/231/405/259", "412/153/231/405/260", "412/153/231/405/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/231/405/260"), (some "412/153/231/405/260/0/365"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/0/365", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/231/396/225", "412/153/231/405/256", "412/153/231/405/259", "412/153/231/405/260", "412/153/231/405/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/231/405/264"), (some "412/153/231/405/260/0/365"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/0/365", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/231/396/225", "412/153/231/405/256", "412/153/231/405/259", "412/153/231/405/260", "412/153/231/405/264"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/231/404/0/395/0"), (some "412/153/231/405/260/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/104"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/0/395/148"), (some "412/153/231/405/260/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/104"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/0/395/225"), (some "412/153/231/405/260/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/104"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/404/0/395/241"), (some "412/153/231/405/260/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/104"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/0/395/258"), (some "412/153/231/405/260/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/104"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/0/395/281"), (some "412/153/231/405/260/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/104"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/0/395/300"), (some "412/153/231/405/260/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/104"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/0/395/316"), (some "412/153/231/405/260/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/104"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/0/395/331"), (some "412/153/231/405/260/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/104"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/0/395/1"), (some "412/153/231/405/260/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/104"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/0/395/22"), (some "412/153/231/405/260/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/104"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/0/395/41"), (some "412/153/231/405/260/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/104"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/0/395/61"), (some "412/153/231/405/260/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/104"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/0/395/79"), (some "412/153/231/405/260/225/360"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/231/405/260/225/360", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/231/405/104"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/41"), (some "412/153/231/405/260"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/404/148/395/61"), (some "412/153/231/405/260"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/148/395/79"), (some "412/153/231/405/260"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/148/395/0"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/148"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/225"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/241"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/258"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/281"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/300"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/316"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/331"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/1"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/404/148/395/22"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/93"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/104"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/115"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/126"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/137"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/149"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/148/395/165"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/225/395/0"), (some "412/153/231/405/260/241"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/225/395/148"), (some "412/153/231/405/260/241"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/225/395/225"), (some "412/153/231/405/260/241"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/225/395/241"), (some "412/153/231/405/260/241"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/404/225/395/258"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/225/395/281"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/225/395/300"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/225/395/316"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/225/395/331"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/225/395/1"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/225/395/22"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/225/395/41"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/225/395/61"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/241/395/0"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/241/395/148"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/241/395/225"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/404/241/395/241"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/0"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/148"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/225"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/241"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/258"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/281"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/300"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/316"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/331"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/1"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/22"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/404/258/395/41"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/61"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/79"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/93"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/104"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/115"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/126"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/137"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/149"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/165"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/176"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/187"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/231/404/258/395/198"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/209"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/218"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/219"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/221"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/404/258/395/223"), (some "412/153/231/405/260/241"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/231/405/0"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/405/148"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "412/153/231/405/126"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/148/395/104"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/231/404/148/395/115"), none, (some ⟨2022, 7, 14, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
