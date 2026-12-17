import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/218"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/219"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/221"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/223"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/226"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/227"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/228"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/229"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/230"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/231"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/232"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/234"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/240"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/242"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/243"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/244"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/245"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/247"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/249"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/251"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/254"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/255"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/256"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/259"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/260"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/264"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/266"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/267"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/268"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/276"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/278"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/280"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/282"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/283"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/284"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/285"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/288"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/292"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/293"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/294"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/295"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/297"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/301"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/302"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/304"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/306"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/308"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/310"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/311"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/314"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/315"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/317"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/320"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/321"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/323"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/324"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/325"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/326"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/332"), (some "412/153/226/405/116/241/360/418/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/237"), (some "412/153/226/405/116/241/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/327"), (some "412/153/226/405/116/241/362"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/329"), (some "412/153/226/405/116/241/362"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/330"), (some "412/153/226/405/116/241/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/0"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/148"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/225"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/241"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/258"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/281"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/316"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/331"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/1"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/281/395/22"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/41"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/61"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/79"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/93"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/104"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/115"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/126"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/137"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/149"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/165"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/176"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/281/395/187"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/198"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/209"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/218"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/219"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/221"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/226"), (some "412/153/226/405/116/241/360/379/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/300"), (some "412/153/226/405/116/241/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/281/395/223"), (some "412/153/226/405/116/241/362"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/226/404/300/395/0"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/300/395/148"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/300/395/225"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
