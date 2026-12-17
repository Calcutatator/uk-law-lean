import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "358/153/0/405/148"), (some "421/154/338/357/225/353"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/148"), (some "421/154/338/357/241/353"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/225"), (some "421/154/338/357/225/360"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/225"), (some "421/154/338/357/241/353"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/241"), (some "421/154/338/357/225/362"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/241"), (some "421/154/338/357/241/353"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/258"), (some "421/154/338/357/225/365"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/258"), (some "421/154/338/357/241/353"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/281/0/353"), (some "421/154/338/357/225/367"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/300"), (some "421/154/338/357/225/369"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/300"), (some "421/154/338/357/241/353"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/316"), (some "421/154/338/357/225/371"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "358/153/0/405/316"), (some "421/154/338/357/241/353"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/331/0"), (some "421/154/338/357/225/373"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/331/0"), (some "421/154/338/357/241/353"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/331/281"), (some "421/154/338/357/241/353"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/1"), (some "421/154/338/357/225/375"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/1"), (some "421/154/338/357/241/353"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/22"), (some "421/154/338/357/225/380"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/22"), (some "421/154/338/357/241/353"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/41"), (some "421/154/338/357/225/382"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/41"), (some "421/154/338/357/241/353"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/61"), (some "421/154/338/357/148/353"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/79"), (some "421/154/338/357/148/360"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "358/153/0/405/93"), (some "421/154/338/357/281/0"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/104"), (some "421/154/338/357/241/360"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/115"), (some "421/154/338/357/148/362"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/126"), (some "421/154/338/357/148/365"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/137"), (some "421/154/338/357/148/367"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/149"), (some "421/154/338/357/148/369"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/165"), (some "421/154/338/357/148/371"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/176"), (some "421/154/338/357/148/373"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/198"), (some "421/154/338/357/148/375"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/209"), (some "421/154/338/357/225/384"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "421/154/338/357/225/386"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "358/153/0/405/209/241/365"), (some "421/154/338/357/225/388"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "358/153/0/405/209/300"), (some "421/154/338/357/148/380"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/209/331/353"), (some "421/154/338/357/225/392"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/209/1"), (some "421/154/338/357/225/392"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/219"), (some "421/154/338/357/225/394"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/219/0"), (some "421/154/338/357/225/398"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/219/148"), (some "421/154/338/357/225/398"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/219/316"), (some "421/154/338/357/225/398"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/221/0"), (some "421/154/338/357/225/400"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/221/148"), (some "421/154/338/357/225/400"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/221/225"), (some "421/154/338/357/225/400"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/226/0"), (some "421/154/338/357/148/382"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "421/154/338/357/225/403"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "358/153/0/405/228"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/229"), (some "421/154/338/357/225/410"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/230"), (some "421/154/338/357/148/384"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/231"), (some "421/154/338/357/225/415"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/232"), (some "421/154/338/357/225/420"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/243"), (some "421/154/338/357/225/423"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/245"), (some "421/154/338/357/225/453"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/251"), (some "421/154/338/357/148/386"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/254/0"), (some "421/154/338/357/225/454"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/254/148"), (some "421/154/338/357/225/454"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/254/225"), (some "421/154/338/357/225/454"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/254/241"), (some "421/154/338/357/225/454"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "358/153/0/405/254/258"), (some "421/154/338/357/225/454"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/267"), (some "421/154/338/357/225/354"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/276"), (some "421/154/338/357/225/361"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/285"), (some "421/154/24/357/148"), (some ⟨2023, 11, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/323"), (some "421/154/338/357/225/363"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/324"), (some "421/154/338/357/225/366"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "421/154/338/357/148/388"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "421/154/338/357/241/362"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "358/153/0/405/327/0"), (some "421/154/338/357/225/368"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/327/258"), (some "421/154/338/357/225/368"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/327/148"), (some "421/154/338/357/148/392"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/329"), (some "421/154/338/357/225/370"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "358/153/0/405/330/0"), (some "421/154/338/357/148/394"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/330/148"), (some "421/154/338/357/148/394"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/330/225"), (some "421/154/338/357/225/372"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/330/241"), (some "421/154/338/357/225/372"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/330/258"), (some "421/154/338/357/225/372"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/344"), (some "421/154/338/357/258"), (some ⟨2024, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/349"), (some "421/154/338/357/225/374"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/4"), (some "421/154/338/357/225/376"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/9"), (some "421/154/338/357/225/381"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/12"), (some "421/154/338/357/225/383"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/13"), (some "421/154/338/357/225/385"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/62"), (some "421/154/338/357/148/398"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨none, (some "421/154/338/357/148/400"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "358/153/0/405/83"), (some "421/154/338/357/148/403"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/84"), (some "421/154/338/357/148/408"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/405/90"), (some "421/154/338/357/148/410"), (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/258/225"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/258/241"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/258/258"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/258/281"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/258/300"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/258/316"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/258/331"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "358/153/0/404/0/395/258/1"), none, (some ⟨2023, 9, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
