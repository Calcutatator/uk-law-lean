import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/522/0/516/146"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/157"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/168"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/179"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/190"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/201"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/212"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/223"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/234"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/246"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/257"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/268"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/522/0/516/279"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/290"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/301"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/312"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/323"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/334"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/345"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/357"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/368"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/379"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/0/516/390"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/0"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/522/128/516/128"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/245"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/356"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/417"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/434"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/445"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/461"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/473"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/1"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/14"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/27"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/43"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/522/128/516/54"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/65"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/77"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/95"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/106"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/117"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/129"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/146"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/157"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/168"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/179"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/190"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/522/128/516/201"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/212"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/223"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/234"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/246"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/257"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/268"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/279"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/290"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/301"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/312"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/323"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/522/128/516/334"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/345"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/357"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/368"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/379"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/390"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/401"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/410"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/412"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/414"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/415"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/416"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/522/128/516/418"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/420"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/422"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/423"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/426"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/428"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/429"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/430"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/431"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/432"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/435"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/436"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "528/133/473/522/128/516/437"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/438"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/439"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/440"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/441"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/442"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/443"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/444"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/446"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/448"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/449"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "528/133/473/522/128/516/451"), (some "529/133/33/520/128"), (some ⟨2020, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
