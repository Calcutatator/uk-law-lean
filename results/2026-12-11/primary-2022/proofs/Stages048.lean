import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/22"), (some "413/153/45/401/148/362"), (some ⟨2022, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/153/45/401/148/362", ⟨2022, 12, 1, by decide +kernel⟩, ⟨["412/153/226/405/22"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/41"), (some "413/154/233/401/225/0/353"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/353", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/41"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/61"), (some "413/154/233/401/225/0/360"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/360", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/61"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/79"), (some "413/154/233/401/225/0/362"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/362", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/79"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/93"), (some "413/154/233/401/225/0/365"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/365", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/93"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/104"), (some "413/154/233/401/225/0/367"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/367", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/104"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/137"), (some "413/154/352/401/148/362"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/352/401/148/362", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/137"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/149"), (some "413/154/233/401/225/0/369"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/369", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/149"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/165"), (some "413/154/352/401/148/365"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/352/401/148/365", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/165"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/176"), (some "413/154/233/401/225/0/371"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/371", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/176", "412/153/226/404/148"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/187"), (some "413/154/233/401/225/0/373"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/373", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/187"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/198"), (some "413/154/233/401/225/0/375"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/375", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/198"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/209"), (some "413/154/233/401/225/0/380"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/380", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/209"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/218"), (some "413/154/352/401/148/367"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/352/401/148/367", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/218"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/219"), (some "413/154/233/401/225/0/382"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/382", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/219", "412/153/226/404/225"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/223"), (some "413/154/233/401/225/0/384"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/384", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/223"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/227"), (some "421/153/59/401/148/353"), (some ⟨2022, 12, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/153/59/401/148/353", ⟨2022, 12, 9, by decide +kernel⟩, ⟨["412/153/226/405/227"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/228"), (some "413/154/352/401/148/369"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/228"), (some "413/154/233/401/225/0/386"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/386", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/228"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/228/0"), (some "421/154/336/401/148/353"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/154/336/401/148/353", ⟨2023, 9, 5, by decide +kernel⟩, ⟨["412/153/226/405/228/0", "412/153/226/405/228/241"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/228/241"), (some "421/154/336/401/148/353"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/154/336/401/148/353", ⟨2023, 9, 5, by decide +kernel⟩, ⟨["412/153/226/405/228/0", "412/153/226/405/228/241"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/228/225"), (some "421/154/336/401/148/353"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/154/336/401/148/353", ⟨2023, 9, 5, by decide +kernel⟩, ⟨["412/153/226/405/228/0", "412/153/226/405/228/241"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/229"), (some "421/154/336/401/148/360/375"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/229"), (some "413/154/233/401/225/0/388"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/388", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/229", "412/153/226/405/230", "412/153/226/405/231"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/230"), (some "421/154/336/401/148/360/376"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/230"), (some "413/154/233/401/225/0/388"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/388", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/229", "412/153/226/405/230", "412/153/226/405/231"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/231"), (some "421/154/336/401/148/360/376"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/231"), (some "413/154/233/401/225/0/388"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/388", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/229", "412/153/226/405/230", "412/153/226/405/231"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/232"), (some "413/154/352/401/148/371"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/232"), (some "421/154/336/401/148/360/377"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/232"), (some "413/154/233/401/225/0/392"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/392", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/232"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/234"), (some "421/154/336/401/148/360/378"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/234"), (some "413/154/233/401/225/0/394"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/394", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/234"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/237"), (some "413/154/352/401/148/373"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/237"), (some "421/154/336/401/148/360/415"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/237"), (some "413/154/233/401/225/0/398"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/398", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/237"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/240"), (some "413/154/352/401/148/375"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/240"), (some "421/154/336/401/148/360/416"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/240"), (some "413/154/233/401/225/0/400"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/400", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/240"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/242"), (some "413/154/352/401/148/380"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/352/401/148/380", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/242"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/243"), (some "421/154/336/401/148/360/417"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/244"), (some "413/154/352/401/148/382"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/352/401/148/382", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/244"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/244"), (some "421/154/336/401/148/360/418"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/244"), (some "421/154/336/401/241/353"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/244"), (some "421/154/336/401/241/360"), (some ⟨2024, 1, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/154/336/401/241/360", ⟨2024, 1, 1, by decide +kernel⟩, ⟨["412/153/226/405/244"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/244"), (some "413/154/233/401/225/0/403"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/403", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/244"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/247"), (some "421/154/336/401/148/360/379"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/247"), (some "413/154/233/401/225/0/408"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/408", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/247"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/251"), (some "413/154/352/401/148/384"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/251"), (some "421/154/336/401/148/360/423"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/251"), (some "413/154/233/401/225/0/410"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/410", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/251"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/254"), (some "421/154/336/401/148/360/424"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/254"), (some "413/154/233/401/148/0/367"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/148/0/367", ⟨2023, 4, 1, by decide +kernel⟩, ⟨["412/153/226/405/254"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/255"), (some "421/153/313/401/148"), (some ⟨2022, 7, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/153/313/401/148", ⟨2022, 7, 28, by decide +kernel⟩, ⟨["412/153/226/405/255"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/256"), (some "421/154/336/401/148/360/425"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/256"), (some "413/154/233/401/225/0/415"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/415", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/256", "412/153/226/405/259", "412/153/226/405/260", "412/153/226/405/264", "412/153/226/405/266"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/259"), (some "421/154/336/401/148/360/425"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/259"), (some "413/154/233/401/225/0/415"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/415", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/256", "412/153/226/405/259", "412/153/226/405/260", "412/153/226/405/264", "412/153/226/405/266"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/260"), (some "421/154/336/401/148/360/425"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/260"), (some "413/154/233/401/225/0/415"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/415", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/256", "412/153/226/405/259", "412/153/226/405/260", "412/153/226/405/264", "412/153/226/405/266"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/264"), (some "421/154/336/401/148/360/425"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/264"), (some "413/154/233/401/225/0/415"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/415", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/256", "412/153/226/405/259", "412/153/226/405/260", "412/153/226/405/264", "412/153/226/405/266"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/266"), (some "413/154/233/401/225/0/415"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/415", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/256", "412/153/226/405/259", "412/153/226/405/260", "412/153/226/405/264", "412/153/226/405/266"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/267"), (some "413/154/352/401/148/386"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"413/154/352/401/148/386", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/267"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2023, 10, 1, by decide +kernel⟩], 1),
  (⟨(some "412/153/226/405/268"), (some "413/154/352/401/148/388"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/268"), (some "413/154/233/401/148/0/369"), (some ⟨2023, 4, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/268"), (some "413/154/233/401/225/0/420"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/268"), (some "421/153/59/401/148/360"), (some ⟨2022, 12, 9, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"421/153/59/401/148/360", ⟨2022, 12, 9, by decide +kernel⟩, ⟨["412/153/226/405/268"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/270"), (some "413/154/352/401/148/392"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/270"), (some "421/154/336/401/148/360/427"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/226/405/270"), (some "413/154/233/401/225/0/423"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/423", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/270"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "412/153/226/405/276"), (some "421/154/336/401/148/360/430"), (some ⟨2023, 9, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/302"), (some "413/154/233/401/225/0/453"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/453", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/302"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/304"), (some "413/154/233/401/225/0/454"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/454", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/304"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/306"), (some "413/154/233/401/225/0/455"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/455", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/306"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/308"), (some "413/154/233/401/225/0/459"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/459", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/308"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/310"), (some "413/154/233/401/225/0/460"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/460", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/310"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/311"), (some "413/154/352/401/148/394"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/352/401/148/394", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/311"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/312"), (some "413/154/352/401/148/398"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/352/401/148/398", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/312"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/314/0"), (some "413/154/233/401/225/0/461"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/461", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/314/0", "412/153/226/405/314/225", "412/153/226/405/314/241", "412/153/226/405/314/258"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/314/225"), (some "413/154/233/401/225/0/461"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/461", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/314/0", "412/153/226/405/314/225", "412/153/226/405/314/241", "412/153/226/405/314/258"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/314/241"), (some "413/154/233/401/225/0/461"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/461", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/314/0", "412/153/226/405/314/225", "412/153/226/405/314/241", "412/153/226/405/314/258"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/314/258"), (some "413/154/233/401/225/0/461"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/461", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/314/0", "412/153/226/405/314/225", "412/153/226/405/314/241", "412/153/226/405/314/258"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/314/148"), (some "413/154/352/401/148/400"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/226/405/330"), (some "413/154/233/401/225/0/462"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/462", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/330"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/351"), (some "413/154/352/401/148/403"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/352/401/148/403", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/351"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/2"), (some "413/154/352/401/148/408"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/352/401/148/408", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/2"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/9"), (some "413/154/352/401/148/410"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/352/401/148/410", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/9"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/12"), (some "413/154/352/401/148/415"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/352/401/148/415", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/12"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/13"), (some "413/154/352/401/148/420"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/352/401/148/420", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/13"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/15"), (some "413/154/352/401/148/423"), (some ⟨2023, 10, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/352/401/148/423", ⟨2023, 10, 1, by decide +kernel⟩, ⟨["412/153/226/405/15"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/16"), (some "413/154/233/401/225/0/463"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/463", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/16"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/18"), (some "413/154/233/401/225/0/464"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/464", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/18"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/20"), (some "413/154/233/401/225/0/465"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/465", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/20"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/23"), (some "413/154/233/401/225/0/466"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"413/154/233/401/225/0/466", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/23"], []⟩, none, .whole⟩], .remainderStartAgrees, [], 1),
  (⟨(some "412/153/226/405/27/0"), (some "413/154/233/401/225/0/456/375"), (some ⟨2023, 4, 6, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"413/154/233/401/225/0/456/375", ⟨2023, 4, 6, by decide +kernel⟩, ⟨["412/153/226/405/27/0"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
