import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/27/148"), (some "413/154/233/401/225/0/456/376"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/27/225"), (some "413/154/233/401/225/0/456/377"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/27/241"), (some "413/154/233/401/225/0/456/378"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/456/378", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/27/241", "412/153/226/405/27/258"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/27/258"), (some "413/154/233/401/225/0/456/378"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/456/378", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/27/241", "412/153/226/405/27/258"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/27/281"), (some "413/154/233/401/225/0/456/415"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/456/415", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/27/281"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/31"), (some "413/154/233/401/225/0/457"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/457", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/31"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/0"), (some "412/153/226/405/116/0/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/226/405/116/0/353", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/226/405/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/148/0"), (some "412/153/226/405/116/0/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .whole⟩, [⟨"412/153/226/405/116/0/360", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/226/405/148/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/148/148"), (some "412/153/226/405/116/148/353"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/241/0"), (some "413/153/45/401/148/353"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/153/45/401/148/353", ⟨2022, 12, 1, by decide +kernel⟩, ⟨["412/153/226/405/241/0", "412/153/226/405/241/148", "412/153/226/405/241/225", "412/153/226/405/241/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/241/148"), (some "413/153/45/401/148/353"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/153/45/401/148/353", ⟨2022, 12, 1, by decide +kernel⟩, ⟨["412/153/226/405/241/0", "412/153/226/405/241/148", "412/153/226/405/241/225", "412/153/226/405/241/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/241/225"), (some "413/153/45/401/148/353"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/153/45/401/148/353", ⟨2022, 12, 1, by decide +kernel⟩, ⟨["412/153/226/405/241/0", "412/153/226/405/241/148", "412/153/226/405/241/225", "412/153/226/405/241/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/241/241"), (some "413/153/45/401/148/353"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/153/45/401/148/353", ⟨2022, 12, 1, by decide +kernel⟩, ⟨["412/153/226/405/241/0", "412/153/226/405/241/148", "412/153/226/405/241/225", "412/153/226/405/241/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/228/148"), (some "421/156/74/401/148/353"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/232"), (some "421/156/74/401/148/360"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/234"), (some "421/156/74/401/148/362"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/237"), (some "421/156/74/401/148/365"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/240"), (some "421/156/74/401/148/367"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/244"), (some "413/155/12/401/148/353"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/245"), (some "413/155/12/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/360", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/245", "412/153/226/404/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/247/0"), (some "413/155/12/401/148/362"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/247/225"), (some "413/155/12/401/148/362"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/249"), (some "421/156/74/401/148/369"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/249"), (some "413/155/12/401/148/365"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/365", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/249"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/256"), (some "413/155/12/401/148/367"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/256/0"), (some "421/155/248/401/148"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/155/248/401/148", ⟨2024, 4, 25, by decide +kernel⟩, ⟨["412/153/226/405/256/0", "412/153/226/405/256/148"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/256/148"), (some "421/155/248/401/148"), (some ⟨2024, 4, 25, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/155/248/401/148", ⟨2024, 4, 25, by decide +kernel⟩, ⟨["412/153/226/405/256/0", "412/153/226/405/256/148"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/256/225"), (some "421/156/74/401/148/371"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/259"), (some "413/155/12/401/148/369"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/260"), (some "413/155/12/401/148/371"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/264"), (some "413/155/12/401/148/373"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "413/155/12/401/148/375"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/375", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/266/148", "412/153/226/405/266/225/353/376", "412/153/226/405/266/225/353/377", "412/153/226/405/266/225/360"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "412/153/226/405/268"), (some "413/155/12/401/148/380"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/278"), (some "413/155/12/401/148/382"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/382", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/278"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/315"), (some "413/155/242/401/148/353"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/317"), (some "413/155/242/401/148/360"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/320"), (some "413/155/242/401/148/362"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/321"), (some "413/155/242/401/148/365"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/323"), (some "413/155/242/401/148/367"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/324"), (some "413/155/242/401/148/369"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/325"), (some "413/155/242/401/148/371"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/326"), (some "413/155/242/401/148/373"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/327"), (some "413/155/242/401/148/375"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/329"), (some "413/155/242/401/148/380"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/332"), (some "413/155/242/401/148/382"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/334"), (some "413/155/242/401/148/384"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/339"), (some "413/155/242/401/148/386"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/342"), (some "413/155/242/401/148/388"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/344"), (some "413/155/242/401/148/392"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/345"), (some "413/155/242/401/148/394"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/346"), (some "413/155/242/401/148/398"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/349"), (some "413/155/242/401/148/400"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/350"), (some "413/155/242/401/148/403"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/4"), (some "413/155/242/401/148/408"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/7"), (some "413/155/242/401/148/410"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/26"), (some "413/155/242/401/148/415"), (some ⟨2024, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/241/395/0"), (some "413/155/12/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/360", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/245", "412/153/226/404/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/148"), (some "413/155/12/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/360", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/245", "412/153/226/404/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/225"), (some "413/155/12/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/360", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/245", "412/153/226/404/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/241"), (some "413/155/12/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/360", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/245", "412/153/226/404/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/241/395/258"), (some "413/155/12/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/360", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/245", "412/153/226/404/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/281"), (some "413/155/12/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/360", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/245", "412/153/226/404/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/300"), (some "413/155/12/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/360", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/245", "412/153/226/404/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/316"), (some "413/155/12/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/360", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/245", "412/153/226/404/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/331"), (some "413/155/12/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/360", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/245", "412/153/226/404/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/1"), (some "413/155/12/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/360", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/245", "412/153/226/404/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/22"), (some "413/155/12/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/360", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/245", "412/153/226/404/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/41"), (some "413/155/12/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/360", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/245", "412/153/226/404/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/61"), (some "413/155/12/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/360", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/245", "412/153/226/404/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/404/241/395/79"), (some "413/155/12/401/148/360"), (some ⟨2024, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/155/12/401/148/360", ⟨2024, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/245", "412/153/226/404/241"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/79/316"), (some "421/156/74/401/148/373"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/93/1"), (some "421/156/74/401/148/375"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/149"), (some "421/156/74/401/148/380"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/165/225"), (some "421/156/74/401/148/382"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/165/241"), (some "421/156/74/401/148/382"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/165/258"), (some "421/156/74/401/148/382"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/176/225"), (some "421/156/74/401/148/384"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/176/241"), (some "421/156/74/401/148/384"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/176/258"), (some "421/156/74/401/148/384"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/176/281"), (some "421/156/74/401/148/384"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/187/225"), (some "421/156/74/401/148/386"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/187/241"), (some "421/156/74/401/148/386"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/198/225"), (some "421/156/74/401/148/388"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/218/225"), (some "421/156/74/401/148/392"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/218/241"), (some "421/156/74/401/148/392"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/219/225"), (some "421/156/74/401/148/394"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/219/241"), (some "421/156/74/401/148/394"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/219/258"), (some "421/156/74/401/148/394"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/221"), (some "421/156/74/401/148/398"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/223"), (some "421/156/74/401/148/398"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/227"), (some "421/156/74/401/148/398"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/228"), (some "421/156/74/401/148/398"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/242/148"), (some "421/156/74/401/148/400"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/243/225"), (some "421/156/74/401/148/403"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/244/148"), (some "421/156/74/401/148/408"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/245"), (some "421/156/74/401/148/410"), (some ⟨2026, 7, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
