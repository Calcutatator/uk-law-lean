import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/169/292/148"), (some "307/107/253/298/105/300"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/107/253/298/105/300", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/301/169/292/179"), (some "307/107/253/298/105/304"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/304", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/179"], []⟩, (some [.england, .wales, .scotland]), .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/301/169/292/223"), (some "307/107/253/298/105/305"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/107/253/298/105/305", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/223"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/301/169/292/228/134"), (some "307/107/253/298/105/308"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/308", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/228/134", "306/107/120/301/169/292/228/152", "306/107/120/301/169/292/228/169", "306/107/120/301/169/292/228/181"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/301/169/292/228/152"), (some "307/107/253/298/105/308"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/308", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/228/134", "306/107/120/301/169/292/228/152", "306/107/120/301/169/292/228/169", "306/107/120/301/169/292/228/181"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/301/169/292/228/169"), (some "307/107/253/298/105/308"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/308", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/228/134", "306/107/120/301/169/292/228/152", "306/107/120/301/169/292/228/169", "306/107/120/301/169/292/228/181"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/301/169/292/228/181"), (some "307/107/253/298/105/308"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/308", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/228/134", "306/107/120/301/169/292/228/152", "306/107/120/301/169/292/228/169", "306/107/120/301/169/292/228/181"], []⟩, (some [.england, .wales, .scotland]), .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/301/169/292/230"), (some "307/107/253/298/105/312"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/107/253/298/105/312", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/230"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/120/301/169/292/233"), (some "307/107/253/298/105/314"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/314", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/233"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/301/169/292/235"), (some "307/107/253/298/105/315"), (some ⟨2017, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/253/298/105/315", ⟨2017, 10, 31, by decide +kernel⟩, ⟨["306/107/120/301/169/292/235"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/122/302/105"), (some "313/113/42/257/105"), (some ⟨2022, 11, 21, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"313/113/42/257/105", ⟨2022, 11, 21, by decide +kernel⟩, ⟨["306/107/122/302/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 11, 21, by decide +kernel⟩], 1),
  (⟨(some "306/107/122/302/0"), (some "307/107/219/298/105/254"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/122/302/134"), (some "307/107/219/298/105/259"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/152"), (some "307/107/219/298/105/261"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/169"), (some "307/107/219/298/105/263"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/181"), (some "307/107/219/298/105/265"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/197"), (some "307/107/219/298/105/267"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/217"), (some "307/107/219/298/105/269"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/0"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/105"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/134"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/152"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/169"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/181"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/122/302/1/197"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/217"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/232"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/1"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/22"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/40"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/59"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/70"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/82"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/90"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/96"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/122/302/1/102"), (some "307/107/219/298/105/271"), (some ⟨2017, 8, 7, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/128/302/0"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/105"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/134"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/152"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/169"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/181"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/197"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/217"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/232"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/1"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/22"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/40"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/128/302/59"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/70"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/82"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/90/0"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/90/105"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/90/134"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/90/152"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/96"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/102/0"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/102/105"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/102/134"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/102/152"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/128/302/102/169"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/103"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/106"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/119"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/120"), (some "307/109/8/298/105/254"), (some ⟨2019, 6, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/109/8/298/105/254", ⟨2019, 6, 19, by decide +kernel⟩, ⟨["306/107/128/302/120"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 19, by decide +kernel⟩], 1),
  (⟨(some "306/107/128/302/120"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/302/122"), (some "307/109/8/298/105/259"), (some ⟨2019, 6, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/109/8/298/105/259", ⟨2019, 6, 19, by decide +kernel⟩, ⟨["306/107/128/302/122"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 19, by decide +kernel⟩], 1),
  (⟨(some "306/107/128/302/122"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/301/292/0"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/301/292/105"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/301/292/134"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/128/301/292/152"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/128/301/292/169"), (some "307/109/8/298/134"), (some ⟨2019, 7, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/130/302/0"), (some "307/107/238/298/105"), (some ⟨2017, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/130/302/105"), (some "307/107/238/298/105"), (some ⟨2017, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/130/301/292/0"), (some "307/107/238/298/105"), (some ⟨2017, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/130/301/292/105"), (some "307/107/238/298/105"), (some ⟨2017, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/130/301/292/134"), (some "307/107/238/298/105"), (some ⟨2017, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/130/301/292/152"), (some "307/107/238/298/105"), (some ⟨2017, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/130/301/292/169"), (some "307/107/238/298/105"), (some ⟨2017, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/130/301/292/181"), (some "307/107/238/298/105"), (some ⟨2017, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/130/301/292/197"), (some "307/107/238/298/105"), (some ⟨2017, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/130/301/292/217"), (some "307/107/238/298/105"), (some ⟨2017, 9, 15, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/0"), (some "307/107/214/298/105/254"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/214/298/105/254", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 1, by decide +kernel⟩], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/302/105"), (some "307/107/31/298/105/254"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/31/298/105/254", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/134/0"), (some "307/108/124/298/105/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/134/197"), (some "307/108/124/298/105/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/134/0"), (some "307/107/31/298/134/105"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "307/108/124/298/105/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 2),
  (⟨(some "306/107/132/302/134/197"), (some "307/107/31/298/134/134"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/134/217"), (some "307/107/31/298/105/259"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/31/298/105/259", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/134/217", "306/107/132/302/134/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/134/1"), (some "307/107/31/298/105/259"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/31/298/105/259", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/134/217", "306/107/132/302/134/1"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/152"), (some "307/108/124/298/105/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/169"), (some "307/108/124/298/105/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/181"), (some "307/108/124/298/105/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/197"), (some "307/108/124/298/105/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel
