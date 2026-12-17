import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/405/16"), (some "412/153/300/405/63/148/369"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/18"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/18"), (some "412/153/300/405/63/148/369"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/20"), (some "413/154/309/401/148/360"), (some ⟨2023, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/20"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/20"), none, (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/20"), (some "412/153/300/405/63/148/369"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/23"), (some "413/154/309/401/148/362"), (some ⟨2023, 7, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/23"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/23"), none, (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/23"), (some "412/153/300/405/63/148/369"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/26"), (some "412/153/300/405/63/225"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/300/405/63/225", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/396/148", "412/153/300/405/26", "412/153/300/405/27", "412/153/300/405/29", "412/153/300/405/31", "412/153/300/405/33", "412/153/300/405/34", "412/153/300/405/36", "412/153/300/405/37", "412/153/300/405/39", "412/153/300/405/42"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 10, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/405/27"), (some "412/153/300/405/63/225"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/300/405/63/225", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/396/148", "412/153/300/405/26", "412/153/300/405/27", "412/153/300/405/29", "412/153/300/405/31", "412/153/300/405/33", "412/153/300/405/34", "412/153/300/405/36", "412/153/300/405/37", "412/153/300/405/39", "412/153/300/405/42"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 10, by decide +kernel⟩], 1),
  (⟨(some "412/153/300/405/29"), (some "412/153/300/405/63/225"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/300/405/63/225", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/396/148", "412/153/300/405/26", "412/153/300/405/27", "412/153/300/405/29", "412/153/300/405/31", "412/153/300/405/33", "412/153/300/405/34", "412/153/300/405/36", "412/153/300/405/37", "412/153/300/405/39", "412/153/300/405/42"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 10, by decide +kernel⟩], 1),
  (⟨(some "412/153/300/405/31"), (some "412/153/300/405/63/225"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/300/405/63/225", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/396/148", "412/153/300/405/26", "412/153/300/405/27", "412/153/300/405/29", "412/153/300/405/31", "412/153/300/405/33", "412/153/300/405/34", "412/153/300/405/36", "412/153/300/405/37", "412/153/300/405/39", "412/153/300/405/42"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 10, by decide +kernel⟩], 1),
  (⟨(some "412/153/300/405/33"), (some "412/153/300/405/63/225"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/300/405/63/225", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/396/148", "412/153/300/405/26", "412/153/300/405/27", "412/153/300/405/29", "412/153/300/405/31", "412/153/300/405/33", "412/153/300/405/34", "412/153/300/405/36", "412/153/300/405/37", "412/153/300/405/39", "412/153/300/405/42"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 10, by decide +kernel⟩], 1),
  (⟨(some "412/153/300/405/34"), (some "412/153/300/405/63/225"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/300/405/63/225", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/396/148", "412/153/300/405/26", "412/153/300/405/27", "412/153/300/405/29", "412/153/300/405/31", "412/153/300/405/33", "412/153/300/405/34", "412/153/300/405/36", "412/153/300/405/37", "412/153/300/405/39", "412/153/300/405/42"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 10, by decide +kernel⟩], 1),
  (⟨(some "412/153/300/405/36"), (some "412/153/300/405/63/225"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/300/405/63/225", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/396/148", "412/153/300/405/26", "412/153/300/405/27", "412/153/300/405/29", "412/153/300/405/31", "412/153/300/405/33", "412/153/300/405/34", "412/153/300/405/36", "412/153/300/405/37", "412/153/300/405/39", "412/153/300/405/42"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 10, by decide +kernel⟩], 1),
  (⟨(some "412/153/300/405/37"), (some "412/153/300/405/63/225"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/300/405/63/225", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/396/148", "412/153/300/405/26", "412/153/300/405/27", "412/153/300/405/29", "412/153/300/405/31", "412/153/300/405/33", "412/153/300/405/34", "412/153/300/405/36", "412/153/300/405/37", "412/153/300/405/39", "412/153/300/405/42"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 10, by decide +kernel⟩], 1),
  (⟨(some "412/153/300/405/39"), (some "412/153/300/405/63/225"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/300/405/63/225", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/396/148", "412/153/300/405/26", "412/153/300/405/27", "412/153/300/405/29", "412/153/300/405/31", "412/153/300/405/33", "412/153/300/405/34", "412/153/300/405/36", "412/153/300/405/37", "412/153/300/405/39", "412/153/300/405/42"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 10, by decide +kernel⟩], 1),
  (⟨(some "412/153/300/405/42"), (some "412/153/300/405/63/225"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/300/405/63/225", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/396/148", "412/153/300/405/26", "412/153/300/405/27", "412/153/300/405/29", "412/153/300/405/31", "412/153/300/405/33", "412/153/300/405/34", "412/153/300/405/36", "412/153/300/405/37", "412/153/300/405/39", "412/153/300/405/42"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 5, 10, by decide +kernel⟩], 1),
  (⟨(some "412/153/300/405/44"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/46"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/46"), (some "412/153/300/405/63/241/360/376"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/376", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/405/46", "412/153/300/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/405/50"), (some "413/153/6/401/148/353"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/153/6/401/148/353", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/300/405/50", "412/153/300/405/52", "412/153/300/405/53", "412/153/300/405/54", "412/153/300/405/56"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/405/50"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/52"), (some "413/153/6/401/148/353"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/153/6/401/148/353", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/300/405/50", "412/153/300/405/52", "412/153/300/405/53", "412/153/300/405/54", "412/153/300/405/56"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/405/52"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/53"), (some "413/153/6/401/148/353"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/153/6/401/148/353", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/300/405/50", "412/153/300/405/52", "412/153/300/405/53", "412/153/300/405/54", "412/153/300/405/56"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/405/53"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/54"), (some "413/153/6/401/148/353"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/153/6/401/148/353", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/300/405/50", "412/153/300/405/52", "412/153/300/405/53", "412/153/300/405/54", "412/153/300/405/56"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/405/54"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/56"), (some "413/153/6/401/148/353"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/153/6/401/148/353", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/300/405/50", "412/153/300/405/52", "412/153/300/405/53", "412/153/300/405/54", "412/153/300/405/56"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/405/56"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/405/58"), (some "413/153/6/401/148/360"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"413/153/6/401/148/360", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/300/405/58"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/405/58"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/405/60"), (some "412/153/300/405/63/258"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/300/405/63/258", ⟨2022, 3, 10, by decide +kernel⟩, ⟨["412/153/300/396/241", "412/153/300/405/60", "412/153/300/405/62", "412/153/300/405/63", "412/153/300/405/65"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 10, by decide +kernel⟩], 1),
  (⟨(some "412/153/300/405/62"), (some "412/153/300/405/63/258"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/300/405/63/258", ⟨2022, 3, 10, by decide +kernel⟩, ⟨["412/153/300/396/241", "412/153/300/405/60", "412/153/300/405/62", "412/153/300/405/63", "412/153/300/405/65"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 10, by decide +kernel⟩], 1),
  (⟨(some "412/153/300/405/63"), (some "412/153/300/405/63/258"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/300/405/63/258", ⟨2022, 3, 10, by decide +kernel⟩, ⟨["412/153/300/396/241", "412/153/300/405/60", "412/153/300/405/62", "412/153/300/405/63", "412/153/300/405/65"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 10, by decide +kernel⟩], 1),
  (⟨(some "412/153/300/405/65"), (some "412/153/300/405/63/258"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/300/405/63/258", ⟨2022, 3, 10, by decide +kernel⟩, ⟨["412/153/300/396/241", "412/153/300/405/60", "412/153/300/405/62", "412/153/300/405/63", "412/153/300/405/65"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 3, 10, by decide +kernel⟩], 1),
  (⟨(some "412/153/300/404/0/395/0"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/148"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/225"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/241"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/258"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/281"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/300"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/316"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/404/0/395/331"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/1"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/22"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/41"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/61"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/79"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/93"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/104"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/115"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/126"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/137"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/149"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/404/0/395/165"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/176"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/187"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/198"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/209/0"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/209/148"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/209/241"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/209/225"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/218"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/219"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/221"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/223"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/404/0/395/226"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/227"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/228"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/229"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/230"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/231"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/232"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/234"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/237"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/240"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/242"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/243"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/300/404/0/395/244"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/245"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/247"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/249"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/251"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/254"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/255"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/256"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/259"), none, (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/0/395/209/225"), (some "412/153/300/405/63/241/360/375"), (some ⟨2022, 5, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"412/153/300/405/63/241/360/375", ⟨2022, 5, 10, by decide +kernel⟩, ⟨["412/153/300/404/0/395/209/225"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/300/404/148/395/0"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/300/404/148/395/148"), (some "412/153/300/405/63/0"), (some ⟨2022, 3, 10, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
