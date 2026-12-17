import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/32/205/121"), (some "206/49/74/202/46/194"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/74/202/46/194", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/121"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 1, by decide +kernel⟩], 1),
  (⟨none, (some "206/49/74/202/46/196"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"206/49/74/202/46/196", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/123/46", "176/48/32/205/123/78/177"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "176/48/32/205/124"), (some "206/49/74/202/46/197"), (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/74/202/46/197", ⟨2020, 10, 1, by decide +kernel⟩, ⟨["176/48/32/205/124"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/32/205/39"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/42"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/44"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/47"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/57"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/58"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/60"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/62"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/64"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/32/205/67"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/69"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/72"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/76"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/79"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/82"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/86"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/88"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/90"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/91"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/92"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/95"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/32/204/46/198/0"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/84"), (some "206/48/103/202/46/172"), (some ⟨2019, 12, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/48/103/202/46/172", ⟨2019, 12, 21, by decide +kernel⟩, ⟨["176/48/32/205/84"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 12, 21, by decide +kernel⟩], 1),
  (⟨(some "176/48/32/205/98"), (some "206/48/103/202/46/177"), (some ⟨2019, 12, 21, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/48/103/202/46/177", ⟨2019, 12, 21, by decide +kernel⟩, ⟨["176/48/32/205/98"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 12, 21, by decide +kernel⟩], 1),
  (⟨(some "176/48/32/205/110"), (some "206/48/104/202/46"), (some ⟨2019, 12, 31, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/115"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/117"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/119/0"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/119/46"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/119/99"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "176/48/32/205/125"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/126"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/32/205/127"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/129"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/131"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/132"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/204/0/198/0"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/204/0/198/78"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/204/0/198/99"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/204/0/198/118"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/32/205/38/0"), none, (some ⟨2019, 10, 11, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/36/205/0"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/46"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/78"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/36/205/99"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/118"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/130"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/143"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/155"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/168"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/1"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/7"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/18"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/27"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/32"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/36"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/36/205/38"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/39"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/42"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/44"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/47"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/57"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/58"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/60"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/62"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/64"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/67"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/69"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/36/205/72"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/205/76"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/204/198/0"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/204/198/46"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/204/198/78"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/204/198/99"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/204/198/118"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/204/198/130"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/204/198/143"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/204/198/155"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/204/198/168"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/204/198/1"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/36/204/198/7"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/204/198/18"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/204/198/27"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/204/198/32"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/36/204/198/36"), (some "206/49/139/202/46"), (some ⟨2020, 3, 23, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/49/139/202/46", ⟨2020, 3, 23, by decide +kernel⟩, ⟨["176/48/36"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "176/48/39/205/130"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/143"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/155"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/168"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/1"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/7"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/18"), (some "206/49/108/202/46/172"), (some ⟨2021, 1, 14, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
