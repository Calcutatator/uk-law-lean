import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/227"), (some "412/153/228/405/163/241/375"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/375", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/227"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/228"), none, (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/229"), none, none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/230"), (some "412/153/228/405/163/241/382"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/382", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/230", "412/153/228/405/231", "412/153/228/405/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/231"), (some "412/153/228/405/163/241/382"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/382", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/230", "412/153/228/405/231", "412/153/228/405/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/232"), (some "412/153/228/405/163/241/382"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/382", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/230", "412/153/228/405/231", "412/153/228/405/232"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/234"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/237"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/240"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/242"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/243"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/244"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/244/0"), (some "413/153/265/401/241/353"), (some ⟨2022, 5, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/244/148"), (some "413/153/265/401/241/353"), (some ⟨2022, 5, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/244/225"), (some "413/153/265/401/241/353"), (some ⟨2022, 5, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/244/241"), (some "413/153/265/401/241/353"), (some ⟨2022, 5, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/244/258"), (some "413/153/265/401/241/353"), (some ⟨2022, 5, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/244/281"), (some "413/153/265/401/241/353"), (some ⟨2022, 5, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/244/300"), (some "413/153/265/401/241/353"), (some ⟨2022, 5, 12, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/245"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/247"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/249"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/251"), (some "413/153/265/401/258/365"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/251"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/254"), (some "412/153/228/405/163/258/362"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/362", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/254", "412/153/228/405/259"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/255"), (some "413/153/265/401/258/367"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/255"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/256"), (some "413/153/265/401/258/369"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/256"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/259"), (some "412/153/228/405/163/258/362"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/362", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/254", "412/153/228/405/259"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/260"), (some "412/153/228/405/163/258/365"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/365", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/260"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/264"), (some "412/153/228/405/163/258/367"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/367", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/264", "412/153/228/405/266"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/266"), (some "412/153/228/405/163/258/367"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/367", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/264", "412/153/228/405/266"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/267"), (some "412/153/228/405/163/258/369"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/369", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/267"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/268"), (some "413/153/265/401/258/371"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/268"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/270"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/270/0"), (some "413/153/265/401/258/371"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/270/148"), (some "413/153/265/401/258/373"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/276"), (some "413/153/265/401/258/373"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/276"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/278"), (some "412/153/228/405/163/258/371"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/371", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/278"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/280"), (some "412/153/228/405/163/258/373"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/373", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/280"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/282"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/283"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/284"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/285"), (some "413/153/265/401/300"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/285"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/288"), (some "413/153/265/401/300"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/288"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/292"), (some "413/153/265/401/300"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/292"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/293"), (some "413/153/265/401/300"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/293"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/294"), (some "413/153/265/401/300"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/294"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/295"), (some "413/153/265/401/300"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/295"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/297"), (some "413/153/265/401/300"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/297"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/301"), (some "413/153/265/401/300"), (some ⟨2022, 8, 1, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/301"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/302"), (some "412/153/228/405/163/241/384"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/384", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/302"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/304"), (some "412/153/228/405/163/241/386"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/386", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/304"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/306"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/306/0"), (some "413/153/265/401/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/306/148"), (some "413/153/265/401/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/306/225"), (some "413/153/265/401/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/306/241"), (some "413/153/265/401/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/306/258"), (some "413/153/265/401/258/380"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/308"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/308/0"), (some "413/153/265/401/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/308/148"), (some "413/153/265/401/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/308/225"), (some "413/153/265/401/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/308/241"), (some "413/153/265/401/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/308/258"), (some "413/153/265/401/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/308/281"), (some "413/153/265/401/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/308/300"), (some "413/153/265/401/258/380"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/310"), (some "413/153/265/401/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/310"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/311"), (some "413/153/265/401/258/380"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/311"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/312"), (some "413/153/265/401/258/380"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/312"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/314"), (some "413/153/265/401/258/380"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/314"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/315"), (some "413/153/265/401/258/380"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/315"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/317"), (some "413/153/265/401/241/360"), (some ⟨2022, 5, 12, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/317"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/320"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/321"), (some "413/153/265/401/258/380"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/321"), (some "412/153/228/405/163/241/388"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/323"), (some "412/153/228/405/163/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/375", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/323", "412/153/228/405/324", "412/153/228/405/325", "412/153/228/405/326", "412/153/228/405/327", "412/153/228/405/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/324"), (some "412/153/228/405/163/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/375", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/323", "412/153/228/405/324", "412/153/228/405/325", "412/153/228/405/326", "412/153/228/405/327", "412/153/228/405/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/325"), (some "412/153/228/405/163/258/375"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/375", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/323", "412/153/228/405/324", "412/153/228/405/325", "412/153/228/405/326", "412/153/228/405/327", "412/153/228/405/329"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
