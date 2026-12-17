import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/301/22/292/90"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/96"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/102"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/103"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/106"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/119"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/120"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/122"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/123"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/125"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/127"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/128"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/301/22/292/130"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/132/0"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/132/152"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/135"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/136"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/137"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/139"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/140"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/143"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/152/105/254"), (some "307/111/138/298/105/263/273"), (some ⟨2020, 3, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/152/105/261"), (some "307/111/138/298/105/263/274"), (some ⟨2020, 3, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/111/138/298/105/263/274", ⟨2020, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/40/292/152/105/261"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/132/301/40/292/169"), (some "307/111/138/298/105/263/275"), (some ⟨2020, 3, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/301/40/292/22"), (some "307/111/138/298/105/263/276"), (some ⟨2020, 3, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/111/138/298/105/263/276", ⟨2020, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/40/292/22"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/132/301/40/292/40"), (some "307/111/138/298/105/263/308"), (some ⟨2020, 3, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/134"), (some "307/108/12/298/105/263/273"), (some ⟨2018, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/152"), (some "307/108/12/298/105/263/274"), (some ⟨2018, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/169"), (some "307/108/12/298/105/263/275"), (some ⟨2018, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/22"), (some "307/108/12/298/105/263/276"), (some ⟨2018, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/123/152/254"), (some "307/108/12/298/105/263/277"), (some ⟨2018, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/108/12/298/105/263/277", ⟨2018, 10, 31, by decide +kernel⟩, ⟨["306/107/132/301/40/292/123/152/254"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/40/292/40"), (some "307/108/12/298/105/263/308"), (some ⟨2018, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/90/169"), (some "307/108/12/298/105/263/309"), (some ⟨2018, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/108/12/298/105/263/309", ⟨2018, 10, 31, by decide +kernel⟩, ⟨["306/107/132/301/40/292/90/169", "306/107/132/301/40/292/90/181"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/40/292/90/181"), (some "307/108/12/298/105/263/309"), (some ⟨2018, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/108/12/298/105/263/309", ⟨2018, 10, 31, by decide +kernel⟩, ⟨["306/107/132/301/40/292/90/169", "306/107/132/301/40/292/90/181"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/40/292/96"), (some "307/108/12/298/105/263/310"), (some ⟨2018, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/108/12/298/105/263/310", ⟨2018, 10, 31, by decide +kernel⟩, ⟨["306/107/132/301/40/292/96"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/40/292/103"), (some "307/108/12/298/105/263/311"), (some ⟨2018, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/108/12/298/105/263/311", ⟨2018, 10, 31, by decide +kernel⟩, ⟨["306/107/132/301/40/292/103"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 10, 31, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/301/40/292/0"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/105"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/181"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/197"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/232"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/1"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/59"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/70"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/82"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/90/0"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/90/105"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/90/134"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/301/40/292/90/152"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/102"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/106"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/119"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/120"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/122"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "306/107/132/301/40/292/125"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/127"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/128"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/130"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/40/292/132"), (some "307/108/124/298/105/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/302/147"), (some "307/108/149/298/134/261"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .whole⟩, [⟨"307/108/149/298/134/261", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/302/147"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/148"), (some "307/108/149/298/134/263"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/148"), (some "313/108/141/298/105/259"), (some ⟨2018, 3, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/148"), (some "313/108/141/298/134/0/259"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/150"), (some "307/108/149/298/134/265"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/150"), (some "313/108/141/298/134/0/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/261", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/302/150"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/153"), (some "307/117/54/298/105/259"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/259", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/153"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/153"), (some "307/108/149/298/134/267"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/153"), (some "313/108/141/298/134/0/263"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/263", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/302/153"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/154"), (some "307/117/54/298/105/261"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/261", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/154"), (some "307/108/149/298/134/269"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/154"), (some "313/108/141/298/134/0/265"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/265", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/302/154"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/302/156"), (some "307/117/54/298/105/263"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/263", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/156"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/156"), (some "307/108/149/298/134/271"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/271", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/302/156"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/156"), (some "313/108/141/298/134/0/267"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/267", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/302/156"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/157"), (some "307/117/54/298/105/265"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/265", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/157"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/157"), (some "313/108/141/298/134/0/269"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/269", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/302/157"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/157"), (some "307/107/209/298/134/265"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/158"), (some "307/117/54/298/105/267"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/267", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/158"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/158"), (some "307/108/149/298/134/273"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/158"), (some "313/108/141/298/105/261"), (some ⟨2018, 3, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"313/108/141/298/105/261", ⟨2018, 3, 9, by decide +kernel⟩, ⟨["306/107/135/302/158"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/158"), (some "313/108/141/298/134/0/271"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/158"), (some "307/107/209/298/134/267"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/209/298/134/267", ⟨2017, 10, 1, by decide +kernel⟩, ⟨["306/107/135/302/158"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/159"), (some "307/117/54/298/105/269"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/269", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/159"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/302/159"), (some "307/108/149/298/134/278"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/278", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/302/159"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/159"), (some "313/108/141/298/134/0/273"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"313/108/141/298/134/0/273", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/135/302/159"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/161"), (some "307/108/149/298/134/280"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/161"), (some "307/107/209/298/105/289"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/164"), (some "307/108/149/298/134/282"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/164"), (some "307/107/209/298/105/291"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/165"), (some "307/117/54/298/105/271"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/271", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/165"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/165"), (some "307/108/149/298/134/284"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/165"), (some "307/107/209/298/134/269"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/167"), (some "307/117/54/298/105/273"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/273", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/167"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/167"), (some "307/108/149/298/134/286"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/286", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/302/167"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/170"), (some "307/117/54/298/105/278"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/278", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/170"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
