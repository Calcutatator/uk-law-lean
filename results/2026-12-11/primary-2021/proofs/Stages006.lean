import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/174/283/154"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/174"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/187"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/207"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/225"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/237"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/1"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/19"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/35"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/53"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/66"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/78"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/174/283/88"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/97"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/105"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/106"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/174/283/109"), (some "300/110/120/255/187/288"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/187/283/0"), (some "300/110/120/255/187/292"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/187/283/134"), (some "300/110/120/255/187/292"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/187/283/154"), (some "300/110/120/255/187/292"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/187/283/174"), (some "300/110/120/255/187/292"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/187/283/187/0"), (some "300/110/120/255/187/292"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/187/283/187/108"), (some "300/110/120/255/187/292"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/187/283/187/134"), (some "300/110/120/255/187/292"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/187/283/187/154"), (some "300/110/120/255/187/292"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/207/283/0"), (some "300/110/120/255/187/293"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/207/283/108"), (some "300/110/120/255/187/293"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/207/283/134"), (some "300/110/120/255/187/293"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/207/283/154"), (some "300/110/120/255/187/293"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/207/283/174"), (some "300/110/120/255/187/293"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/207/283/187"), (some "300/110/120/255/187/293"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/207/283/207"), (some "300/110/120/255/187/293"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/225/283/0"), (some "300/111/250/255/108/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/111/250/255/108/258", ⟨2022, 5, 5, by decide +kernel⟩, ⟨["256/110/0/289/225"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/108"), (some "300/111/250/255/108/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/111/250/255/108/258", ⟨2022, 5, 5, by decide +kernel⟩, ⟨["256/110/0/289/225"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/134"), (some "300/111/250/255/108/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/111/250/255/108/258", ⟨2022, 5, 5, by decide +kernel⟩, ⟨["256/110/0/289/225"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/154"), (some "300/111/250/255/108/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/111/250/255/108/258", ⟨2022, 5, 5, by decide +kernel⟩, ⟨["256/110/0/289/225"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/225/283/174"), (some "300/111/250/255/108/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/111/250/255/108/258", ⟨2022, 5, 5, by decide +kernel⟩, ⟨["256/110/0/289/225"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/187"), (some "300/111/250/255/108/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/111/250/255/108/258", ⟨2022, 5, 5, by decide +kernel⟩, ⟨["256/110/0/289/225"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/207"), (some "300/111/250/255/108/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/111/250/255/108/258", ⟨2022, 5, 5, by decide +kernel⟩, ⟨["256/110/0/289/225"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/225"), (some "300/111/250/255/108/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/111/250/255/108/258", ⟨2022, 5, 5, by decide +kernel⟩, ⟨["256/110/0/289/225"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/237"), (some "300/111/250/255/108/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/111/250/255/108/258", ⟨2022, 5, 5, by decide +kernel⟩, ⟨["256/110/0/289/225"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/0/289/225/283/1"), (some "300/111/250/255/108/258"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"300/111/250/255/108/258", ⟨2022, 5, 5, by decide +kernel⟩, ⟨["256/110/0/289/225"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "256/110/0/289/1/283/0"), (some "300/110/133/255/108/269"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/1/283/108"), (some "300/110/133/255/108/269"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/1/283/134"), (some "300/110/133/255/108/269"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/1/283/154"), (some "300/110/133/255/108/269"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/1/283/174"), (some "300/110/133/255/108/269"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/1/283/187"), (some "300/110/133/255/108/269"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/1/283/207"), (some "300/110/133/255/108/269"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/1/283/225"), (some "300/110/133/255/108/269"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/1/283/237"), (some "300/110/133/255/108/269"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/1/283/1"), (some "300/110/133/255/108/269"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/19/283/154"), (some "300/110/133/255/108/270"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/19/283/174"), (some "300/110/133/255/108/270"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/19/283/187"), (some "300/110/133/255/108/270"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "300/110/133/255/108/270"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨(some "256/110/0/289/19/283/207/134/260"), (some "300/110/133/255/108/270"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/35/283/0"), (some "300/110/133/255/108/274"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/35/283/108"), (some "300/110/133/255/108/274"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/35/283/134"), (some "300/110/133/255/108/274"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/35/283/154"), (some "300/110/133/255/108/274"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/35/283/174"), (some "300/110/133/255/108/274"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/35/283/187"), (some "300/110/133/255/108/274"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/35/283/207"), (some "300/110/133/255/108/274"), (some ⟨2021, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/53/283/0"), (some "300/110/120/255/187/297"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/53/283/108"), (some "300/110/120/255/187/297"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/53/283/134"), (some "300/110/120/255/187/297"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/53/283/154"), (some "300/110/120/255/187/297"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/53/283/174"), (some "300/110/120/255/187/297"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/53/283/187"), (some "300/110/120/255/187/297"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/53/283/207"), (some "300/110/120/255/187/297"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/53/283/225"), (some "300/110/120/255/187/297"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/0/289/53/283/237"), (some "300/110/120/255/187/297"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/53/283/1"), (some "300/110/120/255/187/297"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/53/283/19"), (some "300/110/120/255/187/297"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/0/289/53/283/35"), (some "300/110/120/255/187/297"), (some ⟨2022, 5, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/0"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/108"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/134"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/154"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/174"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/187"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/207"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/225"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "256/110/108/290/237"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/1"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/19"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/35"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/53"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/66"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/78"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/88"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/97"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/105"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/108/290/106"), (some "256/110/108/290/105"), (some ⟨2021, 3, 17, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "256/110/134/290/0"), (some "256/110/134/290/106/134"), (some ⟨2021, 6, 7, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
