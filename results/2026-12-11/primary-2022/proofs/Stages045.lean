import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/87"), (some "413/154/233/401/225/0/458"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/458", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/87", "412/153/226/405/88"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/88"), (some "413/154/233/401/225/0/458"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/458", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/87", "412/153/226/405/88"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨none, (some "421/154/336/401/225"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨none, (some "413/154/233/401/241"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "412/153/226/405/100/316"), (some "421/154/336/401/225"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/105"), (some "413/153/271/401/258"), (some ⟨2022, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/153/271/401/258", ⟨2022, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/105"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/106"), (some "413/154/352/401/148/453"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/154/352/401/148/453", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/106"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/404/0/395/0"), (some "413/153/271/401/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"413/153/271/401/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/148/148", "412/153/226/404/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/0/395/148"), (some "413/153/271/401/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"413/153/271/401/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/148/148", "412/153/226/404/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/0/395/225"), (some "413/153/271/401/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"413/153/271/401/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/148/148", "412/153/226/404/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/0/395/241"), (some "413/153/271/401/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"413/153/271/401/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/148/148", "412/153/226/404/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/0/395/258"), (some "413/153/271/401/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"413/153/271/401/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/148/148", "412/153/226/404/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/0/395/281"), (some "413/153/271/401/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"413/153/271/401/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/148/148", "412/153/226/404/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/0/395/300"), (some "413/153/271/401/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"413/153/271/401/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/148/148", "412/153/226/404/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/0/395/316"), (some "413/153/271/401/225/353"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland]), .remainder⟩, [⟨"413/153/271/401/225/353", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/226/405/148/148", "412/153/226/404/0"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/148/395/0"), (some "413/154/233/401/225/0/371"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/371", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/176", "412/153/226/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/148/395/148"), (some "413/154/233/401/225/0/371"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/371", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/176", "412/153/226/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/148/395/225"), (some "413/154/233/401/225/0/371"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/371", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/176", "412/153/226/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/148/395/241"), (some "413/154/233/401/225/0/371"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/371", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/176", "412/153/226/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/148/395/258"), (some "413/154/233/401/225/0/371"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/371", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/176", "412/153/226/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/148/395/281"), (some "413/154/233/401/225/0/371"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/371", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/176", "412/153/226/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/148/395/300"), (some "413/154/233/401/225/0/371"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/371", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/176", "412/153/226/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/148/395/316"), (some "413/154/233/401/225/0/371"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/371", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/176", "412/153/226/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/225/395/0"), (some "413/154/233/401/225/0/382"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/382", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/219", "412/153/226/404/225"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/225/395/148"), (some "413/154/233/401/225/0/382"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/382", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/219", "412/153/226/404/225"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/225/395/225"), (some "413/154/233/401/225/0/382"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/382", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/219", "412/153/226/404/225"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/225/395/241"), (some "413/154/233/401/225/0/382"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/382", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/219", "412/153/226/404/225"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/225/395/258"), (some "413/154/233/401/225/0/382"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/382", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/219", "412/153/226/404/225"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/225/395/281"), (some "413/154/233/401/225/0/382"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/382", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/219", "412/153/226/404/225"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/404/258/395/241/0"), (some "413/154/352/401/148/388/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/241/225"), (some "413/154/352/401/148/388/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/258/0"), (some "413/154/352/401/148/388/376"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/258/225"), (some "413/154/352/401/148/388/376"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/258/241"), (some "413/154/352/401/148/388/376"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/300"), (some "413/154/352/401/148/388/377"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/316"), (some "413/154/352/401/148/388/377"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/22/0"), (some "413/154/352/401/148/388/378"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/22/241"), (some "413/154/352/401/148/388/378"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/126"), (some "413/154/352/401/148/388/379"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/137"), (some "413/154/352/401/148/388/379"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/149"), (some "413/154/352/401/148/388/379"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/165"), (some "413/154/352/401/148/388/379"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/41/0"), (some "413/154/352/401/148/388/415"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/41/225"), (some "413/154/352/401/148/388/415"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/41/241"), (some "413/154/352/401/148/388/415"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/41/258"), (some "413/154/352/401/148/388/415"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/61/0"), (some "413/154/352/401/148/388/416"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/61/225"), (some "413/154/352/401/148/388/416"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/61/241"), (some "413/154/352/401/148/388/416"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/79/0"), (some "413/154/352/401/148/388/417"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "413/154/352/401/148/388/417"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/93/0"), (some "413/154/352/401/148/388/418"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "413/154/352/401/148/388/418"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/176/0"), (some "413/154/352/401/148/388/423"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/176/148"), (some "413/154/352/401/148/388/423"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/176/225"), (some "413/154/352/401/148/388/423"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/176/241"), (some "413/154/352/401/148/388/423"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/176/258"), (some "413/154/352/401/148/388/423"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/176/281"), (some "413/154/352/401/148/388/423"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/176/300"), (some "413/154/352/401/148/388/423"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/187"), (some "413/154/352/401/148/388/424"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/198"), (some "413/154/352/401/148/388/424"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/209"), (some "413/154/352/401/148/388/424"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/218"), (some "413/154/352/401/148/388/424"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/219"), (some "413/154/352/401/148/388/424"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/221"), (some "413/154/352/401/148/388/424"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/223"), (some "413/154/352/401/148/388/424"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/226"), (some "413/154/352/401/148/388/424"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/227"), (some "413/154/352/401/148/388/424"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/228"), (some "413/154/352/401/148/388/424"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/229"), (some "413/154/352/401/148/388/424"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/230"), (some "413/154/352/401/148/388/424"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/231"), (some "413/154/352/401/148/388/424"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/232"), (some "413/154/352/401/148/388/424"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/234"), (some "413/154/352/401/148/388/424"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/240"), (some "413/154/352/401/148/388/425"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/242/0"), (some "413/154/352/401/148/388/426"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/242/148"), (some "413/154/352/401/148/388/426"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/243"), (some "413/154/352/401/148/388/427"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/249"), (some "413/154/352/401/148/388/428"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/244/0"), (some "413/154/352/401/148/388/429"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/244/148"), (some "413/154/352/401/148/388/429"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/245"), (some "413/154/352/401/148/388/430"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/247/0"), (some "413/154/352/401/148/388/431"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/404/258/395/247/148"), (some "413/154/352/401/148/388/432"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/251/0"), (some "413/154/352/401/148/388/433"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/251/225"), (some "413/154/352/401/148/388/433"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/254"), (some "413/154/352/401/148/388/434"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/255"), (some "413/154/352/401/148/388/434"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/256"), (some "413/154/352/401/148/388/434"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/267"), (some "413/154/352/401/148/388/435"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/268/0"), (some "413/154/352/401/148/388/436"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "413/154/352/401/148/388/436"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "412/153/226/404/258/395/276/0"), (some "413/154/352/401/148/388/437"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/276/148"), (some "413/154/352/401/148/388/437"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/404/258/395/311/0"), (some "413/154/352/401/148/388/438"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
