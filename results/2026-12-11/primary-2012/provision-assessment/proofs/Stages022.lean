import UKLaw.Interpretation.ProvisionAssessment
open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment
set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def authorities0 : List StartAuthority := []

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/380/422/299"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/300"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/305"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/308"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/309"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/311"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/314"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/315"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/319"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/320"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/322"), (some "435/143/37/396/138"), (some ⟨2013, 6, 10, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/354"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 2)
]
example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/380/422/287"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/298"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 2),
  (⟨(some "434/142/321/427/380/422/300"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/305"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/380"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/302"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/306"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/229"), (some "435/143/296/396/278/400"), (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/354"), (some "435/143/296/396/278/403"), (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/0"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/138"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/278"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 13 := by decide +kernel


private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/380/422/321"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/337"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/354"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/367"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/1"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/13"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/28"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/44"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/56"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/70"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/83"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/96"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/380/422/108"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/123"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/139"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/164"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/177"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/189"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/201"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/214"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/241"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/253"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/264"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/279"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/380/422/285"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/287"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/290"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/293"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/295"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/297"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/298"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/299"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/300"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/305"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/308"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/309"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/380/422/311"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/314"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/315"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/319"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/320"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/380/422/322"), none, (some ⟨2013, 4, 8, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/1/422/0"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/1/422/138"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/1/422/278"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/1/422/301"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/1/422/321"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/0"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/13/422/138"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/278"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/301"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/321"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/337"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/354"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/367"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/380"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/1"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/13"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/70"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/83"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel


private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "434/142/321/427/13/422/96"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/108"), (some "435/143/390/396/367"), (some ⟨2013, 4, 29, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/0"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/138"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/278"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/301"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/321"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/337"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/354"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/367"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/380"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1),
  (⟨(some "434/142/321/427/13/422/1"), none, (some ⟨2013, 2, 25, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, authorities0, .authorityUnreviewed, [], 1)
]
example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
