import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/275"), (some "565/143/40/498/252/503"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/275"), (some "565/142/28/545/252/0/503"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/275"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/286"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/286"), (some "565/144/478/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/286"), (some "565/144/477/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/286"), (some "565/144/476/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/503", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/102", "497/139/135/549/113", "497/139/135/549/124", "497/139/135/549/136", "497/139/135/549/153", "497/139/135/549/164", "497/139/135/549/175", "497/139/135/549/186", "497/139/135/549/197", "497/139/135/549/208", "497/139/135/549/219", "497/139/135/549/230", "497/139/135/549/241", "497/139/135/549/253", "497/139/135/549/264", "497/139/135/549/275", "497/139/135/549/286", "497/139/135/549/297", "497/139/135/549/308", "497/139/135/549/319"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/286"), (some "565/144/475/498/135/503"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/503", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/102", "497/139/135/549/113", "497/139/135/549/124", "497/139/135/549/136", "497/139/135/549/153", "497/139/135/549/164", "497/139/135/549/175", "497/139/135/549/186", "497/139/135/549/197", "497/139/135/549/208", "497/139/135/549/219", "497/139/135/549/230", "497/139/135/549/241", "497/139/135/549/253", "497/139/135/549/264", "497/139/135/549/275", "497/139/135/549/286", "497/139/135/549/297", "497/139/135/549/308", "497/139/135/549/319"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/286"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/286"), (some "565/144/474/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/503", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/102", "497/139/135/549/113", "497/139/135/549/124", "497/139/135/549/136", "497/139/135/549/153", "497/139/135/549/164", "497/139/135/549/175", "497/139/135/549/186", "497/139/135/549/197", "497/139/135/549/208", "497/139/135/549/219", "497/139/135/549/230", "497/139/135/549/241", "497/139/135/549/253", "497/139/135/549/264", "497/139/135/549/275", "497/139/135/549/286", "497/139/135/549/297", "497/139/135/549/308", "497/139/135/549/319"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/286"), (some "565/144/473/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/286"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/286"), (some "565/143/41/498/252/503"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/286"), (some "565/143/40/498/252/503"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/286"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/297"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/297"), (some "565/144/478/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/297"), (some "565/144/477/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/297"), (some "565/144/476/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/503", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/102", "497/139/135/549/113", "497/139/135/549/124", "497/139/135/549/136", "497/139/135/549/153", "497/139/135/549/164", "497/139/135/549/175", "497/139/135/549/186", "497/139/135/549/197", "497/139/135/549/208", "497/139/135/549/219", "497/139/135/549/230", "497/139/135/549/241", "497/139/135/549/253", "497/139/135/549/264", "497/139/135/549/275", "497/139/135/549/286", "497/139/135/549/297", "497/139/135/549/308", "497/139/135/549/319"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/297"), (some "565/144/475/498/135/503"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/503", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/102", "497/139/135/549/113", "497/139/135/549/124", "497/139/135/549/136", "497/139/135/549/153", "497/139/135/549/164", "497/139/135/549/175", "497/139/135/549/186", "497/139/135/549/197", "497/139/135/549/208", "497/139/135/549/219", "497/139/135/549/230", "497/139/135/549/241", "497/139/135/549/253", "497/139/135/549/264", "497/139/135/549/275", "497/139/135/549/286", "497/139/135/549/297", "497/139/135/549/308", "497/139/135/549/319"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/297"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/297"), (some "565/144/474/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/503", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/102", "497/139/135/549/113", "497/139/135/549/124", "497/139/135/549/136", "497/139/135/549/153", "497/139/135/549/164", "497/139/135/549/175", "497/139/135/549/186", "497/139/135/549/197", "497/139/135/549/208", "497/139/135/549/219", "497/139/135/549/230", "497/139/135/549/241", "497/139/135/549/253", "497/139/135/549/264", "497/139/135/549/275", "497/139/135/549/286", "497/139/135/549/297", "497/139/135/549/308", "497/139/135/549/319"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/297"), (some "565/144/473/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/297"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/297"), (some "565/143/41/498/252/503"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/297"), (some "565/143/40/498/252/503"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/297"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/308"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/308"), (some "565/144/478/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/308"), (some "565/144/477/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/308"), (some "565/144/476/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/503", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/102", "497/139/135/549/113", "497/139/135/549/124", "497/139/135/549/136", "497/139/135/549/153", "497/139/135/549/164", "497/139/135/549/175", "497/139/135/549/186", "497/139/135/549/197", "497/139/135/549/208", "497/139/135/549/219", "497/139/135/549/230", "497/139/135/549/241", "497/139/135/549/253", "497/139/135/549/264", "497/139/135/549/275", "497/139/135/549/286", "497/139/135/549/297", "497/139/135/549/308", "497/139/135/549/319"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/308"), (some "565/144/475/498/135/503"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/503", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/102", "497/139/135/549/113", "497/139/135/549/124", "497/139/135/549/136", "497/139/135/549/153", "497/139/135/549/164", "497/139/135/549/175", "497/139/135/549/186", "497/139/135/549/197", "497/139/135/549/208", "497/139/135/549/219", "497/139/135/549/230", "497/139/135/549/241", "497/139/135/549/253", "497/139/135/549/264", "497/139/135/549/275", "497/139/135/549/286", "497/139/135/549/297", "497/139/135/549/308", "497/139/135/549/319"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/308"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/308"), (some "565/144/474/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/503", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/102", "497/139/135/549/113", "497/139/135/549/124", "497/139/135/549/136", "497/139/135/549/153", "497/139/135/549/164", "497/139/135/549/175", "497/139/135/549/186", "497/139/135/549/197", "497/139/135/549/208", "497/139/135/549/219", "497/139/135/549/230", "497/139/135/549/241", "497/139/135/549/253", "497/139/135/549/264", "497/139/135/549/275", "497/139/135/549/286", "497/139/135/549/297", "497/139/135/549/308", "497/139/135/549/319"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/308"), (some "565/144/473/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/308"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/308"), (some "565/143/41/498/252/503"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/308"), (some "565/143/40/498/252/503"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/308"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/319"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/319"), (some "565/144/478/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/319"), (some "565/144/477/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/319"), (some "565/144/476/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/503", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/102", "497/139/135/549/113", "497/139/135/549/124", "497/139/135/549/136", "497/139/135/549/153", "497/139/135/549/164", "497/139/135/549/175", "497/139/135/549/186", "497/139/135/549/197", "497/139/135/549/208", "497/139/135/549/219", "497/139/135/549/230", "497/139/135/549/241", "497/139/135/549/253", "497/139/135/549/264", "497/139/135/549/275", "497/139/135/549/286", "497/139/135/549/297", "497/139/135/549/308", "497/139/135/549/319"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/319"), (some "565/144/475/498/135/503"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/503", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/102", "497/139/135/549/113", "497/139/135/549/124", "497/139/135/549/136", "497/139/135/549/153", "497/139/135/549/164", "497/139/135/549/175", "497/139/135/549/186", "497/139/135/549/197", "497/139/135/549/208", "497/139/135/549/219", "497/139/135/549/230", "497/139/135/549/241", "497/139/135/549/253", "497/139/135/549/264", "497/139/135/549/275", "497/139/135/549/286", "497/139/135/549/297", "497/139/135/549/308", "497/139/135/549/319"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/319"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/319"), (some "565/144/474/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/503", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/102", "497/139/135/549/113", "497/139/135/549/124", "497/139/135/549/136", "497/139/135/549/153", "497/139/135/549/164", "497/139/135/549/175", "497/139/135/549/186", "497/139/135/549/197", "497/139/135/549/208", "497/139/135/549/219", "497/139/135/549/230", "497/139/135/549/241", "497/139/135/549/253", "497/139/135/549/264", "497/139/135/549/275", "497/139/135/549/286", "497/139/135/549/297", "497/139/135/549/308", "497/139/135/549/319"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/319"), (some "565/144/473/498/252/503"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/319"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/319"), (some "565/143/41/498/252/503"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/319"), (some "565/143/40/498/252/503"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/319"), (some "565/142/28/545/252/0/506"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/319"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/331"), (some "565/142/28/545/135/503"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/331"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/342"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/342"), (some "565/144/478/498/252/506"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/342"), (some "565/144/477/498/252/506"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/342"), (some "565/144/476/498/252/506"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/506", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/342"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/342"), (some "565/144/475/498/135/506"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/506", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/342"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/342"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/342"), (some "565/144/474/498/252/506"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/506", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/342"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/342"), (some "565/144/473/498/252/506"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/342"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/342"), (some "565/143/41/498/252/506"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/342"), (some "565/143/40/498/252/506"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/342"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/353"), (some "565/142/28/545/135/506"), (some ⟨2020, 11, 2, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/353"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/365"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 3),
  (⟨(some "497/139/135/549/365"), (some "565/144/478/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/365"), (some "565/144/477/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/365"), (some "565/144/476/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/509", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 14 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/365"), (some "565/144/475/498/135/509"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/509", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/365"), (some "565/144/474/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/509", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/365"), (some "565/144/473/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/365"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/365"), (some "565/143/41/498/252/509"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/365"), (some "565/143/40/498/252/509"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/365"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/376"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/376"), (some "565/144/478/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/376"), (some "565/144/477/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/376"), (some "565/144/476/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/509", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/376"), (some "565/144/475/498/135/509"), (some ⟨2025, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/135/509", ⟨2025, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "497/139/135/549/376"), (some "565/144/475/498/252"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/475/498/252", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/376"), (some "565/144/475/498/364"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/376"), (some "565/144/474/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/474/498/252/509", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "497/139/135/549/376"), (some "565/144/473/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/376"), none, (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/376"), (some "565/143/41/498/252/509"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/376"), (some "565/143/40/498/252/509"), (some ⟨2022, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/376"), (some "497/139/135/549/2/252"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "497/139/135/549/387"), none, (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 2),
  (⟨(some "497/139/135/549/387"), (some "565/144/478/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/387"), (some "565/144/477/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "497/139/135/549/387"), (some "565/144/476/498/252/509"), (some ⟨2022, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"565/144/476/498/252/509", ⟨2022, 9, 1, by decide +kernel⟩, ⟨["497/139/135/549/365", "497/139/135/549/376", "497/139/135/549/387", "497/139/135/549/398", "497/139/135/549/404"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel
