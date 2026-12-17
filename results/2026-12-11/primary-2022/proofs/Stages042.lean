import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/78"), (some "412/153/226/405/116/258"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/80"), (some "412/153/226/405/116/258"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/83"), (some "412/153/226/405/116/258"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/84"), (some "412/153/226/405/116/258"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/85"), (some "412/153/226/405/116/258"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/87"), (some "412/153/226/405/116/258"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/88"), (some "412/153/226/405/116/258"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/89"), (some "412/153/226/405/116/225/365"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/226/405/116/225/365", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/89", "412/153/226/404/22"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/90"), (some "412/153/226/405/116/225/367"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/226/405/116/225/367", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/90", "412/153/226/405/91", "412/153/226/405/92", "412/153/226/405/94", "412/153/226/405/95", "412/153/226/405/96", "412/153/226/405/97", "412/153/226/405/98", "412/153/226/405/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/91"), (some "412/153/226/405/116/225/367"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/226/405/116/225/367", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/90", "412/153/226/405/91", "412/153/226/405/92", "412/153/226/405/94", "412/153/226/405/95", "412/153/226/405/96", "412/153/226/405/97", "412/153/226/405/98", "412/153/226/405/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/92"), (some "412/153/226/405/116/225/367"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/226/405/116/225/367", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/90", "412/153/226/405/91", "412/153/226/405/92", "412/153/226/405/94", "412/153/226/405/95", "412/153/226/405/96", "412/153/226/405/97", "412/153/226/405/98", "412/153/226/405/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/94"), (some "412/153/226/405/116/225/367"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/226/405/116/225/367", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/90", "412/153/226/405/91", "412/153/226/405/92", "412/153/226/405/94", "412/153/226/405/95", "412/153/226/405/96", "412/153/226/405/97", "412/153/226/405/98", "412/153/226/405/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/95"), (some "412/153/226/405/116/225/367"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"412/153/226/405/116/225/367", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/90", "412/153/226/405/91", "412/153/226/405/92", "412/153/226/405/94", "412/153/226/405/95", "412/153/226/405/96", "412/153/226/405/97", "412/153/226/405/98", "412/153/226/405/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/96"), (some "412/153/226/405/116/225/367"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/226/405/116/225/367", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/90", "412/153/226/405/91", "412/153/226/405/92", "412/153/226/405/94", "412/153/226/405/95", "412/153/226/405/96", "412/153/226/405/97", "412/153/226/405/98", "412/153/226/405/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/97"), (some "412/153/226/405/116/225/367"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/226/405/116/225/367", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/90", "412/153/226/405/91", "412/153/226/405/92", "412/153/226/405/94", "412/153/226/405/95", "412/153/226/405/96", "412/153/226/405/97", "412/153/226/405/98", "412/153/226/405/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/98"), (some "412/153/226/405/116/225/367"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/226/405/116/225/367", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/90", "412/153/226/405/91", "412/153/226/405/92", "412/153/226/405/94", "412/153/226/405/95", "412/153/226/405/96", "412/153/226/405/97", "412/153/226/405/98", "412/153/226/405/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/99"), (some "412/153/226/405/116/225/367"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/226/405/116/225/367", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/90", "412/153/226/405/91", "412/153/226/405/92", "412/153/226/405/94", "412/153/226/405/95", "412/153/226/405/96", "412/153/226/405/97", "412/153/226/405/98", "412/153/226/405/99"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/100"), (some "412/153/226/405/116/241/360/424/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/101"), (some "412/153/226/405/116/225/369"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/226/405/116/225/369", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/101", "412/153/226/405/102", "412/153/226/405/103"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/102"), (some "412/153/226/405/116/225/369"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/226/405/116/225/369", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/101", "412/153/226/405/102", "412/153/226/405/103"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/103"), (some "412/153/226/405/116/225/369"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/226/405/116/225/369", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/101", "412/153/226/405/102", "412/153/226/405/103"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/105"), (some "412/153/226/405/116/258"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/106"), (some "412/153/226/405/116/258"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/107"), (some "412/153/226/405/116/0/373"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/108"), (some "412/153/226/405/116/0/373"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/109"), (some "412/153/226/405/116/258"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/405/110"), (some "412/153/226/405/116/0/373"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/111"), (some "412/153/226/405/116/0/373"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/112"), (some "412/153/226/405/116/0/373"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/113"), (some "412/153/226/405/116/0/373"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/114"), (some "412/153/226/405/116/0/373"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/116"), (some "412/153/226/405/116/0/373"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/117"), (some "412/153/226/405/116/0/373"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/0/395/0"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/0/395/148"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/0/395/225"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/0/395/241"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/0/395/258"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/0/395/281"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/0/395/300"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/0/395/316"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/148/395/0"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/148/395/148"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/148/395/225"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/148/395/241"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/148/395/258"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/148/395/281"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/148/395/300"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/148/395/316"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/225/395/0"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/225/395/148"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/225/395/225"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/225/395/241"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/225/395/258"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/225/395/281"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/241/395/0"), (some "412/153/226/405/116/241/360/415/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/148"), (some "412/153/226/405/116/241/360/415/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/225"), (some "412/153/226/405/116/241/360/415/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/241"), (some "412/153/226/405/116/241/360/415/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/258"), (some "412/153/226/405/116/241/360/415/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/241/395/281"), (some "412/153/226/405/116/241/360/415/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/300"), (some "412/153/226/405/116/241/360/415/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/316"), (some "412/153/226/405/116/241/360/415/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/331"), (some "412/153/226/405/116/241/360/415/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/1"), (some "412/153/226/405/116/241/360/415/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/22"), (some "412/153/226/405/116/241/360/415/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/41"), (some "412/153/226/405/116/241/360/415/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/61"), (some "412/153/226/405/116/241/360/415/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/79"), (some "412/153/226/405/116/241/360/415/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/270"), (some "412/153/226/405/116/241/353/378/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/312"), none, none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/0"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/148"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/225"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/241"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/258"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/281"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/300"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/316"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/331"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/1"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/22"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/41"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/61"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/79"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/93"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/104"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/115"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/126"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/137"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/149"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/165"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/176"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/187"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/198"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/209"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
