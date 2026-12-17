import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "359/153/1/404/0/395/241"), (some "359/153/1/405/61/0"), (some ⟨2022, 10, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"359/153/1/405/61/0", ⟨2022, 10, 28, by decide +kernel⟩, ⟨["359/153/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 28, by decide +kernel⟩], 1),
  (⟨(some "389/153/0/405/0"), (some "389/153/0/405/258/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/0/405/148"), (some "389/153/0/405/258/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/0/405/225"), (some "389/153/0/405/258/0"), (some ⟨2022, 2, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/0/405/258/0", ⟨2022, 2, 3, by decide +kernel⟩, ⟨["389/153/0/405/225", "389/153/0/405/241", "389/153/0/405/258", "389/153/0/405/281"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "389/153/0/405/241"), (some "389/153/0/405/258/0"), (some ⟨2022, 2, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/0/405/258/0", ⟨2022, 2, 3, by decide +kernel⟩, ⟨["389/153/0/405/225", "389/153/0/405/241", "389/153/0/405/258", "389/153/0/405/281"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "389/153/0/405/258"), (some "389/153/0/405/258/0"), (some ⟨2022, 2, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/0/405/258/0", ⟨2022, 2, 3, by decide +kernel⟩, ⟨["389/153/0/405/225", "389/153/0/405/241", "389/153/0/405/258", "389/153/0/405/281"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "389/153/0/405/281"), (some "389/153/0/405/258/0"), (some ⟨2022, 2, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/0/405/258/0", ⟨2022, 2, 3, by decide +kernel⟩, ⟨["389/153/0/405/225", "389/153/0/405/241", "389/153/0/405/258", "389/153/0/405/281"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "389/153/0/404"), (some "389/153/0/405/258/148"), none, (some [.northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "389/153/0/405/0"), (some "390/153/226/357/148/353"), (some ⟨2022, 2, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/153/226/357/148/353", ⟨2022, 2, 10, by decide +kernel⟩, ⟨["389/153/0/405/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 10, by decide +kernel⟩], 1),
  (⟨(some "389/153/0/405/148"), (some "390/153/226/357/148/360"), (some ⟨2022, 2, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"390/153/226/357/148/360", ⟨2022, 2, 10, by decide +kernel⟩, ⟨["389/153/0/405/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 10, by decide +kernel⟩], 1),
  (⟨(some "389/153/0/404"), (some "390/153/226/357/148/362"), (some ⟨2022, 2, 10, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/148/405/0"), (some "389/153/148/405/281"), (some ⟨2022, 2, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/148/405/281", ⟨2022, 2, 3, by decide +kernel⟩, ⟨["389/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 3, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/148/405/148"), (some "389/153/148/405/281"), (some ⟨2022, 2, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/148/405/281", ⟨2022, 2, 3, by decide +kernel⟩, ⟨["389/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "389/153/148/405/225"), (some "389/153/148/405/281"), (some ⟨2022, 2, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/148/405/281", ⟨2022, 2, 3, by decide +kernel⟩, ⟨["389/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "389/153/148/405/241"), (some "389/153/148/405/281"), (some ⟨2022, 2, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/148/405/281", ⟨2022, 2, 3, by decide +kernel⟩, ⟨["389/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "389/153/148/405/258"), (some "389/153/148/405/281"), (some ⟨2022, 2, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/148/405/281", ⟨2022, 2, 3, by decide +kernel⟩, ⟨["389/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "389/153/148/405/281"), (some "389/153/148/405/281"), (some ⟨2022, 2, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/148/405/281", ⟨2022, 2, 3, by decide +kernel⟩, ⟨["389/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "389/153/148/405/300"), (some "389/153/148/405/281"), (some ⟨2022, 2, 3, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [⟨"389/153/148/405/281", ⟨2022, 2, 3, by decide +kernel⟩, ⟨["389/153/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 2, 3, by decide +kernel⟩], 1),
  (⟨(some "389/153/225/404/0/395/7"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/9"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/12"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/13"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/15"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/16"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/18"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/20"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/23"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/26"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/27"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/29"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/31"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/33"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/34"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/36"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/37"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/39"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/42"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/44"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/46"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/50"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/52"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/53"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/54"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/56"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/58"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/60"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/62"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/63"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/65"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/67"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/68"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/70"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/73"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/75"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/76"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/78"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/80"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/83"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/84"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/85"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/87"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/88"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/89"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/90"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/91"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/92"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/94"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/95"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/96"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/97"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/98"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/99"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/100"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/101"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/102"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/103"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/105"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/106"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/107"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/108"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/109"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/110"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/111"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/112"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/113"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/114"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/116"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/117"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/118"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/119"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/120"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/121"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/122"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/123"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/124"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/125"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
