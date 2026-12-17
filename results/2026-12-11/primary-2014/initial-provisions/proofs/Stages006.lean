import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/305/430/150"), (some "443/154/251/386/254/407"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/150"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/176"), (some "443/154/251/386/149/411"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/176"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/189"), (some "443/154/251/386/254/409"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/189"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/201"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/214"), (some "443/154/251/386/149/413"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/214"), (some "443/154/251/386/254/411"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/214"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/229"), (some "443/154/251/386/149/415"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/229"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/305/430/237"), (some "443/154/251/386/149/419"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/237"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/242"), (some "443/154/251/386/149/421"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/242"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/247"), (some "443/154/251/386/149/425"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/247"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/251"), (some "443/154/251/386/149/426"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/251"), (some "443/154/251/386/254/413"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/251"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/255"), (some "443/154/251/386/149/428"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/255"), (some "443/154/251/386/254/415"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/255"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/305/430/258"), (some "443/154/251/386/149/432"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/258"), (some "443/154/251/386/254/419"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/258"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/262"), (some "443/154/251/386/254/421"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/262"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/263"), (some "443/154/251/386/149/433"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/263"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/268"), (some "443/154/251/386/254/425"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/268"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/269"), (some "443/154/251/386/149/438"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/269"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/272"), (some "443/154/251/386/149/442"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/305/430/272"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/276"), (some "443/154/251/386/149/444"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/276"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/280"), (some "443/154/251/386/254/426"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/280"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/282"), (some "443/154/251/386/254/428"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/282"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/285"), (some "443/154/251/386/254/428"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/285"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/288"), (some "443/154/251/386/149/458"), (some ⟨2015, 1, 16, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/288"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/291"), (some "443/153/89/386/149/383"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/305/430/291"), (some "385/153/305/430/306/149"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/293"), (some "443/153/89/386/254"), (some ⟨2014, 9, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/293"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/294"), (some "443/153/89/386/149/388"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/294"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/295"), (some "385/153/305/430/306/0/388"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/305/430/306/0/388", ⟨2014, 5, 12, by decide +kernel⟩, ⟨["385/153/305/430/295"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 5, 12, by decide +kernel⟩], 1),
  (⟨(some "385/153/305/430/297"), (some "385/153/305/430/306/0/390"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/305/430/306/0/390", ⟨2014, 5, 12, by decide +kernel⟩, ⟨["385/153/305/430/297"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 5, 12, by decide +kernel⟩], 1),
  (⟨(some "385/153/305/430/301"), (some "385/153/305/430/306/0/392"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/305/430/306/0/392", ⟨2014, 5, 12, by decide +kernel⟩, ⟨["385/153/305/430/301"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 5, 12, by decide +kernel⟩], 1),
  (⟨(some "385/153/305/430/302"), (some "443/154/251/386/254/432"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/302"), (some "443/153/89/386/149/390"), (some ⟨2014, 7, 14, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/430/302"), (some "385/153/305/430/306"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "385/153/305/430/303"), (some "385/153/305/430/306/0/394"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/305/430/306/0/394", ⟨2014, 5, 12, by decide +kernel⟩, ⟨["385/153/305/430/303"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 5, 12, by decide +kernel⟩], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/305/430/306"), (some "385/153/305/430/306/0/396"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/305/430/306/0/396", ⟨2014, 5, 12, by decide +kernel⟩, ⟨["385/153/305/430/306"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 5, 12, by decide +kernel⟩], 1),
  (⟨(some "385/153/305/430/307"), (some "385/153/305/430/306/0/398"), (some ⟨2014, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"385/153/305/430/306/0/398", ⟨2014, 5, 12, by decide +kernel⟩, ⟨["385/153/305/430/307"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 5, 12, by decide +kernel⟩], 1),
  (⟨(some "385/153/305/429/0/422/0"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/149"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .targetUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/254/284/388"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/347"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/363/0"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/363/149"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/363/254"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/363/284"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/363/305"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/305/429/0/422/363/318"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/363/331"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/363/347"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/1"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/17"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/49"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/61"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/75"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/87"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/102"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/119"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/134"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "385/153/305/429/0/422/150"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/176"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/189"), (some "443/154/251/386/254/433"), (some ⟨2015, 4, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "443/153/185/386/149/388/402"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1),
  (⟨(some "385/153/305/429/0/422/284"), (some "443/153/185/386/149/388/403"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/305"), (some "443/153/185/386/149/388/404"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/318"), (some "443/153/185/386/149/388/405"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/331"), (some "443/153/185/386/149/388/438"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/363/0"), (some "443/153/185/386/149/388/439"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/363/149"), (some "443/153/185/386/149/388/439"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/363/254"), (some "443/153/185/386/149/388/439"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "385/153/305/429/0/422/30"), (some "443/153/185/386/149/388/440"), (some ⟨2014, 8, 18, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
