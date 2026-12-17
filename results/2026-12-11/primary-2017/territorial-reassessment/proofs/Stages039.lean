import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/302/217"), (some "307/108/124/298/105/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/232"), (some "307/108/124/298/105/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/1"), (some "307/108/124/298/105/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/22"), (some "307/108/124/298/105/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/40"), (some "307/108/124/298/105/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "307/108/124/298/105/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "306/107/132/302/70"), (some "307/108/124/298/105/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/82"), (some "307/108/46/298/152/254"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/254", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/302/82"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/90"), (some "307/108/124/298/105/259"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/96"), (some "307/108/124/298/105/259"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/102"), (some "307/108/46/298/152/259"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/302/102"), (some "307/108/124/298/105/259"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/103"), (some "307/108/124/298/105/259"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/106"), (some "307/108/124/298/105/259"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/119"), (some "307/108/46/298/152/261"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/261", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/302/119"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/120"), (some "307/108/124/298/105/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/122"), (some "307/108/124/298/105/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/122"), none, (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/123"), (some "307/108/124/298/105/261"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/125"), (some "307/107/31/298/105/261"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/31/298/105/261", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/125"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/127"), (some "307/107/31/298/105/263"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/31/298/105/263", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/127"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/128"), (some "307/107/31/298/105/265"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/31/298/105/265", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/130"), (some "307/108/124/298/105/263"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "307/108/124/298/105/263"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "306/107/132/302/132/105"), (some "307/108/124/298/105/263"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/132/105"), (some "307/107/31/298/134/152"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/132/152"), (some "307/107/31/298/105/267"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/31/298/105/267", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/132/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/135"), (some "307/108/124/298/105/263"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/135"), (some "307/107/31/298/134/152"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/136"), (some "307/108/124/298/105/263"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/136"), (some "307/107/31/298/134/152"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/137"), (some "307/108/124/298/105/263"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/137"), (some "307/107/31/298/134/152"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/139"), (some "307/108/124/298/105/263"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/140"), (some "307/108/124/298/105/263"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/302/143"), (some "307/108/124/298/105/263"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/146"), (some "307/108/124/298/105/263"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/146"), (some "307/107/31/298/134/169"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/147"), (some "307/108/124/298/105/263"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/148"), (some "307/108/46/298/152/263"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/263", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/302/148"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/150"), (some "307/108/46/298/105/254"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/105/254", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/150", "306/107/132/302/153", "306/107/132/302/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/153"), (some "307/108/46/298/105/254"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/105/254", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/150", "306/107/132/302/153", "306/107/132/302/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/154"), (some "307/108/46/298/105/254"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/105/254", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/150", "306/107/132/302/153", "306/107/132/302/154"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/156/0"), (some "307/108/124/298/105/265"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/156/134"), (some "307/108/124/298/105/265"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/156/0"), none, (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/156/134"), none, (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "307/108/124/298/105/265"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 3),
  (⟨(some "306/107/132/302/157"), (some "307/108/124/298/105/265"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/158/169"), (some "307/108/124/298/105/265"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/158/169"), none, (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/159/0"), (some "307/108/124/298/105/265"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/159/197"), (some "307/108/124/298/105/265"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/159/0"), none, (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/159/197"), none, (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/161"), (some "307/108/124/298/105/265"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/161"), none, (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/164"), (some "307/108/124/298/105/265"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/165"), (some "307/108/124/298/105/265"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/302/167"), (some "307/108/124/298/105/265"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/170"), (some "307/108/46/298/152/265"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/265", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/302/170"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/171"), (some "307/108/46/298/152/267"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/267", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/302/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/173"), (some "307/108/124/298/105/267"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/267", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/302/173", "306/107/132/302/174", "306/107/132/302/175"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/174"), (some "307/108/124/298/105/267"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/267", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/302/173", "306/107/132/302/174", "306/107/132/302/175"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/175"), (some "307/108/124/298/105/267"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/267", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/302/173", "306/107/132/302/174", "306/107/132/302/175"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/176"), (some "307/108/46/298/134/254"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/108/46/298/134/254", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["306/107/132/302/176"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/132/302/178"), (some "307/108/46/298/134/259"), (some ⟨2019, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/108/46/298/134/259", ⟨2019, 4, 1, by decide +kernel⟩, ⟨["306/107/132/302/178"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/132/302/179"), (some "307/108/124/298/105/269"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/269", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/302/179", "306/107/132/302/180", "306/107/132/302/182", "306/107/132/302/184"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/180"), (some "307/108/124/298/105/269"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/269", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/302/179", "306/107/132/302/180", "306/107/132/302/182", "306/107/132/302/184"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/182"), (some "307/108/124/298/105/269"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/269", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/302/179", "306/107/132/302/180", "306/107/132/302/182", "306/107/132/302/184"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/184"), (some "307/108/124/298/105/269"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/269", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/302/179", "306/107/132/302/180", "306/107/132/302/182", "306/107/132/302/184"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/302/185/0"), (some "307/107/31/298/105/269"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/31/298/105/269", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/185/0", "306/107/132/302/185/105", "306/107/132/302/185/134", "306/107/132/302/185/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/185/105"), (some "307/107/31/298/105/269"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/31/298/105/269", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/185/0", "306/107/132/302/185/105", "306/107/132/302/185/134", "306/107/132/302/185/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/185/134"), (some "307/107/31/298/105/269"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/31/298/105/269", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/185/0", "306/107/132/302/185/105", "306/107/132/302/185/134", "306/107/132/302/185/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/185/152"), (some "307/107/31/298/105/269"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/31/298/105/269", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/185/0", "306/107/132/302/185/105", "306/107/132/302/185/134", "306/107/132/302/185/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/185/169"), (some "307/108/46/298/105/259"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/187"), (some "307/107/31/298/105/271"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/31/298/105/271", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/187"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/188"), (some "307/108/124/298/105/271"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/188"), (some "307/107/31/298/134/217/254"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/189"), (some "307/108/124/298/105/271"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/189"), (some "307/107/31/298/134/217/259"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/190/0"), (some "307/108/124/298/105/271"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/190/0"), (some "307/107/31/298/134/217/261"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/302/190/105/254"), (some "307/107/31/298/105/273"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/31/298/105/273", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/190/105/254"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 1, by decide +kernel⟩], 1),
  (⟨none, (some "307/108/124/298/105/271"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "306/107/132/302/192"), (some "307/108/46/298/152/269"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/269", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/302/192", "306/107/132/302/193", "306/107/132/302/195"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/193"), (some "307/108/46/298/152/269"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/269", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/302/192", "306/107/132/302/193", "306/107/132/302/195"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/195"), (some "307/108/46/298/152/269"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/269", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/302/192", "306/107/132/302/193", "306/107/132/302/195"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/198"), (some "307/108/46/298/105/261"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/105/261", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/198"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/199"), (some "307/108/46/298/152/271"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/271", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/302/199"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/200"), (some "307/108/46/298/105/263"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/200"), (some "307/108/46/298/152/273"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/302/203"), (some "307/108/46/298/152/278"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/278", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/302/203"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/205"), (some "307/108/46/298/105/265"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/105/265", ⟨2019, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/205"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 1, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/302/206"), (some "307/107/31/298/105/278"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/31/298/105/278", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/302/206"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 1, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
