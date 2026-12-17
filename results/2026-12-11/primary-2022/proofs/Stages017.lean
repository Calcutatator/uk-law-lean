import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/137/405/227"), (some "389/153/137/405/226/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/137/405/226/0/360", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/137/396/241", "389/153/137/405/223", "389/153/137/405/226", "389/153/137/405/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/404/0/395/0"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/404/0/395/148"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/404/0/395/225"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/404/0/395/241"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/404/0/395/258"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/404/0/395/0"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/0/395/148"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/0/395/225"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/0/395/241"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/0/395/258"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/148/395/0"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 27, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/137/404/148/395/148"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/404/148/395/225"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/404/148/395/241"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/404/148/395/258"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/404/148/395/281"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/404/148/395/300"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/404/148/395/316"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/404/148/395/331"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/404/148/395/1"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "389/153/137/404/148/395/0"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/148/395/148"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/148/395/225"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/137/404/148/395/241"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/148/395/258"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/148/395/281"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/148/395/300"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/148/395/316"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/148/395/331"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/148/395/1"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/225/395/0"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "389/153/137/404/225/395/148"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "389/153/137/404/225/395/225"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "389/153/137/404/225/395/241"), (some "390/154/135/357/225/360"), (some ⟨2023, 11, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"390/154/135/357/225/360", ⟨2023, 11, 27, by decide +kernel⟩, ⟨["389/153/137/404/0", "389/153/137/404/148", "389/153/137/404/225"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "389/153/137/404/225/395/0"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/137/404/225/395/148"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/225/395/225"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/225/395/241"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/241/395/0"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/241/395/148"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/241/395/225"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/241/395/241"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/137/404/241/395/258"), (some "389/153/137/405/226/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/149/405/0"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/405/148"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/405/225"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/405/241"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/149/405/258"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/405/281"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/0"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/148"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/225"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/241"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/258"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/281"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/300"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/316"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/331"), none, (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/405/0"), (some "389/153/149/405/79/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/149/405/148"), (some "389/153/149/405/79/148/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/405/225"), (some "389/153/149/405/79/300"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/149/405/241"), (some "389/153/149/405/79/300"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/149/405/258"), (some "389/153/149/405/79/300"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/149/405/281"), (some "389/153/149/405/79/300"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/149/405/300"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/405/300"), (some "389/153/149/405/79/148/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/405/316"), (some "389/153/149/405/79/148/365"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/405/331"), (some "389/153/149/405/79/148/367"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/405/1"), (some "389/153/149/405/79/148/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/405/22"), (some "389/153/149/405/79/148/371"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/405/41"), (some "389/153/149/405/79/0/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"389/153/149/405/79/0/353", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/149/405/41", "389/153/149/405/61"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/149/405/61"), (some "389/153/149/405/79/0/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"389/153/149/405/79/0/353", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/149/405/41", "389/153/149/405/61"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨none, (some "389/153/149/405/79/0"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"389/153/149/405/79/0", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/149/405/41", "389/153/149/405/61", "389/153/149/405/79", "389/153/149/405/93"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "389/153/149/405/93"), (some "389/153/149/405/79/0/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [⟨"389/153/149/405/79/0/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/149/405/93"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "389/153/149/404/0/395/0"), (some "389/153/149/405/79/148/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/148"), (some "389/153/149/405/79/148/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/225"), (some "389/153/149/405/79/148/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/241"), (some "389/153/149/405/79/148/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/258"), (some "389/153/149/405/79/148/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/281"), (some "389/153/149/405/79/148/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/300"), (some "389/153/149/405/79/148/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/316"), (some "389/153/149/405/79/148/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/0/395/331"), (some "389/153/149/405/79/148/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/149/404/148/395/0"), (some "389/153/149/405/79/148/367"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/148/395/148"), (some "389/153/149/405/79/148/367"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/148/395/225"), (some "389/153/149/405/79/148/367"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/148/395/241"), (some "389/153/149/405/79/148/367"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/148/395/258"), (some "389/153/149/405/79/148/367"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/225/395/0"), (some "389/153/149/405/79/148/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/225/395/148"), (some "389/153/149/405/79/148/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/225/395/225"), (some "389/153/149/405/79/148/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/225/395/241"), (some "389/153/149/405/79/148/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/149/404/225/395/258"), (some "389/153/149/405/79/148/369"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/165/405/0"), (some "389/153/165/405/241/0"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/165/405/241/0", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/165"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/165/405/148"), (some "389/153/165/405/241/0"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/165/405/241/0", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["389/153/165"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
