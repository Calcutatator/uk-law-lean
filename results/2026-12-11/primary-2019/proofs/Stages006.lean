import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/130/205/78/46"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/78/118"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/78/130"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/78/78"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/78/99"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/99/0"), (some "206/53/47/202/46/0"), (some ⟨2024, 2, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/99/46"), (some "206/53/47/202/46/0"), (some ⟨2024, 2, 6, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/99/0"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/99/46"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/99/78"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/99/99"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .targetUnresolved, [], 4)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 15 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/130/205/118/46/172/185"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/46/172/186"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/46/172/187"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/46/172/188"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/46/172/212"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/46/172/213"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/46/172/214"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/46/172/215"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/46/172/189"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/46/172/218"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/78"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/130/205/118/130"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/155/172/185"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/155/172/186"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/155/172/187"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/155/172/188"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/155/172/212"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/155/172/213"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/155/172/214"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/155/172/215"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/155/172/189"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/155/172/218"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/168"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/130/205/118/7/172/185"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/7/172/186"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/7/172/187"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/7/172/188"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/7/172/212"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/7/172/213"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/7/172/214"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/7/172/215"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/7/172/189"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/7/172/218"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/118/18"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/130/0"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/130/205/130/46"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/130/78"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/130/99"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/143"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/155"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/168"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/1/0"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/1/46"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/1/78"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/1/99"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/7"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/130/205/18"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/130/205/27"), (some "206/53/47/202/46/46"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/0"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/46"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/72"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/86/0"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/86/46"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/86/78"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/88"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/90"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/91"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/92"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/95"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/143/205/98"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/100"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/101"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/106"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/109"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/110"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/112"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/113"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/114"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/115"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/117"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/119"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "176/48/143/205/120"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/121"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/123"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/124"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/125"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/126/0"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/126/46"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/126/118"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/128"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/129"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/131/0"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "176/48/143/205/131/46"), (some "206/50/111/202/46"), (some ⟨2021, 12, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
