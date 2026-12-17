import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/405/281/0/360"), (some "390/153/7/357/148/365"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/0"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/148"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/225"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/241"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/258"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/281"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/300"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/316"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/331"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/1"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/22"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/41"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/61"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/79"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/93"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/104"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/115"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/126"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/137"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/149"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/165"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/176"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/187"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/198"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/209"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/218"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/219"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/221"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/223"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/226"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/227"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/228"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/229"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/230"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/231"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/232"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/234"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/237"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/240"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/242"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/243"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/244"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/245"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/247"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/249"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/251"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/254"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/255"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/256"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/259"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/260"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/264"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/266"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/267"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/268"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/270"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/276"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/278"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/280"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/282"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/283"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/284"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/285"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/288"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/292"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/293"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/294"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/295"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/297"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/301"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/302"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/304"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/306"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/308"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/310"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/311"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/312"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/314"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/315"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/317"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/320"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/321"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/323"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "389/153/225/404/0/395/324"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/325"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/326"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/327"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/329"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/330"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/332"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/334"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/339"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/342"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/344"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "389/153/225/404/0/395/345"), (some "390/153/7/357/148/360"), (some ⟨2022, 4, 1, by decide +kernel⟩), (some [.northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
