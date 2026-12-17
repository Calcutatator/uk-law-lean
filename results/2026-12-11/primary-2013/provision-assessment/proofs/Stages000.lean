import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/0"), (some "346/148/0/376/2/0"), (some ⟨2013, 3, 5, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/0", ⟨2013, 3, 5, by decide +kernel⟩, ⟨["346/148/0/376/0", "346/148/0/376/2", "346/148/0/376/4"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 3, 5, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/143"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/143"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/222"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/222"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/249"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/249"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/265"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/265"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/279"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/279"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/294"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/294"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/310"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/310"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/329"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/329"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/1"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/1"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/15"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/15"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/28"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/28"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/40"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/40"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/52"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/52"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/69"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/69"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/82"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/82"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/98"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/98"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/112"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/112"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/129"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/129"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/144"), (some "389/149/110/347/143/345"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/144"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/164"), (some "389/149/110/347/143/349"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/164"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/176"), (some "389/149/110/347/143/349"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/176"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/190"), (some "389/149/110/347/143/349"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/190"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/194"), (some "389/149/110/347/143/349"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/194"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/200"), (some "389/149/110/347/143/349"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/200"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/207"), (some "389/149/110/347/143/349"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/207"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/211"), (some "389/149/110/347/143/349"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/211"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/214"), (some "389/149/110/347/143/349"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/214"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/218"), (some "389/149/110/347/143/349"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/218"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/223"), (some "389/149/110/347/143/349"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/223"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/229"), (some "389/149/110/347/143/349"), (some ⟨2014, 2, 20, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/229"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/233"), (some "346/148/0/376/2/222"), (some ⟨2013, 5, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/222", ⟨2013, 5, 4, by decide +kernel⟩, ⟨["346/148/0/376/233", "346/148/0/376/236", "346/148/0/376/239", "346/148/0/376/241", "346/148/0/376/242", "346/148/0/376/243", "346/148/0/376/331", "346/148/0/376/334", "346/148/0/376/335", "346/148/0/375/265/370/229", "346/148/0/375/265/370/236", "346/148/0/375/265/370/239/0", "346/148/0/375/265/370/239/222", "346/148/0/375/265/370/241", "346/148/0/375/265/370/242"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 5, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/236"), (some "346/148/0/376/2/222"), (some ⟨2013, 5, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/222", ⟨2013, 5, 4, by decide +kernel⟩, ⟨["346/148/0/376/233", "346/148/0/376/236", "346/148/0/376/239", "346/148/0/376/241", "346/148/0/376/242", "346/148/0/376/243", "346/148/0/376/331", "346/148/0/376/334", "346/148/0/376/335", "346/148/0/375/265/370/229", "346/148/0/375/265/370/236", "346/148/0/375/265/370/239/0", "346/148/0/375/265/370/239/222", "346/148/0/375/265/370/241", "346/148/0/375/265/370/242"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 5, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/239"), (some "346/148/0/376/2/222"), (some ⟨2013, 5, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/222", ⟨2013, 5, 4, by decide +kernel⟩, ⟨["346/148/0/376/233", "346/148/0/376/236", "346/148/0/376/239", "346/148/0/376/241", "346/148/0/376/242", "346/148/0/376/243", "346/148/0/376/331", "346/148/0/376/334", "346/148/0/376/335", "346/148/0/375/265/370/229", "346/148/0/375/265/370/236", "346/148/0/375/265/370/239/0", "346/148/0/375/265/370/239/222", "346/148/0/375/265/370/241", "346/148/0/375/265/370/242"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 5, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/241"), (some "346/148/0/376/2/222"), (some ⟨2013, 5, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/222", ⟨2013, 5, 4, by decide +kernel⟩, ⟨["346/148/0/376/233", "346/148/0/376/236", "346/148/0/376/239", "346/148/0/376/241", "346/148/0/376/242", "346/148/0/376/243", "346/148/0/376/331", "346/148/0/376/334", "346/148/0/376/335", "346/148/0/375/265/370/229", "346/148/0/375/265/370/236", "346/148/0/375/265/370/239/0", "346/148/0/375/265/370/239/222", "346/148/0/375/265/370/241", "346/148/0/375/265/370/242"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 5, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/242"), (some "346/148/0/376/2/222"), (some ⟨2013, 5, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/222", ⟨2013, 5, 4, by decide +kernel⟩, ⟨["346/148/0/376/233", "346/148/0/376/236", "346/148/0/376/239", "346/148/0/376/241", "346/148/0/376/242", "346/148/0/376/243", "346/148/0/376/331", "346/148/0/376/334", "346/148/0/376/335", "346/148/0/375/265/370/229", "346/148/0/375/265/370/236", "346/148/0/375/265/370/239/0", "346/148/0/375/265/370/239/222", "346/148/0/375/265/370/241", "346/148/0/375/265/370/242"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 5, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/243"), (some "346/148/0/376/2/222"), (some ⟨2013, 5, 4, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"346/148/0/376/2/222", ⟨2013, 5, 4, by decide +kernel⟩, ⟨["346/148/0/376/233", "346/148/0/376/236", "346/148/0/376/239", "346/148/0/376/241", "346/148/0/376/242", "346/148/0/376/243", "346/148/0/376/331", "346/148/0/376/334", "346/148/0/376/335", "346/148/0/375/265/370/229", "346/148/0/375/265/370/236", "346/148/0/375/265/370/239/0", "346/148/0/375/265/370/239/222", "346/148/0/375/265/370/241", "346/148/0/375/265/370/242"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 5, 4, by decide +kernel⟩], 1),
  (⟨(some "346/148/0/376/245"), (some "389/148/114/347/143"), (some ⟨2013, 7, 19, by decide +kernel⟩), (some [.wales]), .remainder⟩, [⟨"389/148/114/347/143", ⟨2013, 7, 19, by decide +kernel⟩, ⟨["346/148/0/376/245", "346/148/0/376/247"], []⟩, (some [.wales]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "346/148/0/376/245"), (some "389/148/3/347/143/345"), (some ⟨2013, 4, 26, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/245"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/247"), (some "389/148/114/347/143"), (some ⟨2013, 7, 19, by decide +kernel⟩), (some [.wales]), .remainder⟩, [⟨"389/148/114/347/143", ⟨2013, 7, 19, by decide +kernel⟩, ⟨["346/148/0/376/245", "346/148/0/376/247"], []⟩, (some [.wales]), .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "346/148/0/376/247"), (some "389/148/3/347/143/349"), (some ⟨2013, 4, 26, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/247"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/250"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/250"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/251"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/251"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/254"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/254"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/256"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/256"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/258"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/258"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/259"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "346/148/0/376/259"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/260"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/260"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/261"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/261"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/262"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/262"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/263"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/263"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/266"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "346/148/0/376/266"), (some "346/148/0/376/2/249"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "346/148/0/376/267"), (some "389/148/114/347/222/345"), (some ⟨2013, 10, 1, by decide +kernel⟩), (some [.wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
