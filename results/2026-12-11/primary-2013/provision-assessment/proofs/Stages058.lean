import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/375/249/370/112"), (some "383/149/91/347/222/349"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"383/149/91/347/222/349", ⟨2014, 6, 30, by decide +kernel⟩, ⟨["382/148/223/375/249/370/112"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/249/370/0"), (some "383/149/333/347/222/361/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/143"), (some "383/149/333/347/222/361/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/222"), (some "383/149/333/347/222/361/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/249"), (some "383/149/333/347/222/361/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/265"), (some "383/149/333/347/222/361/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/279"), (some "383/149/333/347/222/361/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/294"), (some "383/149/333/347/222/361/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/310"), (some "383/149/333/347/222/361/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/329"), (some "383/149/333/347/222/361/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/1"), (some "383/149/333/347/222/361/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/15"), (some "383/149/333/347/222/361/357"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/375/249/370/28"), (some "383/149/333/347/222/361/357"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/40"), (some "383/149/333/347/222/361/357"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/52"), (some "383/149/333/347/222/361/357"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/98"), (some "383/149/333/347/222/361/358"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/112"), (some "383/149/333/347/222/361/359"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/129"), (some "383/149/333/347/222/361/384"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/144"), (some "383/149/333/347/222/361/385"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/164"), (some "383/149/333/347/222/361/385"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/176"), (some "383/149/333/347/222/361/385"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/194"), (some "383/149/333/347/222/361/386"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/200"), (some "383/149/333/347/222/361/386"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/207"), (some "383/149/333/347/222/361/386"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/375/249/370/211/0"), (some "383/149/333/347/222/361/387"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/211/143"), (some "383/149/333/347/222/361/387"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/265"), (some "383/148/212/347/143/349"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/310"), (some "383/148/212/347/143/349"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/52"), (some "383/148/212/347/143/349"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/249/370/211/222"), (some "383/148/212/347/222/352"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/212/347/222/352", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["382/148/223/375/249/370/211/222", "382/148/223/375/249/370/211/249", "382/148/223/376/15/249"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/249/370/211/249"), (some "383/148/212/347/222/352"), (some ⟨2013, 10, 31, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"383/148/212/347/222/352", ⟨2013, 10, 31, by decide +kernel⟩, ⟨["382/148/223/375/249/370/211/222", "382/148/223/375/249/370/211/249", "382/148/223/376/15/249"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/265/370/0"), (some "383/149/91/347/143/349"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/329"), (some "383/149/91/347/143/349"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/265/370/129"), (some "383/149/91/347/143/349"), (some ⟨2014, 6, 30, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/279/370/0"), (some "383/149/333/347/143/349/356"), (some ⟨2014, 1, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/279/370/143"), (some "383/149/333/347/143/349/356"), (some ⟨2014, 1, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/375/279/370/249"), (some "383/149/333/347/143/349/357"), (some ⟨2014, 1, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/279/370/279"), (some "383/149/333/347/143/349/358"), (some ⟨2014, 1, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/279/370/294"), (some "383/149/333/347/143/349/358"), (some ⟨2014, 1, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/279/370/310"), (some "383/149/333/347/143/349/358"), (some ⟨2014, 1, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/279/370/329"), (some "383/149/333/347/143/349/358"), (some ⟨2014, 1, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/279/370/1"), (some "383/149/333/347/143/349/358"), (some ⟨2014, 1, 21, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/279/370/28"), (some "383/149/333/347/143/349/359"), (some ⟨2014, 1, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/279/370/40"), (some "383/149/333/347/143/349/359"), (some ⟨2014, 1, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/279/370/52"), (some "383/149/333/347/143/349/359"), (some ⟨2014, 1, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/279/370/69"), (some "383/149/333/347/143/349/359"), (some ⟨2014, 1, 21, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/279/370/0"), (some "383/149/333/347/265/350"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/265/350", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/279"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/279/370/143"), (some "383/149/333/347/265/350"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/265/350", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/279"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/375/279/370/222"), (some "383/149/333/347/265/350"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/265/350", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/279"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/279/370/249"), (some "383/149/333/347/265/350"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/333/347/265/350", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/279"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/279/370/265"), (some "383/149/333/347/265/350"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/333/347/265/350", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/279"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/279/370/279"), (some "383/149/333/347/265/350"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/265/350", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/279"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/279/370/294"), (some "383/149/333/347/265/350"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/265/350", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/279"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/279/370/310"), (some "383/149/333/347/265/350"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/265/350", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/279"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/279/370/329"), (some "383/149/333/347/265/350"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/265/350", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/279"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/279/370/1"), (some "383/149/333/347/265/350"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/333/347/265/350", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/279"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/279/370/15"), (some "383/149/333/347/265/350"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland]), .qualified⟩, [⟨"383/149/333/347/265/350", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/279"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/279/370/28"), (some "383/149/333/347/265/350"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/265/350", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/279"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/279/370/40"), (some "383/149/333/347/265/350"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/265/350", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/279"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/279/370/52"), (some "383/149/333/347/265/350"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/265/350", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/279"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/375/279/370/69"), (some "383/149/333/347/265/350"), (some ⟨2014, 6, 3, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [⟨"383/149/333/347/265/350", ⟨2014, 6, 3, by decide +kernel⟩, ⟨["382/148/223/375/279"], []⟩, none, .remainder⟩], .scopeUnresolved, [], 1),
  (⟨(some "382/148/223/375/294/370/0"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/143"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/222"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/249"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/265"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/279"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/294"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/310"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/329"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/1"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/15"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/375/294/370/28"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/40"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/52"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/69"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/82"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/98"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/112"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/129"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/144"), (some "383/149/333/347/222/362/356"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/176"), (some "383/149/333/347/222/362/357"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/190"), (some "383/149/333/347/222/362/357"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/194"), (some "383/149/333/347/222/362/357"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "382/148/223/375/294/370/200"), (some "383/149/333/347/222/362/357"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/207"), (some "383/149/333/347/222/362/357"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/211"), (some "383/149/333/347/222/362/357"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/214"), (some "383/149/333/347/222/362/357"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/229"), (some "383/149/333/347/222/362/358"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/233"), (some "383/149/333/347/222/362/358"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/236"), (some "383/149/333/347/222/362/358"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/241"), (some "383/149/333/347/222/362/359"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/242"), (some "383/149/333/347/222/362/359"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/243"), (some "383/149/333/347/222/362/359"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/245"), (some "383/149/333/347/222/362/359"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "382/148/223/375/294/370/247"), (some "383/149/333/347/222/362/359"), (some ⟨2014, 3, 13, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
