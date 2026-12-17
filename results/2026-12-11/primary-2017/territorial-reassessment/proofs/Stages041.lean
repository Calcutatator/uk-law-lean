import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/301/152/292/197"), (some "307/107/31/298/105/291/274"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/152/292/40"), (some "307/107/31/298/105/291/275"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/169/292/0"), (some "307/108/124/298/105/297"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/297", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/301/169"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/169/292/105"), (some "307/108/124/298/105/297"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/297", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/301/169"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/169/292/134"), (some "307/108/124/298/105/297"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/297", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/301/169"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/169/292/152"), (some "307/108/124/298/105/297"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/297", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/301/169"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/169/292/169"), (some "307/108/124/298/105/297"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/297", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/301/169"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/169/292/181"), (some "307/108/124/298/105/297"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/297", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/301/169"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/169/292/197"), (some "307/108/124/298/105/297"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/297", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/301/169"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/169/292/217"), (some "307/108/124/298/105/297"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/297", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/301/169"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/169/292/232"), (some "307/108/124/298/105/297"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/105/297", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/132/301/169"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/181/292/181"), (some "307/108/46/298/105/267"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/301/181/292/197"), (some "307/108/46/298/105/267"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/181/292/217"), (some "307/108/46/298/105/267"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/181/292/232"), (some "307/108/46/298/105/267"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/181/292/1"), (some "307/108/46/298/105/267"), (some ⟨2019, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/181/292/0"), (some "307/107/31/298/105/295/273"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/181/292/105"), (some "307/107/31/298/105/295/273"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/181/292/134"), (some "307/107/31/298/105/295/273"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/181/292/152"), (some "307/107/31/298/105/295/273"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/181/292/169"), (some "307/107/31/298/105/295/273"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/181/292/22"), (some "307/107/31/298/105/295/274"), (some ⟨2018, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/197/292/0"), (some "307/108/46/298/152/286"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/286", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/197/292/105"), (some "307/108/46/298/152/286"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/286", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/301/197/292/134"), (some "307/108/46/298/152/286"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/286", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/197/292/152"), (some "307/108/46/298/152/286"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/286", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/197/292/169"), (some "307/108/46/298/152/286"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/286", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/197"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/0"), (some "307/108/46/298/152/286"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/286", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/197"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/132/301/217/292/105"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/134"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/152"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/169"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/181"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/197"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/217"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/232"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/301/217/292/1"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/22"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/40"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/59"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/70"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/82"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/90"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/96"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/102"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/103"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/106"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/119"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/301/217/292/120"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/122"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/123"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/125"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/217/292/127"), (some "307/108/46/298/152/289"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/46/298/152/289", ⟨2019, 8, 1, by decide +kernel⟩, ⟨["306/107/132/301/217"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 8, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/0"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/105"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/134"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/152"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/169"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/181"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/197"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/301/232/292/217"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/232"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/1"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/22"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/40"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/59"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/70"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/82"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/90"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/96"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/102"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/103"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/301/232/292/106"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/119"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/120"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/232/292/122"), (some "307/108/124/298/134/263"), (some ⟨2018, 3, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/124/298/134/263", ⟨2018, 3, 30, by decide +kernel⟩, ⟨["306/107/132/301/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 3, 30, by decide +kernel⟩], 1),
  (⟨(some "306/107/132/301/1/292/0"), (some "307/107/31/298/105/297"), (some ⟨2018, 1, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/107/31/298/105/297", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/301/1"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/132/301/1/292/105"), (some "307/107/31/298/105/297"), (some ⟨2018, 1, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/107/31/298/105/297", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/301/1"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/132/301/1/292/134"), (some "307/107/31/298/105/297"), (some ⟨2018, 1, 1, by decide +kernel⟩), none, .qualified⟩, [⟨"307/107/31/298/105/297", ⟨2018, 1, 1, by decide +kernel⟩, ⟨["306/107/132/301/1"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/132/301/22/292/169"), (some "307/108/46/298/152/291"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/197"), (some "307/108/46/298/152/291"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/217"), (some "307/108/46/298/152/291"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/232"), (some "307/108/46/298/152/291"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/22"), (some "307/108/46/298/152/291"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/132/301/22/292/132/105"), (some "307/108/46/298/152/291"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/132/134"), (some "307/108/46/298/152/291"), (some ⟨2019, 8, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/0"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/105"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/134"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/152"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/181"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/1"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/40"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/59"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/70"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/132/301/22/292/82"), (some "307/108/124/298/105/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
