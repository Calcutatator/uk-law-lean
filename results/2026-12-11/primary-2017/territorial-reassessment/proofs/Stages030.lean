import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "307/108/142/298/152/297"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/142/298/152/297", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/170/0", "306/107/90/302/170/134", "306/107/90/302/170/152", "306/107/90/302/170/169", "306/107/90/302/170/181", "306/107/90/302/170/197"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "306/107/90/302/171"), (some "307/108/142/298/152/300"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/142/298/152/300", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/171"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/90/302/172/105"), (some "307/108/142/298/152/304"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/142/298/152/304", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/172/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/90/302/173/0"), (some "307/108/142/298/152/305"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/108/142/298/152/305", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/173/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/90/302/175/105"), (some "307/108/142/298/152/308"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/142/298/152/308", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/175/105", "306/107/90/302/175/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/90/302/175/134"), (some "307/108/142/298/152/308"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/142/298/152/308", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/175/105", "306/107/90/302/175/134"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/90/302/176"), (some "307/108/142/298/152/312"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/108/142/298/152/312", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/176"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/90/302/176"), (some "307/107/44/298/105/254"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/44/298/105/254", ⟨2018, 1, 15, by decide +kernel⟩, ⟨["306/107/90/302/176"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/90/302/178"), (some "307/108/142/298/152/314"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/142/298/152/314", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/178"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/90/302/179"), (some "307/107/44/298/105/261"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/107/44/298/105/261", ⟨2018, 1, 15, by decide +kernel⟩, ⟨["306/107/90/302/179"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 1, 15, by decide +kernel⟩], 1),
  (⟨(some "306/107/90/302/180"), (some "307/108/142/298/152/315"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/142/298/152/315", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/180"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/90/302/182"), (some "307/108/142/298/152/316"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/142/298/152/316", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/182"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/90/301/105/292/197"), (some "307/108/168/298/134/300"), (some ⟨2018, 6, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/105/292/217"), (some "307/108/168/298/134/300"), (some ⟨2018, 6, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/105/292/232"), (some "307/108/168/298/134/300"), (some ⟨2018, 6, 29, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/105/292/0"), (some "307/108/142/298/152/255"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/108/142/298/152/255", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/301/105/293/0", "306/107/90/301/105/292/0", "306/107/90/301/105/292/105", "306/107/90/301/105/292/134", "306/107/90/301/105/292/152", "306/107/90/301/105/292/169", "306/107/90/301/105/292/181"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/90/301/105/292/105"), (some "307/108/142/298/152/255"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/108/142/298/152/255", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/301/105/293/0", "306/107/90/301/105/292/0", "306/107/90/301/105/292/105", "306/107/90/301/105/292/134", "306/107/90/301/105/292/152", "306/107/90/301/105/292/169", "306/107/90/301/105/292/181"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/90/301/105/292/134"), (some "307/108/142/298/152/255"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/108/142/298/152/255", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/301/105/293/0", "306/107/90/301/105/292/0", "306/107/90/301/105/292/105", "306/107/90/301/105/292/134", "306/107/90/301/105/292/152", "306/107/90/301/105/292/169", "306/107/90/301/105/292/181"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/90/301/105/292/152"), (some "307/108/142/298/152/255"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/108/142/298/152/255", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/301/105/293/0", "306/107/90/301/105/292/0", "306/107/90/301/105/292/105", "306/107/90/301/105/292/134", "306/107/90/301/105/292/152", "306/107/90/301/105/292/169", "306/107/90/301/105/292/181"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/90/301/105/292/169"), (some "307/108/142/298/152/255"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/108/142/298/152/255", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/301/105/293/0", "306/107/90/301/105/292/0", "306/107/90/301/105/292/105", "306/107/90/301/105/292/134", "306/107/90/301/105/292/152", "306/107/90/301/105/292/169", "306/107/90/301/105/292/181"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/90/301/105/292/181"), (some "307/108/142/298/152/255"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/108/142/298/152/255", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/301/105/293/0", "306/107/90/301/105/292/0", "306/107/90/301/105/292/105", "306/107/90/301/105/292/134", "306/107/90/301/105/292/152", "306/107/90/301/105/292/169", "306/107/90/301/105/292/181"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/90/301/134/292/59"), (some "307/108/243/298/134/259"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/70"), (some "307/108/243/298/134/259"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/82"), (some "307/108/243/298/134/259"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/90/301/134/292/90"), (some "307/108/243/298/134/259"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/96"), (some "307/108/243/298/134/259"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/102"), (some "307/108/243/298/134/259"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/103"), (some "307/108/243/298/134/259"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/106"), (some "307/108/243/298/134/259"), (some ⟨2018, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/0"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/105"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/134"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/152"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/169"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/181"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/197"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/90/301/134/292/217"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/232"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/1"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/22"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/40"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/119"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/120"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/122"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/134/292/123"), (some "307/108/142/298/152/260"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/90/301/152/292/0"), (some "307/108/142/298/152/262/273"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/108/142/298/152/262/273", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/301/152/292/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/90/301/152/292/152"), (some "307/108/142/298/152/262/274"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"307/108/142/298/152/262/274", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/301/152/292/152"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "306/107/90/301/152/292/82/0"), (some "307/108/142/298/152/262/275"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/108/142/298/152/262/275", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/301/152/292/82/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/90/301/152/292/82/105"), (some "307/108/142/298/152/262/276"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/108/142/298/152/262/276", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/301/152/292/82/105"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/90/301/152/292/90"), (some "307/108/142/298/152/262/308"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/142/298/152/262/308", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/301/152/292/90"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/90/301/152/292/0"), (some "307/107/44/298/105/259/273"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/44/298/105/259/273", ⟨2018, 1, 15, by decide +kernel⟩, ⟨["306/107/90/301/152/292/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/90/301/152/292/152"), (some "307/107/44/298/105/259/274"), (some ⟨2018, 1, 15, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/107/44/298/105/259/274", ⟨2018, 1, 15, by decide +kernel⟩, ⟨["306/107/90/301/152/292/152"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/90/302/140"), (some "307/108/142/298/152/265"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/142/298/152/265", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/140"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/90/302/143"), (some "307/108/142/298/152/267"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/142/298/152/267", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/143"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/90/302/146/0"), (some "307/108/142/298/152/269"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/142/298/152/269", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/146/0", "306/107/90/302/146/105", "306/107/90/302/146/152", "306/107/90/302/146/169"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/90/302/146/105"), (some "307/108/142/298/152/269"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/142/298/152/269", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/146/0", "306/107/90/302/146/105", "306/107/90/302/146/152", "306/107/90/302/146/169"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/90/302/146/152"), (some "307/108/142/298/152/269"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/142/298/152/269", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/146/0", "306/107/90/302/146/105", "306/107/90/302/146/152", "306/107/90/302/146/169"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/90/302/146/169"), (some "307/108/142/298/152/269"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"307/108/142/298/152/269", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/146/0", "306/107/90/302/146/105", "306/107/90/302/146/152", "306/107/90/302/146/169"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2018, 4, 1, by decide +kernel⟩], 1),
  (⟨(some "306/107/90/302/146/134"), (some "307/108/142/298/152/271"), (some ⟨2018, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"307/108/142/298/152/271", ⟨2018, 4, 1, by decide +kernel⟩, ⟨["306/107/90/302/146/134"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "306/107/96/302/0"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/96/302/105"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/134"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/169"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/181"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/197"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/217"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/232"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/1"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/22"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/40"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/59"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/70"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/96/302/82"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/90"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/96"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/102"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/103"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/106"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/119"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/120"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/122"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/123"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/125"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/127"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "306/107/96/302/128"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/130"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/132"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/135"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/136"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/137"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/139"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/140"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/143"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/146"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/147"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "306/107/96/302/148"), (some "307/108/249/298/105/259"), (some ⟨2018, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
