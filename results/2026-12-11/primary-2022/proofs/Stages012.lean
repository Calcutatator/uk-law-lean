import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/346"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/349"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/350"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/351"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/2"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/4"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/148"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/241"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/281"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/316"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/1"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/41"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/241/404/395/79"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/104"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/405/0"), (some "390/153/178/357/148/353"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/405/148"), (some "390/153/178/357/148/360"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/405/225"), (some "390/153/178/357/148/362"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/0"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/225"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/258"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/300"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/331"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/22"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/61"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/241/404/395/93"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/115"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/241/404/395/126"), (some "390/153/178/357/148/365"), (some ⟨2022, 10, 17, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/405/241"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/0"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/148"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/225"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/241"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/258"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/281"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/300"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/316"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/258/404/395/331"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/1"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/22"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/41"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/61"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/79"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/93"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/104"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/115"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/126"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/137"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/149"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/258/404/395/165"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/176"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/187"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/198"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/209"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/218"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/219"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/221"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/223"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/226"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/227"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/228"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/258/404/395/229"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/230"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/258/404/395/231"), none, (some ⟨2022, 3, 23, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/281/405/0"), none, (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/281/405/148"), none, (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/281/405/225"), none, (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/281/405/241"), none, (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/281/405/258"), none, (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/281/405/281"), none, (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/281/405/300"), none, (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/281/405/316"), none, (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/281/404/0"), none, (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/281/404/148"), none, (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/281/404/225"), none, (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/281/404/241"), none, (some ⟨2022, 3, 24, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/300/405/0"), (some "390/153/117/357/148"), (some ⟨2022, 4, 4, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/153/117/357/148", ⟨2022, 4, 4, by decide +kernel⟩, ⟨["389/153/300/405/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 4, by decide +kernel⟩], 1),
  (⟨(some "389/153/331/405/0"), (some "389/153/331/405/148/0"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/331/405/148/0", ⟨2022, 3, 31, by decide +kernel⟩, ⟨["389/153/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "389/153/331/405/148"), (some "389/153/331/405/148/0"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/331/405/148/0", ⟨2022, 3, 31, by decide +kernel⟩, ⟨["389/153/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "389/153/1/405/0"), (some "390/154/79/357/148"), (some ⟨2023, 2, 13, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/154/79/357/148", ⟨2023, 2, 13, by decide +kernel⟩, ⟨["389/153/1/405/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 2, 13, by decide +kernel⟩], 1),
  (⟨(some "389/153/1/405/0"), (some "389/153/1/405/148/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/1/405/148"), (some "389/153/1/405/148/0"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/1/405/148/0", ⟨2022, 3, 31, by decide +kernel⟩, ⟨["389/153/1/405/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "389/153/22/405/0"), (some "389/153/22/405/0/41"), (some ⟨2009, 3, 27, by decide +kernel⟩), (some [.northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/22/405/148"), (some "389/153/22/405/241/148"), (some ⟨2022, 3, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/22/405/225"), (some "389/153/22/405/241/148"), (some ⟨2022, 3, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/22/405/241"), (some "389/153/22/405/241/148"), (some ⟨2022, 3, 30, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/41/405/0"), (some "389/153/41/405/148/0"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/41/405/148/0", ⟨2022, 3, 31, by decide +kernel⟩, ⟨["389/153/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "389/153/41/405/148"), (some "389/153/41/405/148/0"), (some ⟨2022, 3, 31, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/41/405/148/0", ⟨2022, 3, 31, by decide +kernel⟩, ⟨["389/153/41"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 31, by decide +kernel⟩], 1),
  (⟨(some "389/153/61/405/0"), (some "389/153/61/405/300"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/61/405/148"), (some "389/153/61/405/300"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/61/405/225"), (some "389/153/61/405/300"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/61/405/241"), (some "389/153/61/405/300"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/61/405/258"), (some "389/153/61/405/300"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/61/405/281"), (some "389/153/61/405/300"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/61/405/300"), (some "389/153/61/405/300"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/61/405/316"), (some "389/153/61/405/300"), (some ⟨2022, 7, 27, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/79/405/300"), none, (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
