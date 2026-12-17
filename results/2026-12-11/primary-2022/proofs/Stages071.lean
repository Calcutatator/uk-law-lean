import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/106/0"), (some "412/153/228/405/163/258/410"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/106/148"), (some "412/153/228/405/163/241/403"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"412/153/228/405/163/241/403", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/106/148", "412/153/228/405/106/225", "412/153/228/405/106/241", "412/153/228/405/106/258", "412/153/228/405/106/281", "412/153/228/405/106/300", "412/153/228/405/106/316", "412/153/228/405/106/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/106/225"), (some "412/153/228/405/163/241/403"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"412/153/228/405/163/241/403", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/106/148", "412/153/228/405/106/225", "412/153/228/405/106/241", "412/153/228/405/106/258", "412/153/228/405/106/281", "412/153/228/405/106/300", "412/153/228/405/106/316", "412/153/228/405/106/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/106/241"), (some "412/153/228/405/163/241/403"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"412/153/228/405/163/241/403", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/106/148", "412/153/228/405/106/225", "412/153/228/405/106/241", "412/153/228/405/106/258", "412/153/228/405/106/281", "412/153/228/405/106/300", "412/153/228/405/106/316", "412/153/228/405/106/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/106/258"), (some "412/153/228/405/163/241/403"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"412/153/228/405/163/241/403", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/106/148", "412/153/228/405/106/225", "412/153/228/405/106/241", "412/153/228/405/106/258", "412/153/228/405/106/281", "412/153/228/405/106/300", "412/153/228/405/106/316", "412/153/228/405/106/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/106/281"), (some "412/153/228/405/163/241/403"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"412/153/228/405/163/241/403", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/106/148", "412/153/228/405/106/225", "412/153/228/405/106/241", "412/153/228/405/106/258", "412/153/228/405/106/281", "412/153/228/405/106/300", "412/153/228/405/106/316", "412/153/228/405/106/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/106/300"), (some "412/153/228/405/163/241/403"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"412/153/228/405/163/241/403", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/106/148", "412/153/228/405/106/225", "412/153/228/405/106/241", "412/153/228/405/106/258", "412/153/228/405/106/281", "412/153/228/405/106/300", "412/153/228/405/106/316", "412/153/228/405/106/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/106/316"), (some "412/153/228/405/163/241/403"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"412/153/228/405/163/241/403", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/106/148", "412/153/228/405/106/225", "412/153/228/405/106/241", "412/153/228/405/106/258", "412/153/228/405/106/281", "412/153/228/405/106/300", "412/153/228/405/106/316", "412/153/228/405/106/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/106/331"), (some "412/153/228/405/163/241/403"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .northernIreland]), .whole⟩, [⟨"412/153/228/405/163/241/403", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/106/148", "412/153/228/405/106/225", "412/153/228/405/106/241", "412/153/228/405/106/258", "412/153/228/405/106/281", "412/153/228/405/106/300", "412/153/228/405/106/316", "412/153/228/405/106/331"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/107"), (some "412/153/228/405/163/258/415"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/415", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/107"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/108"), (some "412/153/228/405/163/241/408"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/408", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/108", "412/153/228/405/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/109"), (some "412/153/228/405/163/241/408"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/408", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/108", "412/153/228/405/109"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/110"), (some "412/153/228/405/163/241/410"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/111"), (some "412/153/228/405/163/241/415"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/415", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/111"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/112/0"), (some "413/153/265/401/258/408"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/112/148"), (some "412/153/228/405/163/241/420"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/420", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/112/148", "412/153/228/405/112/225", "412/153/228/405/112/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/112/225"), (some "412/153/228/405/163/241/420"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/420", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/112/148", "412/153/228/405/112/225", "412/153/228/405/112/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/112/241"), (some "412/153/228/405/163/241/420"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/420", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/112/148", "412/153/228/405/112/225", "412/153/228/405/112/241"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/113"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/114"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/116"), (some "412/153/228/405/163/0"), none, (some [.scotland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/117"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/118"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨none, (some "413/153/265/401/258/410"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .targetUnresolved, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/119"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/120"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/121"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/122"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/123"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/124"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/125"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/127"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/128"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/129"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/130"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/131"), (some "412/153/228/405/163/258/420"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/420", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/131", "412/153/228/405/132", "412/153/228/405/133", "412/153/228/405/134", "412/153/228/405/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/132"), (some "412/153/228/405/163/258/420"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/420", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/131", "412/153/228/405/132", "412/153/228/405/133", "412/153/228/405/134", "412/153/228/405/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/133"), (some "412/153/228/405/163/258/420"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/420", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/131", "412/153/228/405/132", "412/153/228/405/133", "412/153/228/405/134", "412/153/228/405/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/134"), (some "412/153/228/405/163/258/420"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/420", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/131", "412/153/228/405/132", "412/153/228/405/133", "412/153/228/405/134", "412/153/228/405/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/135"), (some "412/153/228/405/163/258/420"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/420", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/131", "412/153/228/405/132", "412/153/228/405/133", "412/153/228/405/134", "412/153/228/405/135"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/136"), (some "412/153/228/405/163/241/423"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/423", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/136"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/138"), (some "413/153/265/401/281/353"), (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales]), .remainder⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/138"), (some "412/153/228/405/163/241/453"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/139"), (some "412/153/228/405/163/241/454"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/241/454", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/139"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/140"), (some "413/153/265/401/281/360"), (some ⟨2022, 6, 29, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/140"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/141"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .whole⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/142"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/143"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/405/144"), (some "412/153/228/405/163/258/423"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/423", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/144", "412/153/228/405/145"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/145"), (some "412/153/228/405/163/258/423"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/423", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/144", "412/153/228/405/145"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/146"), (some "412/153/228/405/163/241/354"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/228/405/163/241/354", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/146", "412/153/228/405/147"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/147"), (some "412/153/228/405/163/241/354"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/228/405/163/241/354", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/146", "412/153/228/405/147"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/150"), (some "412/153/228/405/163/258/453"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/453", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/150"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/151/0"), (some "412/153/228/405/163/258/454"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/454", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/151/0"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/151/148"), none, (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/152"), (some "412/153/228/405/163/241/355"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [⟨"412/153/228/405/163/241/355", ⟨2022, 4, 28, by decide +kernel⟩, ⟨["412/153/228/405/152"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 4, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/158"), (some "412/153/228/405/163/241/356"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/159"), (some "412/153/228/405/163/258/354"), (some ⟨2022, 6, 28, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"412/153/228/405/163/258/354", ⟨2022, 6, 28, by decide +kernel⟩, ⟨["412/153/228/405/159"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2022, 6, 28, by decide +kernel⟩], 1),
  (⟨(some "412/153/228/405/160"), (some "412/153/228/405/163/241/356"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/405/161"), (some "412/153/228/405/163/241/356"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/162"), (some "412/153/228/405/163/241/356"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/163"), (some "412/153/228/405/163/241/356"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/405/164"), (some "412/153/228/405/163/241/356"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales, .scotland, .northernIreland]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/0"), (some "412/153/228/405/163/241/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/148"), (some "412/153/228/405/163/241/360"), (some ⟨2022, 4, 28, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "412/153/228/404/225/396/0"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/225/396/148"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/225/396/225"), (some "412/153/228/405/163/0"), none, (some [.england, .wales, .scotland, .northernIreland]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/0"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/148"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/225"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/241/395/241"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/258"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/281"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/300"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/316"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/331"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/1"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/22"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/41"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/61"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/79"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/93"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "412/153/228/404/241/395/104"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/115"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/126"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/137"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/149"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/165"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/176"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/187"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/198"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/209"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/218"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1),
  (⟨(some "412/153/228/404/241/395/219"), (some "412/153/228/405/163/0"), none, (some [.england, .wales]), .qualified⟩, [], .dateUnresolved, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
