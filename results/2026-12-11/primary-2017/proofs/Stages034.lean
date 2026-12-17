import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/106/302/143"), (some "307/107/240/298/134/265"), (some ⟨2017, 9, 22, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/240/298/134/265", ⟨2017, 9, 22, by decide +kernel⟩, ⟨["306/107/106/302/143"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/106/302/146"), (some "307/107/240/298/134/267"), (some ⟨2017, 9, 22, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/240/298/134/267", ⟨2017, 9, 22, by decide +kernel⟩, ⟨["306/107/106/302/146"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 9, 22, by decide +kernel⟩], 1),
  (⟨(some "306/107/106/302/147"), (some "307/107/210/298/105/273"), (some ⟨2017, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/210/298/105/273", ⟨2017, 7, 19, by decide +kernel⟩, ⟨["306/107/106/302/147"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 19, by decide +kernel⟩], 1),
  (⟨(some "306/107/106/302/148"), (some "307/108/126/298/134"), (some ⟨2018, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/106/302/154"), (some "307/107/210/298/105/278"), (some ⟨2017, 7, 19, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/210/298/105/278", ⟨2017, 7, 19, by decide +kernel⟩, ⟨["306/107/106/302/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 19, by decide +kernel⟩], 1),
  (⟨(some "306/107/106/301/0/292/0"), (some "307/108/148/298/134/259"), (some ⟨2018, 1, 31, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/106/301/105/292/0"), (some "307/108/148/298/105/261"), (some ⟨2018, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/148/298/105/261", ⟨2018, 1, 16, by decide +kernel⟩, ⟨["306/107/106/302/1", "306/107/106/301/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 16, by decide +kernel⟩], 1),
  (⟨(some "306/107/106/301/105/292/105"), (some "307/108/148/298/105/261"), (some ⟨2018, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/148/298/105/261", ⟨2018, 1, 16, by decide +kernel⟩, ⟨["306/107/106/302/1", "306/107/106/301/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 16, by decide +kernel⟩], 1),
  (⟨(some "306/107/106/301/105/292/134"), (some "307/108/148/298/105/261"), (some ⟨2018, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/148/298/105/261", ⟨2018, 1, 16, by decide +kernel⟩, ⟨["306/107/106/302/1", "306/107/106/301/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 16, by decide +kernel⟩], 1),
  (⟨(some "306/107/106/301/105/292/152"), (some "307/108/148/298/105/261"), (some ⟨2018, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/148/298/105/261", ⟨2018, 1, 16, by decide +kernel⟩, ⟨["306/107/106/302/1", "306/107/106/301/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 16, by decide +kernel⟩], 1),
  (⟨(some "306/107/106/301/105/292/169"), (some "307/108/148/298/105/261"), (some ⟨2018, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/148/298/105/261", ⟨2018, 1, 16, by decide +kernel⟩, ⟨["306/107/106/302/1", "306/107/106/301/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 16, by decide +kernel⟩], 1),
  (⟨(some "306/107/106/301/105/292/181"), (some "307/108/148/298/105/261"), (some ⟨2018, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/148/298/105/261", ⟨2018, 1, 16, by decide +kernel⟩, ⟨["306/107/106/302/1", "306/107/106/301/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 16, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/106/301/105/292/197"), (some "307/108/148/298/105/261"), (some ⟨2018, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/148/298/105/261", ⟨2018, 1, 16, by decide +kernel⟩, ⟨["306/107/106/302/1", "306/107/106/301/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 16, by decide +kernel⟩], 1),
  (⟨(some "306/107/106/301/105/292/217"), (some "307/108/148/298/105/261"), (some ⟨2018, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/148/298/105/261", ⟨2018, 1, 16, by decide +kernel⟩, ⟨["306/107/106/302/1", "306/107/106/301/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 16, by decide +kernel⟩], 1),
  (⟨(some "306/107/106/301/105/292/232"), (some "307/108/148/298/105/261"), (some ⟨2018, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/148/298/105/261", ⟨2018, 1, 16, by decide +kernel⟩, ⟨["306/107/106/302/1", "306/107/106/301/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 16, by decide +kernel⟩], 1),
  (⟨(some "306/107/106/301/105/292/1"), (some "307/108/148/298/105/261"), (some ⟨2018, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/148/298/105/261", ⟨2018, 1, 16, by decide +kernel⟩, ⟨["306/107/106/302/1", "306/107/106/301/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 16, by decide +kernel⟩], 1),
  (⟨(some "306/107/106/301/134/292/0"), (some "307/108/177/298/134/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/106/301/134/292/134"), (some "307/108/177/298/134/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/106/301/134/292/152"), (some "307/108/177/298/134/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/106/301/134/292/169"), (some "307/108/177/298/134/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/106/301/134/292/217"), (some "307/108/177/298/134/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/119/302/96"), (some "307/108/207/298/105"), (some ⟨2018, 6, 26, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/207/298/105", ⟨2018, 6, 26, by decide +kernel⟩, ⟨["306/107/119/302/96"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/120/302/128"), (some "287/112/93/298/105/254"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/136/134"), (some "287/112/93/298/105/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/302/137/169"), (some "287/112/93/298/105/261"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/137/181"), (some "287/112/93/298/105/261"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/140/152"), (some "287/112/93/298/105/263"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/0"), (some "307/112/201/298/105/0/254"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/105"), (some "307/112/201/298/105/0/254"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/134"), (some "307/112/201/298/105/0/254"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/197"), (some "307/112/201/298/105/0/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/1"), (some "307/112/201/298/105/0/261"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/59"), (some "307/112/201/298/105/0/263"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/70"), (some "307/112/201/298/105/0/265"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/82"), (some "307/112/201/298/105/0/267"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/90"), (some "307/112/201/298/105/0/269"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/302/96"), (some "307/112/201/298/105/0/271"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/103"), (some "307/112/201/298/105/0/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/106"), (some "307/112/201/298/105/0/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/119"), (some "307/112/201/298/105/0/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/120"), (some "307/112/201/298/105/0/278"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/120"), (some "307/112/201/298/105/105/254"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/122"), (some "307/112/201/298/105/0/280"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/122"), (some "307/112/201/298/105/105/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/123"), (some "307/112/201/298/105/0/282"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/125"), (some "307/112/201/298/105/0/284"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/125"), (some "307/112/201/298/105/105/261"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/136/0"), (some "307/112/201/298/105/0/286"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/302/136/152"), (some "307/112/201/298/105/0/289"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/137/0"), (some "307/112/201/298/105/0/291"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/137/197"), (some "307/112/201/298/105/0/295"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/139"), (some "307/112/201/298/105/0/297"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/302/173"), (some "307/112/201/298/105/0/300"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/0"), (some "307/112/201/298/134/254"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/105"), (some "307/112/201/298/134/254"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/197"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/217"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/232"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/1"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/22"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/0/292/40"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/59"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/70"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/82"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/90"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/96"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/102"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/103"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/106"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/119"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/120"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/122"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/0/292/123"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/125"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/0/292/127"), (some "307/112/201/298/134/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/134"), (some "307/112/201/298/152/254"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/152"), (some "307/112/201/298/152/259"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/169"), (some "307/112/201/298/152/261"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/96"), (some "307/112/201/298/152/263"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/102"), (some "307/112/201/298/152/265"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/103"), (some "307/112/201/298/152/265"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/127"), (some "307/112/201/298/152/267"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/130"), (some "307/112/201/298/152/269"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/132"), (some "307/112/201/298/152/269"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/120/301/169/292/135"), (some "307/112/201/298/152/269"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/136"), (some "307/112/201/298/152/269"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/137"), (some "307/112/201/298/152/269"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/139"), (some "307/112/201/298/152/269"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/140"), (some "307/112/201/298/152/269"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/143"), (some "307/112/201/298/152/269"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/146"), (some "307/112/201/298/152/269"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/147"), (some "307/112/201/298/152/271"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/150"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/153"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/154"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/120/301/169/292/156"), (some "307/112/201/298/152/273"), (some ⟨2021, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
