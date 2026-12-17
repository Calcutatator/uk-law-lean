import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/39/204/198/78/168"), (some "206/52/65/204"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/78/130"), (some "206/52/65/204"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/99/46/177"), (some "206/52/65/204"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/99/46/179"), (some "206/52/65/204"), (some ⟨2023, 12, 4, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/130/99"), (some "206/52/65/204"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/130/118"), (some "206/52/65/204"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/130/168"), (some "206/52/65/204"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/130/1"), (some "206/52/65/204"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/143/46"), (some "206/52/65/204"), (some ⟨2023, 9, 22, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/143/99"), (some "206/52/65/204"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/46/0"), none, (some ⟨2022, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/46/78"), none, (some ⟨2022, 11, 28, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/39/204/198/130/78"), none, (some ⟨2023, 1, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "206/51/56/202/46/177"), (some ⟨2022, 6, 24, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"206/51/56/202/46/177", ⟨2022, 6, 24, by decide +kernel⟩, ⟨["176/48/39/204/198/78/0", "176/48/39/204/198/78/130/172/212/171", "176/48/39/204/198/99/0", "176/48/39/204/198/99/46/172"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨none, (some "206/51/56/202/46/177"), (some ⟨2022, 6, 24, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/51/56/202/46/177", ⟨2022, 6, 24, by decide +kernel⟩, ⟨["176/48/39/204/198/78/0", "176/48/39/204/198/78/130/172/212/171", "176/48/39/204/198/99/0", "176/48/39/204/198/99/46/172"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "176/48/39/204/198/118"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/130/0"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/130/46"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/130/130"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/130/143"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/130/155"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/143/0"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/204/198/143/78"), none, (some ⟨2022, 1, 10, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/0"), (some "206/48/107/202/46"), (some ⟨2020, 1, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/48/107/202/46", ⟨2020, 1, 15, by decide +kernel⟩, ⟨["176/48/39/199/0", "176/48/39/205/0", "176/48/39/205/46", "176/48/39/205/78", "176/48/39/205/99", "176/48/39/205/118", "176/48/39/205/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 15, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/39/205/46"), (some "206/48/107/202/46"), (some ⟨2020, 1, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/48/107/202/46", ⟨2020, 1, 15, by decide +kernel⟩, ⟨["176/48/39/199/0", "176/48/39/205/0", "176/48/39/205/46", "176/48/39/205/78", "176/48/39/205/99", "176/48/39/205/118", "176/48/39/205/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 15, by decide +kernel⟩], 1),
  (⟨(some "176/48/39/205/78"), (some "206/48/107/202/46"), (some ⟨2020, 1, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/48/107/202/46", ⟨2020, 1, 15, by decide +kernel⟩, ⟨["176/48/39/199/0", "176/48/39/205/0", "176/48/39/205/46", "176/48/39/205/78", "176/48/39/205/99", "176/48/39/205/118", "176/48/39/205/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 15, by decide +kernel⟩], 1),
  (⟨(some "176/48/39/205/99"), (some "206/48/107/202/46"), (some ⟨2020, 1, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/48/107/202/46", ⟨2020, 1, 15, by decide +kernel⟩, ⟨["176/48/39/199/0", "176/48/39/205/0", "176/48/39/205/46", "176/48/39/205/78", "176/48/39/205/99", "176/48/39/205/118", "176/48/39/205/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 15, by decide +kernel⟩], 1),
  (⟨(some "176/48/39/205/118"), (some "206/48/107/202/46"), (some ⟨2020, 1, 15, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/48/107/202/46", ⟨2020, 1, 15, by decide +kernel⟩, ⟨["176/48/39/199/0", "176/48/39/205/0", "176/48/39/205/46", "176/48/39/205/78", "176/48/39/205/99", "176/48/39/205/118", "176/48/39/205/64"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2020, 1, 15, by decide +kernel⟩], 1),
  (⟨(some "176/48/39/205/92"), (some "206/53/93/202/46"), (some ⟨2024, 12, 26, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/39/205/100"), (some "206/55/85/202/46"), (some ⟨2026, 11, 27, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"206/55/85/202/46", ⟨2026, 11, 27, by decide +kernel⟩, ⟨["176/48/39/205/100"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2026, 11, 27, by decide +kernel⟩], 1),
  (⟨(some "209/48/0/205/0"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/205/46"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/0"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/0"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/46"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/78"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "209/48/0/204/46/198/99"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/118"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/130"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/143"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/155"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/168"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/1"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/7"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/18"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/27"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/32"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/36"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "209/48/0/204/46/198/38"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/39"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/42"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/44"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/47"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/57"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/58"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/60"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/62"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/64"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/67"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/69"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "209/48/0/204/46/198/72"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/76"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/79"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/82"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/84"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/86"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/88"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/90"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/91"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/92"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/46/198/95"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/78/198/0"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "209/48/0/204/78/198/46"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/78/198/78"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/78/198/99"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/78/198/118"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/78/198/130"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/78/198/143"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/78/198/155"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/78/198/168"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/78/198/1"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/78/198/7"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/78/198/18"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "209/48/0/204/78/198/27"), (some "211/48/34/175/46"), (some ⟨2020, 1, 1, by decide +kernel⟩), (some [.england]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "210/48/0/205/142"), (some "210/49/32/204/18/198/155/46"), (some ⟨2020, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/205/144"), (some "210/49/32/204/18/198/155/46"), (some ⟨2020, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/205/145"), (some "210/49/32/204/18/198/155/46"), (some ⟨2020, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/205/146"), (some "210/49/32/204/18/198/155/46"), (some ⟨2020, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/205/147"), (some "210/49/32/204/18/198/155/46"), (some ⟨2020, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/205/148"), (some "210/49/32/204/18/198/155/46"), (some ⟨2020, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/205/149"), (some "210/49/32/204/18/198/155/46"), (some ⟨2020, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/205/150"), (some "210/49/32/204/18/198/155/46"), (some ⟨2020, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/205/151"), (some "210/49/32/204/18/198/155/46"), (some ⟨2020, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/205/152"), (some "210/49/32/204/18/198/155/46"), (some ⟨2020, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/205/153"), (some "210/49/32/204/18/198/155/46"), (some ⟨2020, 7, 23, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "210/48/0/204/118/198/0"), (some "210/48/0/204/118/198/90"), (some ⟨2020, 4, 6, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
