import UKLaw.Interpretation.ProvisionAssessment

open Std.Time UKLaw.Interpretation.AppointedCommencement UKLaw.Interpretation.ProvisionAssessment

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def cases0 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/18"), (some "443/157/281/392/287/389"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/389", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/429/0", "442/156/32/436/0", "442/156/32/436/152", "442/156/32/436/257", "442/156/32/436/287", "442/156/32/436/308", "442/156/32/436/322", "442/156/32/436/335", "442/156/32/436/352", "442/156/32/436/369", "442/156/32/436/1", "442/156/32/436/18", "442/156/32/436/32", "442/156/32/436/52", "442/156/32/436/64", "442/156/32/436/78", "442/156/32/436/90", "442/156/32/436/105", "442/156/32/436/122", "442/156/32/436/137", "442/156/32/436/153", "442/156/32/436/179"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/32"), (some "443/157/281/392/287/389"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/389", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/429/0", "442/156/32/436/0", "442/156/32/436/152", "442/156/32/436/257", "442/156/32/436/287", "442/156/32/436/308", "442/156/32/436/322", "442/156/32/436/335", "442/156/32/436/352", "442/156/32/436/369", "442/156/32/436/1", "442/156/32/436/18", "442/156/32/436/32", "442/156/32/436/52", "442/156/32/436/64", "442/156/32/436/78", "442/156/32/436/90", "442/156/32/436/105", "442/156/32/436/122", "442/156/32/436/137", "442/156/32/436/153", "442/156/32/436/179"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/52"), (some "443/157/281/392/287/389"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/389", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/429/0", "442/156/32/436/0", "442/156/32/436/152", "442/156/32/436/257", "442/156/32/436/287", "442/156/32/436/308", "442/156/32/436/322", "442/156/32/436/335", "442/156/32/436/352", "442/156/32/436/369", "442/156/32/436/1", "442/156/32/436/18", "442/156/32/436/32", "442/156/32/436/52", "442/156/32/436/64", "442/156/32/436/78", "442/156/32/436/90", "442/156/32/436/105", "442/156/32/436/122", "442/156/32/436/137", "442/156/32/436/153", "442/156/32/436/179"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/64"), (some "443/157/281/392/287/389"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/389", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/429/0", "442/156/32/436/0", "442/156/32/436/152", "442/156/32/436/257", "442/156/32/436/287", "442/156/32/436/308", "442/156/32/436/322", "442/156/32/436/335", "442/156/32/436/352", "442/156/32/436/369", "442/156/32/436/1", "442/156/32/436/18", "442/156/32/436/32", "442/156/32/436/52", "442/156/32/436/64", "442/156/32/436/78", "442/156/32/436/90", "442/156/32/436/105", "442/156/32/436/122", "442/156/32/436/137", "442/156/32/436/153", "442/156/32/436/179"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/78"), (some "443/157/281/392/287/389"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/389", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/429/0", "442/156/32/436/0", "442/156/32/436/152", "442/156/32/436/257", "442/156/32/436/287", "442/156/32/436/308", "442/156/32/436/322", "442/156/32/436/335", "442/156/32/436/352", "442/156/32/436/369", "442/156/32/436/1", "442/156/32/436/18", "442/156/32/436/32", "442/156/32/436/52", "442/156/32/436/64", "442/156/32/436/78", "442/156/32/436/90", "442/156/32/436/105", "442/156/32/436/122", "442/156/32/436/137", "442/156/32/436/153", "442/156/32/436/179"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/90"), (some "443/157/281/392/287/389"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/389", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/429/0", "442/156/32/436/0", "442/156/32/436/152", "442/156/32/436/257", "442/156/32/436/287", "442/156/32/436/308", "442/156/32/436/322", "442/156/32/436/335", "442/156/32/436/352", "442/156/32/436/369", "442/156/32/436/1", "442/156/32/436/18", "442/156/32/436/32", "442/156/32/436/52", "442/156/32/436/64", "442/156/32/436/78", "442/156/32/436/90", "442/156/32/436/105", "442/156/32/436/122", "442/156/32/436/137", "442/156/32/436/153", "442/156/32/436/179"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/105"), (some "443/157/281/392/287/389"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/389", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/429/0", "442/156/32/436/0", "442/156/32/436/152", "442/156/32/436/257", "442/156/32/436/287", "442/156/32/436/308", "442/156/32/436/322", "442/156/32/436/335", "442/156/32/436/352", "442/156/32/436/369", "442/156/32/436/1", "442/156/32/436/18", "442/156/32/436/32", "442/156/32/436/52", "442/156/32/436/64", "442/156/32/436/78", "442/156/32/436/90", "442/156/32/436/105", "442/156/32/436/122", "442/156/32/436/137", "442/156/32/436/153", "442/156/32/436/179"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/122"), (some "443/157/281/392/287/389"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/389", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/429/0", "442/156/32/436/0", "442/156/32/436/152", "442/156/32/436/257", "442/156/32/436/287", "442/156/32/436/308", "442/156/32/436/322", "442/156/32/436/335", "442/156/32/436/352", "442/156/32/436/369", "442/156/32/436/1", "442/156/32/436/18", "442/156/32/436/32", "442/156/32/436/52", "442/156/32/436/64", "442/156/32/436/78", "442/156/32/436/90", "442/156/32/436/105", "442/156/32/436/122", "442/156/32/436/137", "442/156/32/436/153", "442/156/32/436/179"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/137"), (some "443/157/281/392/287/389"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/389", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/429/0", "442/156/32/436/0", "442/156/32/436/152", "442/156/32/436/257", "442/156/32/436/287", "442/156/32/436/308", "442/156/32/436/322", "442/156/32/436/335", "442/156/32/436/352", "442/156/32/436/369", "442/156/32/436/1", "442/156/32/436/18", "442/156/32/436/32", "442/156/32/436/52", "442/156/32/436/64", "442/156/32/436/78", "442/156/32/436/90", "442/156/32/436/105", "442/156/32/436/122", "442/156/32/436/137", "442/156/32/436/153", "442/156/32/436/179"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/153"), (some "443/157/281/392/287/389"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/389", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/429/0", "442/156/32/436/0", "442/156/32/436/152", "442/156/32/436/257", "442/156/32/436/287", "442/156/32/436/308", "442/156/32/436/322", "442/156/32/436/335", "442/156/32/436/352", "442/156/32/436/369", "442/156/32/436/1", "442/156/32/436/18", "442/156/32/436/32", "442/156/32/436/52", "442/156/32/436/64", "442/156/32/436/78", "442/156/32/436/90", "442/156/32/436/105", "442/156/32/436/122", "442/156/32/436/137", "442/156/32/436/153", "442/156/32/436/179"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/179"), (some "443/157/281/392/287/389"), (some ⟨2015, 3, 23, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [⟨"443/157/281/392/287/389", ⟨2015, 3, 23, by decide +kernel⟩, ⟨["442/156/32/429/0", "442/156/32/436/0", "442/156/32/436/152", "442/156/32/436/257", "442/156/32/436/287", "442/156/32/436/308", "442/156/32/436/322", "442/156/32/436/335", "442/156/32/436/352", "442/156/32/436/369", "442/156/32/436/1", "442/156/32/436/18", "442/156/32/436/32", "442/156/32/436/52", "442/156/32/436/64", "442/156/32/436/78", "442/156/32/436/90", "442/156/32/436/105", "442/156/32/436/122", "442/156/32/436/137", "442/156/32/436/153", "442/156/32/436/179"], []⟩, none, .whole⟩], .wholeStartAgrees, [⟨2015, 3, 23, by decide +kernel⟩], 1),
  (⟨(some "442/156/32/436/192"), (some "443/156/239/392/257/389"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases0.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases0.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases1 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/204"), (some "443/156/239/392/257/389"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/217"), (some "443/156/239/392/257/389"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/232"), (some "443/156/239/392/257/389"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/240"), (some "443/156/239/392/257/389"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/245"), (some "443/156/239/392/257/389"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/250"), (some "443/156/239/392/257/389"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/254"), (some "443/156/239/392/257/389"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/258"), (some "443/156/239/392/257/389"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/261"), (some "443/156/239/392/257/389"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/265"), (some "443/156/239/392/257/389"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/266"), (some "443/156/239/392/257/389"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/271"), (some "443/156/239/392/257/394"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases1.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases1.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases2 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/272"), (some "443/156/239/392/257/394"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/275"), (some "443/156/239/392/257/394"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/279"), (some "443/156/239/392/257/394"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/283"), (some "443/156/239/392/257/394"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/285"), (some "443/156/239/392/257/394"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/288"), (some "443/156/239/392/257/394"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/291"), (some "443/156/239/392/257/394"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/294"), (some "443/156/239/392/257/394"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/296"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/297"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/298"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/300"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases2.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases2.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases3 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/304"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/305"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/306"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/309"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/310"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/311"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/312"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/314"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/315"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/317"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/318"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/320"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases3.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases3.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases4 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/321"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/323"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/324"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/325"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/326"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/328"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/329"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/330"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/331"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/333"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/334"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/336"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases4.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases4.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases5 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/337"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/339"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/340"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/341"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/342"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/343"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/345"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/348"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/349"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/353"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/354"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/356"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1)
]

example : cases5.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases5.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases6 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/358"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/359"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/361"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/362"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/363"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/365"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/367"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/370"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/372"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/374"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/376"), (some "443/156/239/392/257/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .whole⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/378"), (some "449/156/252/392/152/389"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases6.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases6.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel

private def cases7 : List (RecordedStart × List StartAuthority × Agreement × List PlainDate × Nat) := [
  (⟨(some "442/156/32/436/378"), (some "443/156/239/392/152/389"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/381"), (some "449/156/252/392/152/394"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/381"), (some "443/156/239/392/152/394"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/383"), (some "449/156/252/392/152/396"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/383"), (some "443/156/239/392/152/396"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/383"), (some "443/156/225/392/152"), (some ⟨2014, 9, 17, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [⟨"443/156/225/392/152", ⟨2014, 9, 17, by decide +kernel⟩, ⟨["442/156/32/436/383"], []⟩, none, .qualified⟩], .scopeUnresolved, [], 1),
  (⟨(some "442/156/32/436/384"), (some "449/156/252/392/152/398"), (some ⟨2014, 10, 21, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/384"), (some "443/156/239/392/152/398"), (some ⟨2014, 10, 20, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/385"), (some "449/156/41/392/152/389"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/385"), (some "443/156/380/392/152/389"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/387"), none, (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1),
  (⟨(some "442/156/32/436/2/0"), (some "449/156/41/392/152/394"), (some ⟨2014, 5, 13, by decide +kernel⟩), (some [.england, .wales]), .qualified⟩, [], .authorityUnreviewed, [], 1)
]

example : cases7.all (fun (r, a, expected, dates, _) => reconcileStart r a == expected && reviewedWholeDays r a == dates) = true ∧
    (cases7.map (fun (_, _, _, _, n) => n)).sum = 12 := by decide +kernel
