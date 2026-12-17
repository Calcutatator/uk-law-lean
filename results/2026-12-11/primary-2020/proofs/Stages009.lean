import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/43/523/449"), none, (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/451"), none, (some ⟨2024, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/452/245"), none, (some ⟨2024, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/452/356"), none, (some ⟨2024, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/455"), none, (some ⟨2024, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/462"), none, (some ⟨2024, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/463"), (some "524/138/304/520/128/0"), (some ⟨2026, 1, 12, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/464"), none, (some ⟨2024, 9, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/469"), none, (some ⟨2024, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/477"), none, (some ⟨2024, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/245"), none, (some ⟨2024, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/356"), none, (some ⟨2024, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, none, (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, none, (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨(some "490/133/43/522/417/516/1/390/485"), none, (some ⟨2026, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/417/516/417"), none, (some ⟨2024, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/417/516/1/368"), none, (some ⟨2024, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/417/516/1/390"), none, (some ⟨2024, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/54/523/356"), (some "524/134/250/520/128/485"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/250/520/128/485", ⟨2021, 9, 30, by decide +kernel⟩, ⟨["490/133/54/523/356"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "490/133/54/523/417"), (some "524/134/250/520/128/491"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/250/520/128/491", ⟨2021, 9, 30, by decide +kernel⟩, ⟨["490/133/54/523/417"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "490/133/54/523/117"), (some "524/134/250/520/128/493"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/250/520/128/493", ⟨2021, 9, 30, by decide +kernel⟩, ⟨["490/133/54/523/117"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "490/133/54/523/129"), (some "524/134/250/520/128/495"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/250/520/128/495", ⟨2021, 9, 30, by decide +kernel⟩, ⟨["490/133/54/523/129"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 9, 30, by decide +kernel⟩], 1),
  (⟨(some "490/133/54/523/146"), (some "524/134/250/520/128/497"), (some ⟨2021, 9, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"524/134/250/520/128/497", ⟨2021, 9, 30, by decide +kernel⟩, ⟨["490/133/54/523/146"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "490/133/54/523/106"), (some "524/134/379/520/128"), (some ⟨2021, 3, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/379/520/128", ⟨2021, 3, 1, by decide +kernel⟩, ⟨["490/133/54/523/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 3, 1, by decide +kernel⟩], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/54/523/0"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/54/523/128"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/54/523/245"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/54/523/434"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/54/523/445"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/54/523/461"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/54/523/473"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/54/523/1"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/54/523/14"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/54/523/27"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/54/523/43"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/54/523/54/0"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/54/523/54/445"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/54/523/54/128"), (some "524/133/333/520/128/128"), (some ⟨2021, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/333/520/128/128", ⟨2021, 2, 1, by decide +kernel⟩, ⟨["490/133/54/523/54/128", "490/133/54/523/54/245", "490/133/54/523/54/356", "490/133/54/523/54/417", "490/133/54/523/54/434"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/54/523/54/245"), (some "524/133/333/520/128/128"), (some ⟨2021, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/333/520/128/128", ⟨2021, 2, 1, by decide +kernel⟩, ⟨["490/133/54/523/54/128", "490/133/54/523/54/245", "490/133/54/523/54/356", "490/133/54/523/54/417", "490/133/54/523/54/434"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/54/523/54/356"), (some "524/133/333/520/128/128"), (some ⟨2021, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/333/520/128/128", ⟨2021, 2, 1, by decide +kernel⟩, ⟨["490/133/54/523/54/128", "490/133/54/523/54/245", "490/133/54/523/54/356", "490/133/54/523/54/417", "490/133/54/523/54/434"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/54/523/54/417"), (some "524/133/333/520/128/128"), (some ⟨2021, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/333/520/128/128", ⟨2021, 2, 1, by decide +kernel⟩, ⟨["490/133/54/523/54/128", "490/133/54/523/54/245", "490/133/54/523/54/356", "490/133/54/523/54/417", "490/133/54/523/54/434"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/54/523/54/434"), (some "524/133/333/520/128/128"), (some ⟨2021, 2, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/333/520/128/128", ⟨2021, 2, 1, by decide +kernel⟩, ⟨["490/133/54/523/54/128", "490/133/54/523/54/245", "490/133/54/523/54/356", "490/133/54/523/54/417", "490/133/54/523/54/434"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 2, 1, by decide +kernel⟩], 1),
  (⟨(some "490/133/54/523/65"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/54/523/77"), none, (some ⟨2020, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/43"), none, (some ⟨2023, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/54"), none, (some ⟨2023, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/522/128/516/434/245"), none, (some ⟨2023, 11, 30, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/1"), none, (some ⟨2021, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/65/523/54"), none, (some ⟨2021, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/522/128/516/417"), none, (some ⟨2021, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/522/128/516/434/128"), none, (some ⟨2021, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/522/128/516/445"), none, (some ⟨2021, 11, 30, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/0"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/0"), none, (some ⟨2021, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/128"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/128"), none, (some ⟨2021, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/245"), (some "524/133/373/520/128/0/491"), (some ⟨2021, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/356"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/417"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/434"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "490/133/65/523/445/128/485"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/445/128/493"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/445/128/495"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/445/128/491"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/461"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/473"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/14"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/14"), (some "524/133/373/520/128/0/493"), (some ⟨2021, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/27"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/523/54"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/522/0/516/0"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/65/522/0/516/0"), none, (some ⟨2021, 2, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/522/128/516/0"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/522/128/516/128"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/522/128/516/245"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/522/128/516/356"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/522/128/516/434/0"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/522/128/516/434/356"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/65/522/128/516/434/417"), none, (some ⟨2021, 6, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "524/133/411/520/128/485"), (some ⟨2021, 1, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "524/133/411/520/128/491"), (some ⟨2021, 1, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "490/133/65/523/54"), (some "524/133/411/520/128/493"), (some ⟨2021, 1, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "524/133/411/520/128/493"), (some ⟨2021, 1, 18, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .targetUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/77/523/445/245"), (some "524/134/289/520/128/485"), (some ⟨2021, 10, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/289/520/128/485", ⟨2021, 10, 25, by decide +kernel⟩, ⟨["490/133/77/523/445/245", "490/133/77/523/445/356"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 25, by decide +kernel⟩], 1),
  (⟨(some "490/133/77/523/445/356"), (some "524/134/289/520/128/485"), (some ⟨2021, 10, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/289/520/128/485", ⟨2021, 10, 25, by decide +kernel⟩, ⟨["490/133/77/523/445/245", "490/133/77/523/445/356"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 25, by decide +kernel⟩], 1),
  (⟨(some "490/133/77/523/473"), (some "524/134/289/520/128/491"), (some ⟨2021, 10, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"524/134/289/520/128/491", ⟨2021, 10, 25, by decide +kernel⟩, ⟨["490/133/77/523/473"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "490/133/77/523/1/0"), (some "524/134/289/520/128/493"), (some ⟨2021, 10, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/289/520/128/493", ⟨2021, 10, 25, by decide +kernel⟩, ⟨["490/133/77/523/1/0", "490/133/77/523/1/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 25, by decide +kernel⟩], 1),
  (⟨(some "490/133/77/523/1/245"), (some "524/134/289/520/128/493"), (some ⟨2021, 10, 25, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/134/289/520/128/493", ⟨2021, 10, 25, by decide +kernel⟩, ⟨["490/133/77/523/1/0", "490/133/77/523/1/245"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 10, 25, by decide +kernel⟩], 1),
  (⟨(some "490/133/77/523/95/0"), (some "524/134/289/520/128/495"), (some ⟨2021, 10, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"524/134/289/520/128/495", ⟨2021, 10, 25, by decide +kernel⟩, ⟨["490/133/77/523/95/0", "490/133/77/523/95/245"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "490/133/77/523/95/245"), (some "524/134/289/520/128/495"), (some ⟨2021, 10, 25, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"524/134/289/520/128/495", ⟨2021, 10, 25, by decide +kernel⟩, ⟨["490/133/77/523/95/0", "490/133/77/523/95/245"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "490/133/77/523/43"), (some "524/133/371/520/128/128/485"), (some ⟨2021, 7, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/371/520/128/128/485", ⟨2021, 7, 26, by decide +kernel⟩, ⟨["490/133/77/523/43"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 26, by decide +kernel⟩], 1),
  (⟨(some "490/133/77/523/54"), (some "524/133/371/520/128/128/491"), (some ⟨2021, 7, 26, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/371/520/128/128/491", ⟨2021, 7, 26, by decide +kernel⟩, ⟨["490/133/77/523/54"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 7, 26, by decide +kernel⟩], 1),
  (⟨(some "490/133/77/523/65"), (some "524/133/371/520/128/0/485"), (some ⟨2021, 1, 17, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [⟨"524/133/371/520/128/0/485", ⟨2021, 1, 17, by decide +kernel⟩, ⟨["490/133/77/523/65"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "490/133/77/523/168"), (some "524/133/371/520/128/0/491"), (some ⟨2021, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/371/520/128/0/491", ⟨2021, 1, 17, by decide +kernel⟩, ⟨["490/133/77/523/168"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 17, by decide +kernel⟩], 1),
  (⟨(some "490/133/77/523/179"), (some "524/133/371/520/128/0/493"), (some ⟨2021, 1, 17, by decide +kernel⟩), (some [.scotland]), .whole⟩, [⟨"524/133/371/520/128/0/493", ⟨2021, 1, 17, by decide +kernel⟩, ⟨["490/133/77/523/179"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2021, 1, 17, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
