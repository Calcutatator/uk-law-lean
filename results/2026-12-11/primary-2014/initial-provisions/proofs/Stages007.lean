import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/305/429/0/422/0"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/149"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/254"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/284"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/305"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/318"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/331"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/347"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/363"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/1"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/17"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/30"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/305/429/0/422/49"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/61"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/75"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/87"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/102"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/119"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/134"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/150"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/176"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/189"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/149/422/0"), (some "443/154/100/386/149/390"), (some ⟨2016, 1, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/149/422/0"), (some "443/154/251/386/149/459"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/305/429/149/422/254"), (some "443/154/251/386/149/459"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/149/422/149"), (some "443/154/251/386/254/438"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/149/422/0"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/149/422/149"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/149/422/254"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/254/422/0/0"), (some "443/154/251/386/254/442"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/254/422/0/149"), (some "443/154/251/386/254/442"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/254/422/0/318"), (some "443/154/251/386/254/442"), (some ⟨2015, 4, 1, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/254/422/0/284"), (some "443/154/251/386/254/442"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/254/422/0/305"), (some "443/154/251/386/254/442"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/254/422/149"), (some "443/154/251/386/254/442"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/254/422/254"), (some "443/154/251/386/254/444"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/305/429/254/422/0/0"), (some "443/153/89/386/149/392"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/254/422/0/149"), (some "443/153/89/386/149/392"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/254/422/0/318"), (some "443/153/89/386/149/392"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/254/422/0"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/254/422/254"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/429/254/422/149"), (some "385/153/305/430/306/254"), (some ⟨2014, 7, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/284"), (some "443/154/251/386/149/384"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/284"), (some "385/153/305/430/306/0/383"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/305/430/306/0/383", ⟨2014, 5, 12, by decide +kernel⟩, ⟨["385/153/305/430/0"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "385/153/318/430/0"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/149"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/254"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/284"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/318/430/305"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/318"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/331"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/347"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/363"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/1"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/17"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/30"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/49"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/61"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/75"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/87"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/318/430/102"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/119"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/134"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/318/430/150"), (some "385/153/318/430/134"), (some ⟨2014, 7, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/284"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/305"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/318"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/331"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/347"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/363"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/1"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/17"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/430/30"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/49"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/247"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/251"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/255"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/258"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/262"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/263"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/268"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/269"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/285"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/288"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/331/430/291"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/293"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/294"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/297"), (some "443/155/13/386/149"), (some ⟨2016, 11, 23, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/0"), (some "443/154/126/386/149/383"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/0"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/149"), (some "443/154/126/386/149/388"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/149"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/149"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/331/430/254"), (some "443/154/126/386/149/390"), (some ⟨2015, 11, 23, by decide +kernel⟩), (some [.wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/254"), none, (some ⟨2014, 12, 1, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/331/430/254"), (some "385/153/331/430/67/254"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
