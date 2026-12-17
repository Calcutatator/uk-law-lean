import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/0/487/156"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/487/171"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/487/182"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/487/193"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/487/204"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/487/215"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/487/237"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/487/248"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/487/259"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/487/271"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/486/477/0"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/486/477/155"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/0/486/477/270"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/486/477/325"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/486/477/342"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/486/477/363"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/486/477/378"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/486/477/396"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/486/477/416"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/486/477/1"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/486/477/20"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/486/477/40"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/486/477/64"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/486/477/81"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/0/486/477/97"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/486/477/109"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/0/486/477/122"), (some "489/160/229/483/155"), (some ⟨2023, 10, 3, by decide +kernel⟩), (some [.scotland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "438/160/270/487/0"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/155"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/270"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/325"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/342"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/363"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/378"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/396"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/416"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/1"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/20"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/40"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/64"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/81"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/97"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/109"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/122"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/133"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/144"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/156"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/171"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/182"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/193"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/204"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/215"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/226"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/237"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/248"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/259"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/271"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/282"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/293"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/304"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/312"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/316"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/317"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/319"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/322"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/324"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/326"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/327"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/328"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/329"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/333"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/334"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/336"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/337"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/339"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/340"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/343"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/345"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/346"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/349"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/351"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/352"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/353"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/355"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "438/160/270/487/358"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/362"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/364"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/365"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/366"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/368"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/369"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/370"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/372"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/373"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/375"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "438/160/270/487/377"), (some "438/160/270/487/44/155"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
