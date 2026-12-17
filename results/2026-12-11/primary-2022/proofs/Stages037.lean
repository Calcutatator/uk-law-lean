import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/187/405/227"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/228"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/229"), (some "412/153/187/405/334/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/230"), (some "412/153/187/405/334/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/231"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/232"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/234"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/237"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/240"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/242"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/243"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/244"), (some "412/153/187/405/334/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/187/405/245"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/247"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/249"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/251"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/254"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/255"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/256"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/259"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/260"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/264"), (some "412/153/187/405/334/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/266"), (some "412/153/187/405/334/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/267"), (some "412/153/187/405/334/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/187/405/268"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/270"), (some "412/153/187/405/334/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/276"), (some "412/153/187/405/334/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/278"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/280"), (some "412/153/187/405/334/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/282"), (some "412/153/187/405/334/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/283"), (some "412/153/187/405/334/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/284"), (some "412/153/187/405/334/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/285"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/288"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/292"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/293"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/187/405/294"), (some "412/153/187/405/334/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/295"), (some "412/153/187/405/334"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/297"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/301"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/302"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/304"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/306"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/308"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/310"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/311"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/312"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/314"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/187/405/315"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/317"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/320"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/321"), (some "412/153/187/405/334/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/323"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/324"), (some "412/153/187/405/334/0/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/187/405/334/0/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/187/396/281/364/148", "412/153/187/405/324", "412/153/187/405/325", "412/153/187/405/326", "412/153/187/405/327", "412/153/187/405/329", "412/153/187/405/330", "412/153/187/405/332", "412/153/187/405/334", "412/153/187/405/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/187/405/325"), (some "412/153/187/405/334/0/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/187/405/334/0/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/187/396/281/364/148", "412/153/187/405/324", "412/153/187/405/325", "412/153/187/405/326", "412/153/187/405/327", "412/153/187/405/329", "412/153/187/405/330", "412/153/187/405/332", "412/153/187/405/334", "412/153/187/405/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/187/405/326"), (some "412/153/187/405/334/0/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/187/405/334/0/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/187/396/281/364/148", "412/153/187/405/324", "412/153/187/405/325", "412/153/187/405/326", "412/153/187/405/327", "412/153/187/405/329", "412/153/187/405/330", "412/153/187/405/332", "412/153/187/405/334", "412/153/187/405/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/187/405/327"), (some "412/153/187/405/334/0/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/187/405/334/0/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/187/396/281/364/148", "412/153/187/405/324", "412/153/187/405/325", "412/153/187/405/326", "412/153/187/405/327", "412/153/187/405/329", "412/153/187/405/330", "412/153/187/405/332", "412/153/187/405/334", "412/153/187/405/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/187/405/329"), (some "412/153/187/405/334/0/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/187/405/334/0/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/187/396/281/364/148", "412/153/187/405/324", "412/153/187/405/325", "412/153/187/405/326", "412/153/187/405/327", "412/153/187/405/329", "412/153/187/405/330", "412/153/187/405/332", "412/153/187/405/334", "412/153/187/405/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/187/405/330"), (some "412/153/187/405/334/0/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/187/405/334/0/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/187/396/281/364/148", "412/153/187/405/324", "412/153/187/405/325", "412/153/187/405/326", "412/153/187/405/327", "412/153/187/405/329", "412/153/187/405/330", "412/153/187/405/332", "412/153/187/405/334", "412/153/187/405/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/187/405/332"), (some "412/153/187/405/334/0/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/187/405/334/0/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/187/396/281/364/148", "412/153/187/405/324", "412/153/187/405/325", "412/153/187/405/326", "412/153/187/405/327", "412/153/187/405/329", "412/153/187/405/330", "412/153/187/405/332", "412/153/187/405/334", "412/153/187/405/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/187/405/334"), (some "412/153/187/405/334/0/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/187/405/334/0/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/187/396/281/364/148", "412/153/187/405/324", "412/153/187/405/325", "412/153/187/405/326", "412/153/187/405/327", "412/153/187/405/329", "412/153/187/405/330", "412/153/187/405/332", "412/153/187/405/334", "412/153/187/405/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/187/405/339"), (some "412/153/187/405/334/0/362"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/187/405/334/0/362", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/187/396/281/364/148", "412/153/187/405/324", "412/153/187/405/325", "412/153/187/405/326", "412/153/187/405/327", "412/153/187/405/329", "412/153/187/405/330", "412/153/187/405/332", "412/153/187/405/334", "412/153/187/405/339"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨none, (some "412/153/187/405/334/0/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/187/405/334/0/353", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/187/396/0", "412/153/187/405/0", "412/153/187/405/148", "412/153/187/405/225", "412/153/187/405/241", "412/153/187/405/258", "412/153/187/405/281", "412/153/187/405/300", "412/153/187/405/316", "412/153/187/405/331", "412/153/187/405/1", "412/153/187/405/22"], []⟩, none, .whole⟩], .targetUnresolved, [], 16),
  (⟨(some "412/153/187/404/225/395/0"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/404/225/395/148"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/404/225/395/225"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/404/225/395/241"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/404/225/395/258"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/404/225/395/281"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/404/225/395/300"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/404/225/395/316"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/404/225/395/331"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 27 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/187/404/225/395/1"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/404/225/395/22"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/404/225/395/41"), (some "412/153/187/405/334/148"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/187/405/41"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/61"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/79"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/93"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/104"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/115"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/126"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/137"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/149"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/187/405/165"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/176"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/187"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/198"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/209"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/218"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/219"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/221"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/223"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/226"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/227"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/187/405/228"), (some "413/153/72/401/148"), (some ⟨2023, 1, 4, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
