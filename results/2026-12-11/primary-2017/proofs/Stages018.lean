import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/302/22/0"), (some "307/107/202/298/105/259"), (some ⟨2017, 7, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/202/298/105/259", ⟨2017, 7, 17, by decide +kernel⟩, ⟨["306/107/134/302/22/0", "306/107/134/302/22/105", "306/107/134/302/22/134", "306/107/134/302/22/152", "306/107/134/302/22/169", "306/107/134/302/22/181", "306/107/134/302/22/197", "306/107/134/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/134/302/22/105"), (some "307/107/202/298/105/259"), (some ⟨2017, 7, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/202/298/105/259", ⟨2017, 7, 17, by decide +kernel⟩, ⟨["306/107/134/302/22/0", "306/107/134/302/22/105", "306/107/134/302/22/134", "306/107/134/302/22/152", "306/107/134/302/22/169", "306/107/134/302/22/181", "306/107/134/302/22/197", "306/107/134/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/134/302/22/134"), (some "307/107/202/298/105/259"), (some ⟨2017, 7, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/202/298/105/259", ⟨2017, 7, 17, by decide +kernel⟩, ⟨["306/107/134/302/22/0", "306/107/134/302/22/105", "306/107/134/302/22/134", "306/107/134/302/22/152", "306/107/134/302/22/169", "306/107/134/302/22/181", "306/107/134/302/22/197", "306/107/134/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/134/302/22/152"), (some "307/107/202/298/105/259"), (some ⟨2017, 7, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/202/298/105/259", ⟨2017, 7, 17, by decide +kernel⟩, ⟨["306/107/134/302/22/0", "306/107/134/302/22/105", "306/107/134/302/22/134", "306/107/134/302/22/152", "306/107/134/302/22/169", "306/107/134/302/22/181", "306/107/134/302/22/197", "306/107/134/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/134/302/22/169"), (some "307/107/202/298/105/259"), (some ⟨2017, 7, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/202/298/105/259", ⟨2017, 7, 17, by decide +kernel⟩, ⟨["306/107/134/302/22/0", "306/107/134/302/22/105", "306/107/134/302/22/134", "306/107/134/302/22/152", "306/107/134/302/22/169", "306/107/134/302/22/181", "306/107/134/302/22/197", "306/107/134/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/134/302/22/181"), (some "307/107/202/298/105/259"), (some ⟨2017, 7, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/202/298/105/259", ⟨2017, 7, 17, by decide +kernel⟩, ⟨["306/107/134/302/22/0", "306/107/134/302/22/105", "306/107/134/302/22/134", "306/107/134/302/22/152", "306/107/134/302/22/169", "306/107/134/302/22/181", "306/107/134/302/22/197", "306/107/134/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/134/302/22/197"), (some "307/107/202/298/105/259"), (some ⟨2017, 7, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/202/298/105/259", ⟨2017, 7, 17, by decide +kernel⟩, ⟨["306/107/134/302/22/0", "306/107/134/302/22/105", "306/107/134/302/22/134", "306/107/134/302/22/152", "306/107/134/302/22/169", "306/107/134/302/22/181", "306/107/134/302/22/197", "306/107/134/301/134"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/134/302/40"), (some "307/107/202/298/105/261"), (some ⟨2017, 7, 17, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/107/202/298/105/261", ⟨2017, 7, 17, by decide +kernel⟩, ⟨["306/107/134/302/40"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/59"), (some "307/111/169/298/105/254"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/70"), (some "307/111/169/298/105/259"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/82"), (some "307/111/169/298/105/261"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/90"), (some "307/111/169/298/105/263"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/302/96"), (some "307/111/169/298/105/265"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/102"), (some "307/111/169/298/105/267"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/103"), (some "307/111/169/298/105/269"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/119"), (some "307/111/169/298/105/271"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/120"), (some "307/111/169/298/105/273"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/122"), (some "307/111/169/298/105/278"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/123"), (some "307/109/30/298/105"), (some ⟨2019, 7, 18, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/125"), (some "307/108/160/298/134/254"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/108/160/298/134/254", ⟨2018, 4, 16, by decide +kernel⟩, ⟨["306/107/134/302/125"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/127"), (some "307/108/160/298/134/259"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/128"), (some "307/108/160/298/134/261"), (some ⟨2018, 4, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/132/0"), (some "307/107/28/298/105/254"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/132/105"), (some "307/107/28/298/105/254"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/302/132/134"), (some "307/107/28/298/105/254"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/132/152"), (some "307/107/28/298/105/254"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/132/169"), (some "307/107/28/298/105/254"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/132/181"), (some "307/107/28/298/105/254"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/132/197"), (some "307/107/28/298/105/254"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/132/217"), (some "307/111/169/298/105/280"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/132/217"), (some "307/107/28/298/105/259"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/135"), (some "307/107/28/298/105/261"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/136"), (some "307/111/169/298/105/282"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/137"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/139"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/139/105"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/302/139/169"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/139/181"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/139/232"), (some "307/107/202/298/105/263"), (some ⟨2017, 7, 17, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/202/298/105/263", ⟨2017, 7, 17, by decide +kernel⟩, ⟨["306/107/134/302/139/232"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/134/302/139/232"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "306/107/134/302/143"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/146"), (some "307/107/151/298/152/254"), (some ⟨2017, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/107/151/298/152/254", ⟨2017, 5, 2, by decide +kernel⟩, ⟨["306/107/134/302/146", "306/107/134/302/147"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/134/302/147"), (some "307/107/151/298/152/254"), (some ⟨2017, 5, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/151/298/152/254", ⟨2017, 5, 2, by decide +kernel⟩, ⟨["306/107/134/302/146", "306/107/134/302/147"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/134/302/148"), (some "307/107/28/298/105/263"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/150"), (some "307/107/28/298/105/265"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/153"), (some "307/107/28/298/105/267"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/154"), (some "307/107/28/298/105/269"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/302/156"), (some "307/107/28/298/105/271"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/157"), (some "307/107/28/298/105/273"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/158"), (some "307/107/28/298/105/278"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/159"), (some "307/107/28/298/105/280"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/159"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/161"), (some "307/107/28/298/134"), (some ⟨2018, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/167"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/170"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/171"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/172"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/173"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/174"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/302/175"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/176"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/178"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/179"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/180"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/182"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/184"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/185"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/187"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/188"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/189"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/190"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/302/192"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/193"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/195"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/198"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/199"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/200"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/203"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/205"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/206"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/211"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/213"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/216"), none, (some ⟨2017, 4, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/302/218"), (some "307/107/4/298/134/254"), (some ⟨2017, 12, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/4/298/134/254", ⟨2017, 12, 11, by decide +kernel⟩, ⟨["306/107/134/302/218"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/134/302/220"), (some "307/107/4/298/134/259"), (some ⟨2017, 12, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/4/298/134/259", ⟨2017, 12, 11, by decide +kernel⟩, ⟨["306/107/134/302/220"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/134/302/221"), (some "307/107/4/298/134/261"), (some ⟨2017, 12, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/4/298/134/261", ⟨2017, 12, 11, by decide +kernel⟩, ⟨["306/107/134/302/221"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/134/302/223"), (some "307/107/4/298/134/263"), (some ⟨2017, 12, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/4/298/134/263", ⟨2017, 12, 11, by decide +kernel⟩, ⟨["306/107/134/302/223"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/134/302/224"), (some "307/108/121/298/105/263"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/226"), (some "307/108/121/298/105/263"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/227"), (some "307/108/121/298/105/263"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/228"), (some "307/108/121/298/105/263"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/229"), (some "307/108/121/298/105/263"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/230"), (some "307/108/121/298/105/263"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/233"), (some "307/108/121/298/105/263"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/302/235"), (some "307/108/121/298/105/263"), (some ⟨2018, 3, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
