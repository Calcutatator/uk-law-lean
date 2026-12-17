import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []
private def authorities1 : List StartAuthority := [⟨"502/143/194/466/130/468", ⟨2020, 11, 21, by decide +kernel⟩, ⟨["467/134/0/501/34/0", "467/134/0/501/34/130", "467/134/0/501/34/271"], []⟩, (some [.scotland]), .whole⟩]
private def authorities2 : List StartAuthority := [⟨"502/143/194/466/130/464", ⟨2020, 9, 7, by decide +kernel⟩, ⟨["467/134/0/501/34/374", "467/134/0/501/34/392", "467/134/0/501/34/404", "467/134/0/501/34/419"], []⟩, (some [.scotland]), .whole⟩]

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/449"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/450"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/452"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/453"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/454"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/455"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/457"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/458"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/460"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/2"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/4"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/5"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/6"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/7"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/8"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/9"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/11"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/12"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/14"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/18"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/19"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/20"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/22"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/23"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/24"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/25"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/26"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/27"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/29"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/31"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/32"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/34/0"), (some "502/143/194/466/130/468"), (some ⟨2020, 11, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2020, 11, 21, by decide +kernel⟩], 1),
  (⟨(some "467/134/0/501/34/130"), (some "502/143/194/466/130/468"), (some ⟨2020, 11, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2020, 11, 21, by decide +kernel⟩], 1),
  (⟨(some "467/134/0/501/34/271"), (some "502/143/194/466/130/468"), (some ⟨2020, 11, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities1, .wholeStartAgrees, [⟨2020, 11, 21, by decide +kernel⟩], 1),
  (⟨(some "467/134/0/501/34/374"), (some "502/143/194/466/130/464"), (some ⟨2020, 9, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2020, 9, 7, by decide +kernel⟩], 1),
  (⟨(some "467/134/0/501/34/392"), (some "502/143/194/466/130/464"), (some ⟨2020, 9, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2020, 9, 7, by decide +kernel⟩], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/34/404"), (some "502/143/194/466/130/464"), (some ⟨2020, 9, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2020, 9, 7, by decide +kernel⟩], 1),
  (⟨(some "467/134/0/501/34/419"), (some "502/143/194/466/130/464"), (some ⟨2020, 9, 7, by decide +kernel⟩), (some [.scotland]), .whole⟩, authorities2, .wholeStartAgrees, [⟨2020, 9, 7, by decide +kernel⟩], 1),
  (⟨(some "467/134/0/501/35"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/37"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/38"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/39"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/40"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/41"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/42"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/44"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/45"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/46"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/47"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/48"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/49"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/50"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/51"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/52"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/53"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/55"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/56"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/58"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/60"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/61"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/63"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/64"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/66"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/67"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/68"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/70"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/71"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/72"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/73"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/74"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/75"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/76"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/77"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/78"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/80"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/82"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/83"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/84"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/85"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/86"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/87"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/88"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/90"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/91"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "467/134/0/501/94"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/96"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/97"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/98"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/99"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/100"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/101"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/102"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/103"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/104"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/105"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "467/134/0/501/107"), none, (some ⟨2013, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
