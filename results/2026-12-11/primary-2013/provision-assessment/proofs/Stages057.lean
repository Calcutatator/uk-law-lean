import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/218/375/190/370/223"), (some "383/148/106/347/143"), (some ⟨2013, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/218/375/190/370/229"), (some "383/148/106/347/143"), (some ⟨2013, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/218/375/190/370/233"), (some "383/148/106/347/143"), (some ⟨2013, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/218/375/190/370/236"), (some "383/148/106/347/143"), (some ⟨2013, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/218/375/190/370/239"), (some "383/148/106/347/143"), (some ⟨2013, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/218/375/190/370/241"), (some "383/148/106/347/143"), (some ⟨2013, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/218/375/190/370/242"), (some "383/148/106/347/143"), (some ⟨2013, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/218/375/190/370/243"), (some "383/148/106/347/143"), (some ⟨2013, 9, 1, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/376/329/279"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/376/15/249"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/376/28"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/376/98/249"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/375/249/370/15"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/28"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/40"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/52"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/69"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/82"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/112"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/144"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/164"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/176"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/0"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/143"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/375/265/370/222"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/249"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/265"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/279"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/294"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/310"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/329"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/1"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/15"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/28"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/40"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/52"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/375/265/370/69"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/82"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/98"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/112"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/129"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/144"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/218"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/223"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/239"), (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨none, (some "383/149/231/347/143"), (some ⟨2014, 12, 10, by decide +kernel⟩), none, .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "382/148/223/376/0"), (some "383/149/333/347/222/345"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/149/333/347/222/345", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/376/0", "382/148/223/376/143", "382/148/223/376/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "382/148/223/376/143"), (some "383/149/333/347/222/345"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/149/333/347/222/345", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/376/0", "382/148/223/376/143", "382/148/223/376/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 13, by decide +kernel⟩], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/376/222"), (some "383/149/333/347/222/345"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/149/333/347/222/345", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/376/0", "382/148/223/376/143", "382/148/223/376/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "382/148/223/376/249"), (some "383/149/333/347/222/349"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"383/149/333/347/222/349", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/376/249"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "382/148/223/376/249"), (some "383/148/212/347/143/345"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/376/265"), (some "383/149/333/347/222/350"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/149/333/347/222/350", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/376/265"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "382/148/223/376/279"), (some "383/149/333/347/143/345"), (some ⟨2014, 1, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/376/279"), (some "383/149/333/347/265/345"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [⟨"383/149/333/347/265/345", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/376/279"], []⟩, none, .remainder⟩], .remainderStartAgrees, [], 1),
  (⟨(some "382/148/223/376/294"), (some "383/149/333/347/222/351"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/149/333/347/222/351", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/376/294", "382/148/223/376/310"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 13, by decide +kernel⟩], 1),
  (⟨(some "382/148/223/376/310"), (some "383/149/333/347/222/351"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/149/333/347/222/351", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/376/294", "382/148/223/376/310"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 3, 13, by decide +kernel⟩], 1),
  (⟨none, (some "383/149/91/347/143/345"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .targetUnresolved, [], 1),
  (⟨(some "382/148/223/376/1/0"), (some "383/149/333/347/222/352"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/222/352", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/376/1/0", "382/148/223/376/1/143"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/376/1/143"), (some "383/149/333/347/222/352"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/222/352", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/376/1/0", "382/148/223/376/1/143"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/376/1/222"), (some "383/149/333/347/222/355"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/222/355", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/375/143/370/143/0", "382/148/223/375/143/370/222", "382/148/223/375/143/370/249", "382/148/223/376/1/222"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/376/1/222"), (some "383/148/212/347/222/351"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/148/212/347/222/351", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["382/148/223/375/143/370/0", "382/148/223/375/143/370/143/143", "382/148/223/376/1/222"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨none, (some "383/149/333/347/222/353"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/149/333/347/222/353", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/376/15/0", "382/148/223/376/15/143", "382/148/223/376/15/222", "382/148/223/376/15/265", "382/148/223/376/15/279", "382/148/223/376/15/294"], []⟩, none, .whole⟩], .targetUnresolved, [], 1),
  (⟨(some "382/148/223/376/15/249"), (some "383/149/91/347/222/350"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/91/347/222/350", ⟨2014, 6, 30, by decide +kernel⟩, ⟨["382/148/223/376/15/249"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/376/15/249"), (some "383/149/333/347/222/361"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/376/15/249"), (some "383/148/212/347/143/349"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/376/15/249"), (some "383/148/212/347/222/352"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/148/212/347/222/352", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["382/148/223/375/249/370/211/222", "382/148/223/375/249/370/211/249", "382/148/223/376/15/249"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/376/28"), (some "383/149/91/347/143/349"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/376/40/0"), (some "383/149/333/347/143/349"), (some ⟨2014, 1, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/376/40/0"), (some "383/149/333/347/265/349"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/265/349", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/376/40"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/376/40/143"), (some "383/149/333/347/265/349"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/265/349", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/376/40"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/376/52"), (some "383/148/212/347/222/345"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/212/347/222/345", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["382/148/223/376/52"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "382/148/223/376/98/0"), (some "383/148/212/347/222/349"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/212/347/222/349", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["382/148/223/376/98/0", "382/148/223/376/98/143", "382/148/223/376/98/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 31, by decide +kernel⟩], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/376/98/143"), (some "383/148/212/347/222/349"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/212/347/222/349", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["382/148/223/376/98/0", "382/148/223/376/98/143", "382/148/223/376/98/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "382/148/223/376/98/222"), (some "383/148/212/347/222/349"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/212/347/222/349", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["382/148/223/376/98/0", "382/148/223/376/98/143", "382/148/223/376/98/222"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "382/148/223/376/98/249"), (some "383/149/333/347/222/362"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/376/98/249"), (some "383/149/333/347/265/351"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/265/351", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/294/370/164", "382/148/223/376/98/249"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/376/112"), (some "383/148/212/347/222/350"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/212/347/222/350", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["382/148/223/376/112", "382/148/223/376/129", "382/148/223/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "382/148/223/376/129"), (some "383/148/212/347/222/350"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/212/347/222/350", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["382/148/223/376/112", "382/148/223/376/129", "382/148/223/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "382/148/223/376/144"), (some "383/148/212/347/222/350"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/212/347/222/350", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["382/148/223/376/112", "382/148/223/376/129", "382/148/223/376/144"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2013, 10, 31, by decide +kernel⟩], 1),
  (⟨(some "382/148/223/375/0/370/0"), (some "383/149/333/347/222/354"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/333/347/222/354", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/375/0"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/0/370/143"), (some "383/149/333/347/222/354"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/333/347/222/354", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/375/0"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/0/370/222"), (some "383/149/333/347/222/354"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/333/347/222/354", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/375/0"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/0/370/0"), (some "383/148/212/347/143/345"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/0/370/143"), (some "383/148/212/347/143/345"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/375/0/370/222"), (some "383/148/212/347/143/345"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/143/370/143/0"), (some "383/149/333/347/222/355"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/333/347/222/355", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/375/143/370/143/0", "382/148/223/375/143/370/222", "382/148/223/375/143/370/249", "382/148/223/376/1/222"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/143/370/222"), (some "383/149/333/347/222/355"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/333/347/222/355", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/375/143/370/143/0", "382/148/223/375/143/370/222", "382/148/223/375/143/370/249", "382/148/223/376/1/222"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/143/370/249"), (some "383/149/333/347/222/355"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/149/333/347/222/355", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/375/143/370/143/0", "382/148/223/375/143/370/222", "382/148/223/375/143/370/249", "382/148/223/376/1/222"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/143/370/0"), (some "383/148/212/347/222/351"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/212/347/222/351", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["382/148/223/375/143/370/0", "382/148/223/375/143/370/143/143", "382/148/223/376/1/222"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/143/370/143/143"), (some "383/148/212/347/222/351"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"383/148/212/347/222/351", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["382/148/223/375/143/370/0", "382/148/223/375/143/370/143/143", "382/148/223/376/1/222"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/222/370/0"), (some "383/149/333/347/222/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/333/347/222/356", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/375/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/222/370/143"), (some "383/149/333/347/222/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/333/347/222/356", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/375/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/222/370/222"), (some "383/149/333/347/222/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/333/347/222/356", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/375/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/222/370/249"), (some "383/149/333/347/222/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/333/347/222/356", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/375/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/222/370/265"), (some "383/149/333/347/222/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/333/347/222/356", ⟨2014, 3, 13, by decide +kernel⟩, ⟨["382/148/223/375/222"], []⟩, none, .whole⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/249/370/190"), (some "383/149/91/347/222/345"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/149/91/347/222/345", ⟨2014, 6, 30, by decide +kernel⟩, ⟨["382/148/223/375/249/370/190"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2014, 6, 30, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
