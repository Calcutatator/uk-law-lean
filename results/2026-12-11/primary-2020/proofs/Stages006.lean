import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/43/523/420/445"), none, (some ⟨2025, 3, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/420/461"), none, (some ⟨2025, 3, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/420/473"), none, (some ⟨2025, 3, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/420/417"), none, (some ⟨2025, 3, 3, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/422"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/423"), none, (some ⟨2025, 3, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/429"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/430"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/431"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/432"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/437"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/438"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/43/523/439"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/440"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/441"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/442"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/443"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/446"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/451/0"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/451/245"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/451/128"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/451/128"), (some "524/138/212/520/245/245"), (some ⟨2025, 7, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/452"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/455"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/43/523/457"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/460"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/462"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/469"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/471/245"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/523/477"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/0"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/128"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/245"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/356"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/417"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/434"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/43/522/0/516/445"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/461"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/473"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/1"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/14"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/27"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/43"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/54"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/65"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/77"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/95"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/106"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/43/522/0/516/117"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/129"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/146"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/157"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/168"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/179"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/190"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/201"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/212"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/223"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/234"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/246"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/43/522/0/516/257"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/268"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/279"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/290"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/301"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/312"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/323"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/334"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/345"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/357"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/368"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/379"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/43/522/0/516/390"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/401"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/410"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/412"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/414"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/415"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/416"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/418"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/420"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/422"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/423"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/426"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "490/133/43/522/0/516/428"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/429"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/430"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/431"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/432"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/435"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/436"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/437"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/438"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/439"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/440"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "490/133/43/522/0/516/441"), none, (some ⟨2025, 4, 1, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
