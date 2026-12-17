import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/134/301/0/292/40"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/0/292/59"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/105/292/0"), (some "313/108/143/257/105/315"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/105/292/105"), (some "313/108/143/257/105/315"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/105/292/134"), (some "313/108/143/257/105/315"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/105/292/152"), (some "313/108/143/257/105/315"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/134/292/0"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/134/292/105"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/152"), (some "313/108/143/257/105/316/273"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/169"), (some "313/108/143/257/105/316/273"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/181"), (some "313/108/143/257/105/316/273"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/197"), (some "313/108/143/257/105/316/273"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/134/301/152/292/217"), (some "313/108/143/257/105/316/273"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/90"), (some "313/108/143/257/105/316/274"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/102"), (some "313/108/143/257/105/316/275"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/103"), (some "313/108/143/257/105/316/275"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/106"), (some "313/108/143/257/105/316/275"), (some ⟨2018, 1, 25, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/0"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/105"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/134"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/232"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/1"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/22"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/40"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/107/134/301/152/292/59"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/70"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/82"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/134/301/152/292/96"), (some "313/108/143/257/134"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/152/302/0"), (some "256/107/152/302/134"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/152/302/105"), (some "256/107/152/302/134"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "256/107/152/302/134"), (some "256/107/152/302/134"), (some ⟨2017, 9, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/152/302/152"), (some "256/107/152/302/134"), (some ⟨2017, 7, 8, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/107/152/302/0"), (some "313/107/234/257/105"), (some ⟨2017, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"313/107/234/257/105", ⟨2017, 9, 13, by decide +kernel⟩, ⟨["256/107/152/302/0", "256/107/152/302/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 13, by decide +kernel⟩], 1),
  (⟨(some "256/107/152/302/105"), (some "313/107/234/257/105"), (some ⟨2017, 9, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"313/107/234/257/105", ⟨2017, 9, 13, by decide +kernel⟩, ⟨["256/107/152/302/0", "256/107/152/302/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 13, by decide +kernel⟩], 1),
  (⟨(some "258/107/105/302/105"), none, (some ⟨2026, 9, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/217"), none, (some ⟨2026, 9, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "258/107/105/302/22"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/40"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/59"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/70"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/82"), none, (some ⟨2026, 9, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/90/169"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/90/181"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/96/0"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/96/105"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/96/134"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/96/152"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/96/169"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "258/107/105/302/96/152"), none, (some ⟨2026, 9, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/96/169"), none, (some ⟨2026, 9, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/102/0"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/103/0"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/106"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/119"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/120"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/127"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/132"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/135"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/136"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/137"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "258/107/105/302/139"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/140"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/143"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/146"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/150"), none, (some ⟨2026, 12, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/105/302/154"), none, (some ⟨2026, 9, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/134/302/0"), (some "303/107/129/298/105"), (some ⟨2017, 10, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"303/107/129/298/105", ⟨2017, 10, 4, by decide +kernel⟩, ⟨["258/107/134/302/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 10, 4, by decide +kernel⟩], 1),
  (⟨(some "258/107/169/302/0"), (some "303/108/217/298/105"), (some ⟨2018, 2, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/169/302/105"), (some "303/108/217/298/105"), (some ⟨2018, 2, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/169/302/134"), (some "303/108/217/298/105"), (some ⟨2018, 2, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/169/302/152"), (some "303/108/217/298/105"), (some ⟨2018, 2, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/169/302/169"), (some "303/108/217/298/105"), (some ⟨2018, 2, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "258/107/169/302/181"), (some "303/108/217/298/105"), (some ⟨2018, 2, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/169/302/197"), (some "303/108/217/298/105"), (some ⟨2018, 2, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/169/302/217"), (some "303/108/217/298/105"), (some ⟨2018, 2, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/169/302/232"), (some "303/108/217/298/105"), (some ⟨2018, 2, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/169/302/1"), (some "303/108/217/298/105"), (some ⟨2018, 2, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/169/302/22"), (some "303/108/217/298/105"), (some ⟨2018, 2, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/197/302/0"), (some "303/108/104/298/134/0"), (some ⟨2018, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/197/302/0"), (some "303/108/104/298/134/105"), (some ⟨2021, 8, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/197/302/152"), (some "303/108/104/298/134/0"), (some ⟨2018, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "258/107/197/302/169"), (some "303/108/104/298/134/0"), (some ⟨2018, 8, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/0"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/105"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/302/134"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/152"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/169"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/181"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/197"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/217"), (some "307/107/202/298/105/254"), (some ⟨2017, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/107/202/298/105/254", ⟨2017, 7, 17, by decide +kernel⟩, ⟨["306/107/134/302/217"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/232/0"), (some "307/108/121/298/152/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/108/121/298/152/254", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/134/302/232/0", "306/107/134/302/232/105"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/232/105"), (some "307/108/121/298/152/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/108/121/298/152/254", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/134/302/232/0", "306/107/134/302/232/105"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/232/134"), (some "307/108/121/298/105/254"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/232/134"), (some "307/108/121/298/134/0/254"), (some ⟨2018, 3, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/232/134"), (some "307/108/121/298/152/259"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/1"), (some "307/108/121/298/105/261"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/108/121/298/105/261", ⟨2018, 3, 1, by decide +kernel⟩, ⟨["306/107/134/302/1"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
