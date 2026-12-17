import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/143/370/329"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/143/370/1"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/143/370/15"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/143/370/28"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/143/370/40"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/143/370/52"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/222/370/249"), (some "389/148/62/347/143/388/356"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/388/356", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/375/222/370/249"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/375/222/370/40"), (some "389/148/62/347/143/388/357"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .whole⟩, [⟨"389/148/62/347/143/388/357", ⟨2013, 7, 4, by decide +kernel⟩, ⟨["346/148/222/375/222/370/40"], []⟩, (some [.wales]), .whole⟩], .wholeStartAgrees, [⟨2013, 7, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/222/375/222/370/0"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/222/370/143"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/222/370/222"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/222/370/265"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/222/370/279"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/222/370/294"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/222/370/310"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/222/370/329"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/222/370/1"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/222/370/15"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/222/370/28"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/222/370/0"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/222/370/143"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/222/370/222"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/222/370/249"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/222/370/265"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/222/370/279"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/222/370/294"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/222/370/310"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/222/370/329"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/222/370/1"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/222/370/15"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/222/370/28"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/222/370/40"), (some "346/148/222/376/241/143"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/222/375/249/370/308/143"), (some "389/148/62/347/143/390"), (some ⟨2013, 7, 4, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/0"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/143"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/222"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/249"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/265"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/279"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/294"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/310"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/329"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/1"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/15"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/28"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/40"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/52"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/69"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/82"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/98"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/112"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/129"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/144"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/164"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/176"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/190"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/194"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/200"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/207"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/211"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/214"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/218"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/223"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/229"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/233"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/236"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/239"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/241"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/242"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/243"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/245"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/247"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/250"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/251"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/254"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/256"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/258"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/259"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/260"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/261"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/262"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/263"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/266"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/267"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/222/375/249/370/269"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/270"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/271"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/272"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/273"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/276"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/277"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/278"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/280"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/281"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/283"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/222/375/249/370/284"), (some "389/148/62/347/222/0"), (some ⟨2014, 4, 1, by decide +kernel⟩), (some [.wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
