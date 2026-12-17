import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/460"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/2"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/5"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/6"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/7"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/11"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/12"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/14"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/18"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/19"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/20"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/22"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/23"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/24"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/25"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/26"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/27"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/29"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/31"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/32"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/34"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/35"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/37"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/38"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/39"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/40"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/41"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/42"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/44"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/45"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/46"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/47"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/50"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/51"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/52"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/53"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/55"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/56"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/58"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/63"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/64"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/66"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/67"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/68"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/70"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/71"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/72"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/73"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/74"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/75"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/76"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/77"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/80"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/82"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/83"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/84"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/85"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/86"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/87"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/88"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/90"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/94"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/96"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/97"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/98"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/99"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/100"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/102"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/103"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/105"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/107"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/109"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/113"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/115"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/116"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/118"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/120"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/121"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/122"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/123"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/124"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/125"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/126"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/129"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "507/134/43/500/81/495/132"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/133"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/142"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/145"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/148/0"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/148/130"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/149"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/150"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/151"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/154"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/155"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "507/134/43/500/81/495/161"), none, (some ⟨2012, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
