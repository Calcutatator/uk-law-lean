import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/105/292/48"), (some "307/108/121/298/152/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/152/292/0"), (some "307/111/169/298/105/284"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/152/292/105"), (some "307/111/169/298/105/284"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/152/292/134"), (some "307/111/169/298/105/284"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/152/292/152"), (some "307/111/169/298/105/284"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/152/292/169"), (some "307/111/169/298/105/284"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/152/292/181"), (some "307/111/169/298/105/284"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/152/292/197"), (some "307/111/169/298/105/284"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/152/292/217"), (some "307/111/169/298/105/284"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/0"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/105"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/134"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/169/292/152"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/169"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/181"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/197"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/217"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/232"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/1"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/22"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/40"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/59"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/70"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/82"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/169/292/90"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/96"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/102"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/103"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/106"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/119"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/120"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/122"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/123"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/125"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/127"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/128"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/169/292/130"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/132"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/135"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/136"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/137"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/139"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/140"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/143"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/146"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/147"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/148"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/150"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/169/292/153"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/154"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/156"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/157"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/158"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/159"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/161"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/164"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/165"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/167"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/170"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/171"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/169/292/172"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/173"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/169/292/174"), (some "307/111/169/298/105/286"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/197/292/181"), (some "307/111/169/298/105/289"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/197/292/197"), (some "307/111/169/298/105/289"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/197/292/217"), (some "307/111/169/298/105/289"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/197/292/232"), (some "307/111/169/298/105/289"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/197/292/1"), (some "307/111/169/298/105/289"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/197/292/22"), (some "307/111/169/298/105/289"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/197/292/40"), (some "307/111/169/298/105/289"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/197/292/59"), (some "307/111/169/298/105/289"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/197/292/70"), (some "307/111/169/298/105/289"), (some ⟨2020, 2, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/197/292/0"), (some "307/107/28/298/105/259"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/197/292/105"), (some "307/107/28/298/105/259"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/197/292/134"), (some "307/107/28/298/105/259"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/197/292/152"), (some "307/107/28/298/105/259"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/197/292/169"), (some "307/107/28/298/105/259"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/217"), (some "307/107/28/298/105/261"), (some ⟨2017, 12, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/0"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/105"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/134"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/152"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/169"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/181"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/134/301/232/292/197"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/217"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/232"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/1"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/22"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/40"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/59"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/70"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/82"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/90"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/96"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/134/301/232/292/102"), (some "307/107/52/298/105"), (some ⟨2018, 1, 8, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
