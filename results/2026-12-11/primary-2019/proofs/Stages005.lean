import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "174/48/99/205/106"), (some "174/48/99/205/110/0/181"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"174/48/99/205/110/0/181", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["174/48/99/199/99", "174/48/99/205/101", "174/48/99/205/106", "174/48/99/205/109", "174/48/99/205/110", "174/48/99/205/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 9, 11, by decide +kernel⟩], 1),
  (⟨(some "174/48/99/205/109"), (some "174/48/99/205/110/0/181"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"174/48/99/205/110/0/181", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["174/48/99/199/99", "174/48/99/205/101", "174/48/99/205/106", "174/48/99/205/109", "174/48/99/205/110", "174/48/99/205/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 9, 11, by decide +kernel⟩], 1),
  (⟨(some "174/48/99/205/110"), (some "174/48/99/205/110/0/181"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"174/48/99/205/110/0/181", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["174/48/99/199/99", "174/48/99/205/101", "174/48/99/205/106", "174/48/99/205/109", "174/48/99/205/110", "174/48/99/205/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 9, 11, by decide +kernel⟩], 1),
  (⟨(some "174/48/99/205/112"), (some "174/48/99/205/110/0/181"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"174/48/99/205/110/0/181", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["174/48/99/199/99", "174/48/99/205/101", "174/48/99/205/106", "174/48/99/205/109", "174/48/99/205/110", "174/48/99/205/112"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 9, 11, by decide +kernel⟩], 1),
  (⟨(some "174/48/99/204/0"), (some "217/48/29/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"217/48/29/175/46", ⟨2020, 1, 1, by decide +kernel⟩, ⟨["174/48/99/199/46", "174/48/99/205/78", "174/48/99/205/99", "174/48/99/205/118", "174/48/99/205/130", "174/48/99/205/143", "174/48/99/205/155", "174/48/99/205/168", "174/48/99/205/1", "174/48/99/205/7", "174/48/99/205/18", "174/48/99/205/27", "174/48/99/205/32", "174/48/99/205/36", "174/48/99/205/38", "174/48/99/205/39", "174/48/99/205/42", "174/48/99/205/44", "174/48/99/205/47", "174/48/99/205/57", "174/48/99/205/58", "174/48/99/205/60", "174/48/99/205/62", "174/48/99/205/64", "174/48/99/205/67", "174/48/99/205/69", "174/48/99/205/72", "174/48/99/205/76", "174/48/99/205/79", "174/48/99/205/82", "174/48/99/205/84", "174/48/99/205/86", "174/48/99/205/88", "174/48/99/205/90", "174/48/99/205/91", "174/48/99/205/92", "174/48/99/204/0"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "174/48/99/204/0"), (some "174/48/99/205/110/0/179"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "174/48/99/204/46/198/0"), (some "174/48/99/205/110/0/181"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"174/48/99/205/110/0/181", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["174/48/99/199/99", "174/48/99/205/101", "174/48/99/205/106", "174/48/99/205/109", "174/48/99/205/110", "174/48/99/205/112"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "174/48/99/204/46/198/46"), (some "174/48/99/205/110/0/181"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"174/48/99/205/110/0/181", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["174/48/99/199/99", "174/48/99/205/101", "174/48/99/205/106", "174/48/99/205/109", "174/48/99/205/110", "174/48/99/205/112"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "174/48/99/204/46/198/78"), (some "174/48/99/205/110/0/181"), (some ⟨2019, 9, 11, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"174/48/99/205/110/0/181", ⟨2019, 9, 11, by decide +kernel⟩, ⟨["174/48/99/199/99", "174/48/99/205/101", "174/48/99/205/106", "174/48/99/205/109", "174/48/99/205/110", "174/48/99/205/112"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "176/48/0/205/78"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/99"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/118"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/0/205/130"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/38/46"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/38/78"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/47"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/62"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/64"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/67"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "176/48/0/205/76/130"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/79/99"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/82"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/84"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/0/205/86"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/88/46"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/88/118"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/90/0/177"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/91"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/98"), none, (some ⟨2021, 9, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/36"), none, (some ⟨2020, 10, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/38/0"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/38/99"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/39"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/42"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/44"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/0/205/57"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 3),
  (⟨(some "176/48/0/205/72"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/76/0"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/76/46"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/76/78"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/76/99"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/76/118"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/88/0"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/88/78"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/88/99"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/110"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/0/204/0/198/0"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/204/0/198/46"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/204/0/198/78"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/204/0/198/99"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/204/0/198/118"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/204/0/198/130"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/204/0/198/143"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/204/0/198/155"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/204/0/198/168"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/204/0/198/1"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/204/0/198/7"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/204/46/198/0"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/0/204/46/198/46"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/0"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/143"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/155"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/168"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/1"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/7"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/18"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/27"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/32"), none, (some ⟨2020, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/0/205/46"), (some "206/48/40/202/46/172"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/48/40/202/46/172", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["176/48/0/205/46"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/0/205/58"), (some "206/48/40/202/46/177"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/48/40/202/46/177", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["176/48/0/205/58"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/0/205/60"), (some "206/48/40/202/46/179"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/48/40/202/46/179", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["176/48/0/205/60"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/0/205/92"), (some "206/48/40/202/46/180"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/48/40/202/46/180", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["176/48/0/205/92"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/0/205/95"), (some "206/48/40/202/46/181"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/48/40/202/46/181", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["176/48/0/205/95"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/0/205/100"), (some "206/48/40/202/46/182"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/48/40/202/46/182", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["176/48/0/205/100"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/0/205/101"), (some "206/48/40/202/46/183"), (some ⟨2019, 6, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/48/40/202/46/183", ⟨2019, 6, 1, by decide +kernel⟩, ⟨["176/48/0/205/101"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2019, 6, 1, by decide +kernel⟩], 1),
  (⟨(some "176/48/99/205/0"), (some "206/48/45/202/46"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/99/205/46"), (some "206/48/45/202/46"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/99/204"), (some "206/48/45/202/46"), (some ⟨2019, 7, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, none, (some ⟨2023, 5, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 4),
  (⟨(some "176/48/130/205/130/0"), none, (some ⟨2023, 5, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/130/46"), none, (some ⟨2023, 5, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/1/0"), none, (some ⟨2023, 5, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 15 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/130/205/1/46"), none, (some ⟨2023, 5, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/1/78"), none, (some ⟨2023, 5, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/7"), none, (some ⟨2023, 5, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/0/46"), none, (some ⟨2023, 5, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/78/78"), none, (some ⟨2023, 5, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/78/99"), none, (some ⟨2023, 5, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/99/0"), none, (some ⟨2023, 5, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/99/46"), none, (some ⟨2023, 5, 15, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/0/0"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/0/46"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/46"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/78/0"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
