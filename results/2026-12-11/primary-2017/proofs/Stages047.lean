import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/301/217/292/128"), (some "307/108/149/298/134/299"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/299", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/217/292/130"), (some "307/108/149/298/134/299"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/299", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/217/292/132"), (some "307/108/149/298/134/299"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/299", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/217/292/135"), (some "307/108/149/298/134/299"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/299", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/217/292/136"), (some "307/108/149/298/134/299"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/299", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/217/292/137"), (some "307/108/149/298/134/299"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/299", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/217/292/139"), (some "307/108/149/298/134/299"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/299", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/217/292/140"), (some "307/108/149/298/134/299"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/299", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/217/292/143"), (some "307/108/149/298/134/299"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/299", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/217/292/146"), (some "307/108/149/298/134/299"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/299", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/217/292/147"), (some "307/108/149/298/134/299"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/299", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/217/292/148"), (some "307/108/149/298/134/299"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/299", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/301/217/292/150"), (some "307/108/149/298/134/299"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/299", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/217/292/153"), (some "307/108/149/298/134/299"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/299", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/301/217/292/154"), (some "307/108/149/298/134/299"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/149/298/134/299", ⟨2018, 5, 1, by decide +kernel⟩, ⟨["306/107/135/301/217"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/143"), (some "307/117/54/298/105/254"), (some ⟨2026, 2, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/117/54/298/105/254", ⟨2026, 2, 12, by decide +kernel⟩, ⟨["306/107/135/302/143"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/146"), (some "307/108/149/298/134/259"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/146"), (some "307/107/209/298/134/263"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/152"), (some "307/107/57/298/105/254"), (some ⟨2017, 12, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [⟨"307/107/57/298/105/254", ⟨2017, 12, 28, by decide +kernel⟩, ⟨["306/107/135/302/152"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/135/302/152"), (some "307/107/27/298/105"), (some ⟨2017, 11, 22, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/152"), (some "307/107/209/298/105/274/279"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/169"), (some "307/107/209/298/105/254"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/254", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/169"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/181"), (some "307/107/209/298/105/259"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/259", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/181"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/217"), (some "307/107/209/298/105/261"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/261", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/302/70"), (some "307/107/209/298/105/263"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/82"), (some "307/107/209/298/105/265"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/90"), (some "307/107/209/298/105/267"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/267", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/90"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/96"), (some "307/107/209/298/105/269"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/269", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/96"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/120"), (some "307/107/209/298/105/273"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/209/298/105/273", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/120"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/125"), (some "307/107/209/298/105/278"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/278", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/125"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/127/105"), (some "307/107/209/298/105/280"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/280", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/127/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/128"), (some "307/107/209/298/105/282"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/282", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/128"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/135/0"), (some "307/107/209/298/105/284"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/209/298/105/284", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/135/0", "306/107/135/302/135/105"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/135/105"), (some "307/107/209/298/105/284"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/209/298/105/284", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/135/0", "306/107/135/302/135/105"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/136"), (some "307/112/194/298/105"), (some ⟨2021, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/112/194/298/105", ⟨2021, 6, 30, by decide +kernel⟩, ⟨["306/107/135/302/136"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/136"), (some "307/108/196/298/105"), (some ⟨2018, 6, 30, by decide +kernel⟩), none, .qualified⟩, [⟨"307/108/196/298/105", ⟨2018, 6, 30, by decide +kernel⟩, ⟨["306/107/135/302/136"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/135/302/137"), (some "307/107/209/298/134/254"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/134/254", ⟨2017, 10, 1, by decide +kernel⟩, ⟨["306/107/135/302/137"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/139"), (some "307/107/209/298/134/259"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/134/259", ⟨2017, 10, 1, by decide +kernel⟩, ⟨["306/107/135/302/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/135/302/143"), (some "307/108/149/298/134/254"), (some ⟨2018, 5, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/143"), (some "313/108/141/298/105/254"), (some ⟨2018, 3, 9, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/143"), (some "313/108/141/298/134/0/254"), (some ⟨2018, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/143"), (some "307/107/209/298/134/261"), (some ⟨2017, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/135/302/119/169"), (some "307/107/209/298/105/271"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"307/107/209/298/105/271", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/119/169"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/135/302/140"), (some "307/107/209/298/105/286"), (some ⟨2017, 7, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"307/107/209/298/105/286", ⟨2017, 7, 31, by decide +kernel⟩, ⟨["306/107/135/302/140"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2017, 7, 31, by decide +kernel⟩], 1),
  (⟨(some "306/107/137/302/182/0"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/302/182/105"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/302/182/134"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/302/184/0"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/137/302/184/105"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/302/184/134"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/302/184/152"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/302/184/169"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/0"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/105"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/134"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/152"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/169"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/181"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/197"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/217"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/137/301/70/292/232"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/1"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/22"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/40"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/59"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/70"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/82"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/90"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/96"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/102"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/103"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/106"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/137/301/70/292/119"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/120"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/122"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/123"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/125"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/127"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/128"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/130"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/132"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/135"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/136"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/137"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/137/301/70/292/139"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/140"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/143"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/146"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/147"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/148"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/150"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/153"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/154"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/156"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/157"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/137/301/70/292/158"), (some "307/112/17/298/105"), (some ⟨2026, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
