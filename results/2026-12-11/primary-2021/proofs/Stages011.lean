import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/290/152"), (some "300/111/200/255/207/260"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/152"), (some "300/111/200/255/225/253"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/152"), (some "300/111/200/255/237/253"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/155"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/155"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/155"), (some "300/111/200/255/207/260"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/155"), (some "300/111/200/255/225/253"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/155"), (some "300/111/200/255/237/253"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/158"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/158"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/158"), (some "300/111/200/255/207/260"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/158"), (some "300/111/200/255/225/253"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/290/158"), (some "300/111/200/255/237/253"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/160"), (some "300/111/200/255/134/253"), (some ⟨2022, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/111/200/255/134/253", ⟨2022, 6, 14, by decide +kernel⟩, ⟨["256/110/154/290/160", "256/110/154/290/161"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/154/290/160"), (some "300/111/200/255/154/258"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/161"), (some "300/111/200/255/134/253"), (some ⟨2022, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/111/200/255/134/253", ⟨2022, 6, 14, by decide +kernel⟩, ⟨["256/110/154/290/160", "256/110/154/290/161"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/154/290/161"), (some "300/111/200/255/154/258"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/162"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/162"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/162"), (some "300/111/200/255/207/264"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/162"), (some "300/111/200/255/225/258"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/162"), (some "300/111/200/255/237/258"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/165"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/165"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/290/165"), (some "300/111/200/255/207/264"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/165"), (some "300/111/200/255/225/258"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/165"), (some "300/111/200/255/237/258"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/167"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/167"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/167"), (some "300/111/200/255/207/264"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/167"), (some "300/111/200/255/225/258"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/167"), (some "300/111/200/255/237/258"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/168"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/168"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/168"), (some "300/111/200/255/207/264"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/168"), (some "300/111/200/255/225/258"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/290/168"), (some "300/111/200/255/237/258"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/170"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/170"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/170"), (some "300/111/200/255/207/264"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/170"), (some "300/111/200/255/225/258"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/170"), (some "300/111/200/255/237/258"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/171"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/171"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/171"), (some "300/111/200/255/207/264"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/171"), (some "300/111/200/255/225/258"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/171"), (some "300/111/200/255/237/258"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/175"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/290/175"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/175"), (some "300/111/200/255/207/264"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/175"), (some "300/111/200/255/225/258"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/175"), (some "300/111/200/255/237/258"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/176"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/176"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/176"), (some "300/111/200/255/207/264"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/176"), (some "300/111/200/255/225/258"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/176"), (some "300/111/200/255/237/258"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/177"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/177"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/177"), (some "300/111/200/255/207/264"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/290/177"), (some "300/111/200/255/225/258"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/177"), (some "300/111/200/255/237/258"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/178"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/178"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/178"), (some "300/111/200/255/207/264"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/178"), (some "300/111/200/255/225/258"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/178"), (some "300/111/200/255/237/258"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/179"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/179"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/179"), (some "300/111/200/255/207/264"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/179"), (some "300/111/200/255/225/258"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/179"), (some "300/111/200/255/237/258"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/290/181"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/181"), none, (some ⟨2023, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/181"), (some "300/111/200/255/207/264"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/181"), (some "300/111/200/255/225/258"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/181"), (some "300/111/200/255/237/258"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/183"), (some "300/111/200/255/154/260"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/184"), (some "300/111/200/255/154/260"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/185"), (some "300/111/200/255/237/260"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/186"), (some "300/111/200/255/237/260"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/188"), (some "300/111/200/255/237/260"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/190"), (some "300/111/200/255/237/260"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/192"), (some "300/111/200/255/237/260"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/154/290/196"), (some "300/111/200/255/154/262"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"300/111/200/255/154/262", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["256/110/154/290/196", "256/110/154/290/198", "256/110/154/290/199", "256/110/154/290/201", "256/110/154/290/202"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "256/110/154/290/198"), (some "300/111/200/255/154/262"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"300/111/200/255/154/262", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["256/110/154/290/196", "256/110/154/290/198", "256/110/154/290/199", "256/110/154/290/201", "256/110/154/290/202"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "256/110/154/290/199"), (some "300/111/200/255/154/262"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"300/111/200/255/154/262", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["256/110/154/290/196", "256/110/154/290/198", "256/110/154/290/199", "256/110/154/290/201", "256/110/154/290/202"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "256/110/154/290/201"), (some "300/111/200/255/154/262"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"300/111/200/255/154/262", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["256/110/154/290/196", "256/110/154/290/198", "256/110/154/290/199", "256/110/154/290/201", "256/110/154/290/202"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "256/110/154/290/202"), (some "300/111/200/255/154/262"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"300/111/200/255/154/262", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["256/110/154/290/196", "256/110/154/290/198", "256/110/154/290/199", "256/110/154/290/201", "256/110/154/290/202"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "256/110/154/290/205"), (some "300/111/200/255/207/262"), (some ⟨2024, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/205"), (some "300/111/200/255/237/262"), (some ⟨2026, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/206"), (some "300/111/200/255/134/258"), (some ⟨2022, 6, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/111/200/255/134/258", ⟨2022, 6, 14, by decide +kernel⟩, ⟨["256/110/154/290/206"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/154/290/206"), (some "300/111/200/255/154/264"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/154/290/208"), (some "300/111/200/255/154/266"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"300/111/200/255/154/266", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["256/110/154/290/208", "256/110/154/290/209"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "256/110/154/290/209"), (some "300/111/200/255/154/266"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"300/111/200/255/154/266", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["256/110/154/290/208", "256/110/154/290/209"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 9, 1, by decide +kernel⟩], 1),
  (⟨(some "256/110/154/289/0/283/0"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
