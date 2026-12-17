import UKLaw.Interpretation.ProvisionLifecycle
open Std.Time UKLaw.Interpretation.AppointedCommencement
open UKLaw.Interpretation.ProvisionAssessment UKLaw.Interpretation.ProvisionLifecycle
set_option maxRecDepth 8192
set_option maxHeartbeats 0

-- Tests assume the address is inside the stated territory's extent.
-- Extent, changes, savings and actual application are separate enquiries.
private def evaluate (rows : List (IndexedScope × PlainDate)) (path : List Nat)
    (area : Territory) : StartReading :=
  let matching := rows.filter fun (scope, _) => scope.covers path area
  let days := fun kind => (matching.filter fun (scope, _) => scope.quality == kind).map Prod.snd
  readStart ⟨2026, 12, 11, by decide +kernel⟩ .insidePublishedExtent (days .whole) (days .remainder)

-- asp/2010/1
private def rules0 : List (IndexedScope × PlainDate) := [
  -- ssi/2010/195/article/2/2
  (⟨[[208, 115, 0, 224, 78]], [], (some [.scotland]), .whole⟩, ⟨2010, 6, 7, by decide +kernel⟩),
  -- ssi/2010/195/article/2/1
  (⟨[[208, 115, 0, 224, 0], [208, 115, 0, 224, 137], [208, 115, 0, 224, 130], [208, 115, 0, 224, 141], [208, 115, 0, 224, 152], [208, 115, 0, 224, 163], [208, 115, 0, 224, 174], [208, 115, 0, 224, 185], [208, 115, 0, 224, 196], [208, 115, 0, 224, 1], [208, 115, 0, 224, 12], [208, 115, 0, 224, 23], [208, 115, 0, 224, 34], [208, 115, 0, 224, 45], [208, 115, 0, 224, 56], [208, 115, 0, 224, 67], [208, 115, 0, 224, 89], [208, 115, 0, 224, 100], [208, 115, 0, 224, 112], [208, 115, 0, 224, 121], [208, 115, 0, 224, 122], [208, 115, 0, 224, 123], [208, 115, 0, 224, 124], [208, 115, 0, 224, 125], [208, 115, 0, 224, 126], [208, 115, 0, 224, 127], [208, 115, 0, 224, 128], [208, 115, 0, 224, 129], [208, 115, 0, 224, 131], [208, 115, 0, 223, 0], [208, 115, 0, 223, 111]], [], (some [.scotland]), .qualified⟩, ⟨2010, 6, 7, by decide +kernel⟩),
  -- ssi/2010/195/article/6
  (⟨[[208, 115, 0, 224, 137]], [], (some [.scotland]), .qualified⟩, ⟨2010, 6, 7, by decide +kernel⟩),
]

private def cases0_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 223, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 223, 111], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 1], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 12], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 23], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 34], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 45], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 56], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 67], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 78], .scotland, (.wholeStarted ⟨2010, 6, 7, by decide +kernel⟩)),
  ([208, 115, 0, 224, 89], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 100], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 111], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 112], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 121], .scotland, .noWholeAuthorityLocated),
]
example : cases0_0.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 224, 122], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 123], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 124], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 125], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 126], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 127], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 128], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 129], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 130], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 131], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 132], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 133], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 134], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 135], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 136], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 137], .scotland, .noWholeAuthorityLocated),
]
example : cases0_16.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 224, 138], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 141], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 152], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 163], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 174], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 185], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 196], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 224, 0], .england, .noWholeAuthorityLocated),
]
example : cases0_32.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

-- asp/2010/2
private def rules1 : List (IndexedScope × PlainDate) := [
  -- ssi/2010/70/article/2
  (⟨[[208, 115, 111, 224, 0], [208, 115, 111, 224, 111], [208, 115, 111, 224, 130], [208, 115, 111, 224, 141], [208, 115, 111, 224, 152], [208, 115, 111, 224, 163], [208, 115, 111, 224, 174], [208, 115, 111, 224, 185], [208, 115, 111, 224, 196], [208, 115, 111, 224, 1], [208, 115, 111, 224, 12], [208, 115, 111, 224, 23], [208, 115, 111, 224, 34], [208, 115, 111, 224, 45], [208, 115, 111, 224, 56], [208, 115, 111, 224, 67], [208, 115, 111, 224, 78], [208, 115, 111, 224, 89], [208, 115, 111, 223, 0], [208, 115, 111, 223, 111], [208, 115, 111, 223, 130]], [], (some [.scotland]), .remainder⟩, ⟨2010, 4, 5, by decide +kernel⟩),
]

private def cases1_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 111, 223, 0], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 223, 111], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 223, 130], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 0], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 1], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 12], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 23], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 34], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 45], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 56], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 67], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 78], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 89], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 100], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 111, 224, 111], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 112], .scotland, .noWholeAuthorityLocated),
]
example : cases1_0.all (fun (p, t, v) => evaluate rules1 p t == v) = true := by decide +kernel

private def cases1_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 111, 224, 121], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 111, 224, 122], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 111, 224, 130], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 141], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 152], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 163], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 174], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 185], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 196], .scotland, (.fullyStartedBy ⟨2010, 4, 5, by decide +kernel⟩)),
  ([208, 115, 111, 224, 0], .england, .noWholeAuthorityLocated),
]
example : cases1_16.all (fun (p, t, v) => evaluate rules1 p t == v) = true := by decide +kernel

-- asp/2010/3
private def rules2 : List (IndexedScope × PlainDate) := [
  -- ssi/2010/345/article/2/1
  (⟨[[208, 115, 130, 224, 124]], [], (some [.scotland]), .whole⟩, ⟨2010, 10, 24, by decide +kernel⟩),
  -- ssi/2010/345/article/2/2
  (⟨[[208, 115, 130, 224, 141], [208, 115, 130, 224, 185], [208, 115, 130, 224, 12], [208, 115, 130, 224, 100], [208, 115, 130, 224, 127], [208, 115, 130, 223, 0]], [], (some [.scotland]), .qualified⟩, ⟨2010, 10, 24, by decide +kernel⟩),
  -- ssi/2010/345/article/2/1
  (⟨[[208, 115, 130, 224, 152], [208, 115, 130, 224, 163], [208, 115, 130, 224, 174], [208, 115, 130, 224, 1], [208, 115, 130, 224, 23], [208, 115, 130, 224, 34], [208, 115, 130, 224, 45], [208, 115, 130, 224, 125], [208, 115, 130, 224, 126], [208, 115, 130, 224, 128], [208, 115, 130, 224, 129], [208, 115, 130, 224, 131], [208, 115, 130, 224, 132], [208, 115, 130, 224, 133], [208, 115, 130, 224, 134], [208, 115, 130, 224, 135], [208, 115, 130, 224, 136], [208, 115, 130, 224, 137]], [], (some [.scotland]), .whole⟩, ⟨2011, 4, 1, by decide +kernel⟩),
  -- ssi/2010/345/article/2/2
  (⟨[[208, 115, 130, 224, 141], [208, 115, 130, 224, 185], [208, 115, 130, 224, 12], [208, 115, 130, 224, 127], [208, 115, 130, 223, 0]], [], (some [.scotland]), .remainder⟩, ⟨2011, 4, 1, by decide +kernel⟩),
  -- ssi/2010/345/article/2/1
  (⟨[[208, 115, 130, 224, 56], [208, 115, 130, 224, 67], [208, 115, 130, 224, 78], [208, 115, 130, 224, 89], [208, 115, 130, 224, 112], [208, 115, 130, 224, 121], [208, 115, 130, 224, 122], [208, 115, 130, 224, 123]], [], (some [.scotland]), .whole⟩, ⟨2011, 10, 1, by decide +kernel⟩),
  -- ssi/2010/345/article/2/2
  (⟨[[208, 115, 130, 224, 100]], [], (some [.scotland]), .remainder⟩, ⟨2011, 10, 1, by decide +kernel⟩),
  -- ssi/2010/372/article/2/a
  (⟨[[208, 115, 130, 224, 139], [208, 115, 130, 224, 140]], [], (some [.scotland]), .qualified⟩, ⟨2010, 11, 8, by decide +kernel⟩),
  -- ssi/2010/372/article/2/b
  (⟨[[208, 115, 130, 224, 138], [208, 115, 130, 224, 139], [208, 115, 130, 224, 140]], [], (some [.scotland]), .remainder⟩, ⟨2010, 12, 22, by decide +kernel⟩),
  -- ssi/2013/106/article/3
  (⟨[[208, 115, 130, 224, 196]], [], (some [.scotland]), .qualified⟩, ⟨2013, 4, 29, by decide +kernel⟩),
  -- ssi/2013/38/article/2/a
  (⟨[[208, 115, 130, 224, 0], [208, 115, 130, 224, 111], [208, 115, 130, 224, 130]], [], (some [.scotland]), .qualified⟩, ⟨2013, 2, 26, by decide +kernel⟩),
  -- ssi/2013/38/article/2/b
  (⟨[[208, 115, 130, 224, 0], [208, 115, 130, 224, 111], [208, 115, 130, 224, 130]], [], (some [.scotland]), .qualified⟩, ⟨2013, 4, 29, by decide +kernel⟩),
  -- ssi/2013/38/article/2/c
  (⟨[[208, 115, 130, 224, 0], [208, 115, 130, 224, 111], [208, 115, 130, 224, 130]], [], (some [.scotland]), .remainder⟩, ⟨2015, 4, 6, by decide +kernel⟩),
]

private def cases2_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 130, 223, 0], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 223, 0, 221, 130], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 0], .scotland, (.fullyStartedBy ⟨2015, 4, 6, by decide +kernel⟩)),
  ([208, 115, 130, 224, 1], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 12], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 23], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 34], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 45], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 45, 141], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 45, 141, 207], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 56], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 67], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 78], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 89], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 100], .scotland, (.fullyStartedBy ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 111], .scotland, (.fullyStartedBy ⟨2015, 4, 6, by decide +kernel⟩)),
]
example : cases2_0.all (fun (p, t, v) => evaluate rules2 p t == v) = true := by decide +kernel

private def cases2_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 130, 224, 112], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 121], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 122], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 123], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 124], .scotland, (.wholeStarted ⟨2010, 10, 24, by decide +kernel⟩)),
  ([208, 115, 130, 224, 125], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 126], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 127], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 128], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 129], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 130], .scotland, (.fullyStartedBy ⟨2015, 4, 6, by decide +kernel⟩)),
  ([208, 115, 130, 224, 131], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 132], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 133], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 134], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 135], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
]
example : cases2_16.all (fun (p, t, v) => evaluate rules2 p t == v) = true := by decide +kernel

private def cases2_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 130, 224, 136], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 137], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 138], .scotland, (.fullyStartedBy ⟨2010, 12, 22, by decide +kernel⟩)),
  ([208, 115, 130, 224, 139], .scotland, (.fullyStartedBy ⟨2010, 12, 22, by decide +kernel⟩)),
  ([208, 115, 130, 224, 140], .scotland, (.fullyStartedBy ⟨2010, 12, 22, by decide +kernel⟩)),
  ([208, 115, 130, 224, 141], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 142], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 130, 224, 143], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 130, 224, 144], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 130, 224, 145], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 130, 224, 152], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 163], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 174], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 185], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 130, 224, 196], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 130, 224, 0], .england, .noWholeAuthorityLocated),
]
example : cases2_32.all (fun (p, t, v) => evaluate rules2 p t == v) = true := by decide +kernel

-- asp/2010/5
private def rules3 : List (IndexedScope × PlainDate) := [
  -- ssi/2010/230/article/2/a
  (⟨[[208, 115, 152, 224, 130], [208, 115, 152, 224, 141], [208, 115, 152, 224, 152], [208, 115, 152, 224, 163], [208, 115, 152, 224, 174], [208, 115, 152, 224, 185], [208, 115, 152, 224, 196], [208, 115, 152, 224, 1], [208, 115, 152, 224, 12], [208, 115, 152, 224, 23], [208, 115, 152, 224, 34], [208, 115, 152, 224, 45], [208, 115, 152, 224, 56], [208, 115, 152, 224, 67], [208, 115, 152, 224, 78], [208, 115, 152, 224, 89]], [], (some [.scotland]), .whole⟩, ⟨2010, 7, 1, by decide +kernel⟩),
  -- ssi/2010/230/article/2/b
  (⟨[[208, 115, 152, 224, 171], [208, 115, 152, 224, 172], [208, 115, 152, 224, 173], [208, 115, 152, 224, 175], [208, 115, 152, 224, 176], [208, 115, 152, 224, 177], [208, 115, 152, 224, 178], [208, 115, 152, 224, 179], [208, 115, 152, 224, 180], [208, 115, 152, 224, 181], [208, 115, 152, 224, 182], [208, 115, 152, 224, 183], [208, 115, 152, 224, 184], [208, 115, 152, 224, 186], [208, 115, 152, 224, 187], [208, 115, 152, 224, 188], [208, 115, 152, 224, 189], [208, 115, 152, 224, 190], [208, 115, 152, 224, 191], [208, 115, 152, 224, 192], [208, 115, 152, 224, 193], [208, 115, 152, 224, 194], [208, 115, 152, 224, 195], [208, 115, 152, 224, 197], [208, 115, 152, 224, 198], [208, 115, 152, 224, 199], [208, 115, 152, 224, 200], [208, 115, 152, 224, 201], [208, 115, 152, 224, 202], [208, 115, 152, 224, 203], [208, 115, 152, 224, 204], [208, 115, 152, 224, 205], [208, 115, 152, 224, 206], [208, 115, 152, 224, 2], [208, 115, 152, 224, 3], [208, 115, 152, 224, 4], [208, 115, 152, 224, 5], [208, 115, 152, 224, 6], [208, 115, 152, 224, 7]], [], (some [.scotland]), .whole⟩, ⟨2010, 7, 1, by decide +kernel⟩),
  -- ssi/2010/230/article/2/c
  (⟨[[208, 115, 152, 224, 36, 141]], [], (some [.scotland]), .whole⟩, ⟨2010, 7, 1, by decide +kernel⟩),
  -- ssi/2010/230/article/2/d
  (⟨[[208, 115, 152, 224, 37]], [], (some [.scotland]), .whole⟩, ⟨2010, 7, 1, by decide +kernel⟩),
  -- ssi/2010/230/article/2/e
  (⟨[[208, 115, 152, 224, 39], [208, 115, 152, 224, 40], [208, 115, 152, 224, 41], [208, 115, 152, 224, 42], [208, 115, 152, 224, 43], [208, 115, 152, 224, 44], [208, 115, 152, 224, 46], [208, 115, 152, 224, 47], [208, 115, 152, 224, 48], [208, 115, 152, 224, 49], [208, 115, 152, 224, 50], [208, 115, 152, 224, 51], [208, 115, 152, 224, 52], [208, 115, 152, 224, 53], [208, 115, 152, 224, 54], [208, 115, 152, 224, 55]], [], (some [.scotland]), .whole⟩, ⟨2010, 7, 1, by decide +kernel⟩),
  -- ssi/2010/230/article/2/f
  (⟨[[208, 115, 152, 224, 58], [208, 115, 152, 224, 59], [208, 115, 152, 224, 60], [208, 115, 152, 224, 61], [208, 115, 152, 224, 62], [208, 115, 152, 224, 63]], [], (some [.scotland]), .whole⟩, ⟨2010, 7, 1, by decide +kernel⟩),
  -- ssi/2010/230/article/2/g
  (⟨[[208, 115, 152, 224, 70], [208, 115, 152, 224, 71], [208, 115, 152, 224, 72]], [], (some [.scotland]), .whole⟩, ⟨2010, 7, 1, by decide +kernel⟩),
  -- ssi/2010/230/article/2/h
  (⟨[[208, 115, 152, 224, 75]], [], (some [.scotland]), .qualified⟩, ⟨2010, 7, 1, by decide +kernel⟩),
  -- ssi/2010/230/article/2/h
  (⟨[[208, 115, 152, 223, 141, 221, 152], [208, 115, 152, 223, 141, 221, 163], [208, 115, 152, 223, 141, 221, 174], [208, 115, 152, 223, 141, 221, 185], [208, 115, 152, 223, 141, 221, 196]], [], (some [.scotland]), .whole⟩, ⟨2010, 7, 1, by decide +kernel⟩),
  -- ssi/2010/230/article/3/a
  (⟨[[208, 115, 152, 224, 13], [208, 115, 152, 224, 14], [208, 115, 152, 224, 15]], [], (some [.scotland]), .whole⟩, ⟨2010, 9, 1, by decide +kernel⟩),
  -- ssi/2010/230/article/3/b
  (⟨[[208, 115, 152, 224, 17], [208, 115, 152, 224, 18], [208, 115, 152, 224, 19]], [], (some [.scotland]), .whole⟩, ⟨2010, 9, 1, by decide +kernel⟩),
  -- ssi/2010/230/article/3/c
  (⟨[[208, 115, 152, 224, 24]], [], (some [.scotland]), .whole⟩, ⟨2010, 9, 1, by decide +kernel⟩),
  -- ssi/2010/230/article/3/d
  (⟨[[208, 115, 152, 224, 26], [208, 115, 152, 224, 27], [208, 115, 152, 224, 28], [208, 115, 152, 224, 29]], [], (some [.scotland]), .whole⟩, ⟨2010, 9, 1, by decide +kernel⟩),
  -- ssi/2010/230/article/3/e
  (⟨[[208, 115, 152, 224, 32, 141]], [], (some [.scotland]), .whole⟩, ⟨2010, 9, 1, by decide +kernel⟩),
  -- ssi/2010/230/article/4/a
  (⟨[[208, 115, 152, 224, 9], [208, 115, 152, 224, 10], [208, 115, 152, 224, 11]], [], (some [.scotland]), .whole⟩, ⟨2011, 1, 31, by decide +kernel⟩),
  -- ssi/2010/230/article/4/b
  (⟨[[208, 115, 152, 224, 16]], [], (some [.scotland]), .whole⟩, ⟨2011, 1, 31, by decide +kernel⟩),
  -- ssi/2010/230/article/4/c
  (⟨[[208, 115, 152, 224, 20], [208, 115, 152, 224, 21], [208, 115, 152, 224, 22]], [], (some [.scotland]), .whole⟩, ⟨2011, 1, 31, by decide +kernel⟩),
  -- ssi/2010/230/article/4/d
  (⟨[[208, 115, 152, 224, 25]], [], (some [.scotland]), .whole⟩, ⟨2011, 1, 31, by decide +kernel⟩),
  -- ssi/2010/230/article/4/e
  (⟨[[208, 115, 152, 224, 30], [208, 115, 152, 224, 31]], [], (some [.scotland]), .whole⟩, ⟨2011, 1, 31, by decide +kernel⟩),
  -- ssi/2010/230/article/4/f
  (⟨[[208, 115, 152, 224, 32, 0], [208, 115, 152, 224, 32, 111], [208, 115, 152, 224, 32, 130]], [], (some [.scotland]), .whole⟩, ⟨2011, 1, 31, by decide +kernel⟩),
  -- ssi/2010/230/article/4/g
  (⟨[[208, 115, 152, 224, 33], [208, 115, 152, 224, 35]], [], (some [.scotland]), .whole⟩, ⟨2011, 1, 31, by decide +kernel⟩),
  -- ssi/2011/58/article/2/a
  (⟨[[208, 115, 152, 224, 65], [208, 115, 152, 224, 66], [208, 115, 152, 224, 68], [208, 115, 152, 224, 69]], [], (some [.scotland]), .whole⟩, ⟨2011, 2, 24, by decide +kernel⟩),
  -- ssi/2011/58/article/2/b
  (⟨[[208, 115, 152, 224, 75]], [], (some [.scotland]), .qualified⟩, ⟨2011, 2, 24, by decide +kernel⟩),
  -- ssi/2011/58/article/2/b
  (⟨[[208, 115, 152, 223, 141, 221, 1], [208, 115, 152, 223, 141, 221, 12], [208, 115, 152, 223, 141, 221, 23], [208, 115, 152, 223, 141, 221, 34]], [], (some [.scotland]), .whole⟩, ⟨2011, 2, 24, by decide +kernel⟩),
  -- ssi/2011/58/article/3/a
  (⟨[[208, 115, 152, 224, 112], [208, 115, 152, 224, 121], [208, 115, 152, 224, 122], [208, 115, 152, 224, 123], [208, 115, 152, 224, 124], [208, 115, 152, 224, 125], [208, 115, 152, 224, 126], [208, 115, 152, 224, 127], [208, 115, 152, 224, 128], [208, 115, 152, 224, 129], [208, 115, 152, 224, 131], [208, 115, 152, 224, 132], [208, 115, 152, 224, 133], [208, 115, 152, 224, 134], [208, 115, 152, 224, 135], [208, 115, 152, 224, 136], [208, 115, 152, 224, 137], [208, 115, 152, 224, 138], [208, 115, 152, 224, 139], [208, 115, 152, 224, 140], [208, 115, 152, 224, 142], [208, 115, 152, 224, 143], [208, 115, 152, 224, 144], [208, 115, 152, 224, 145], [208, 115, 152, 224, 146], [208, 115, 152, 224, 147], [208, 115, 152, 224, 148], [208, 115, 152, 224, 149], [208, 115, 152, 224, 150], [208, 115, 152, 224, 151], [208, 115, 152, 224, 153], [208, 115, 152, 224, 154], [208, 115, 152, 224, 155], [208, 115, 152, 224, 156], [208, 115, 152, 224, 157], [208, 115, 152, 224, 158], [208, 115, 152, 224, 159], [208, 115, 152, 224, 160], [208, 115, 152, 224, 161], [208, 115, 152, 224, 162], [208, 115, 152, 224, 164], [208, 115, 152, 224, 165], [208, 115, 152, 224, 166], [208, 115, 152, 224, 167]], [], (some [.scotland]), .whole⟩, ⟨2011, 4, 6, by decide +kernel⟩),
  -- ssi/2011/58/article/3/b
  (⟨[[208, 115, 152, 224, 36, 0], [208, 115, 152, 224, 36, 111], [208, 115, 152, 224, 36, 130]], [], (some [.scotland]), .whole⟩, ⟨2011, 4, 6, by decide +kernel⟩),
  -- ssi/2011/58/article/3/c
  (⟨[[208, 115, 152, 224, 57]], [], (some [.scotland]), .whole⟩, ⟨2011, 4, 6, by decide +kernel⟩),
  -- ssi/2011/58/article/3/d
  (⟨[[208, 115, 152, 224, 75]], [], (some [.scotland]), .qualified⟩, ⟨2011, 4, 6, by decide +kernel⟩),
  -- ssi/2011/58/article/3/d
  (⟨[[208, 115, 152, 223, 141, 221, 0], [208, 115, 152, 223, 141, 221, 111], [208, 115, 152, 223, 141, 221, 130]], [], (some [.scotland]), .whole⟩, ⟨2011, 4, 6, by decide +kernel⟩),
  -- ssi/2013/276/article/2
  (⟨[[208, 115, 152, 224, 75]], [], (some [.scotland]), .qualified⟩, ⟨2013, 11, 1, by decide +kernel⟩),
  -- ssi/2013/276/article/2
  (⟨[[208, 115, 152, 223, 141, 221, 141]], [], (some [.scotland]), .whole⟩, ⟨2013, 11, 1, by decide +kernel⟩),
]

private def cases3_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 152, 223, 141], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 223, 141, 221, 0], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 223, 141, 221, 1], .scotland, (.wholeStarted ⟨2011, 2, 24, by decide +kernel⟩)),
  ([208, 115, 152, 223, 141, 221, 12], .scotland, (.wholeStarted ⟨2011, 2, 24, by decide +kernel⟩)),
  ([208, 115, 152, 223, 141, 221, 23], .scotland, (.wholeStarted ⟨2011, 2, 24, by decide +kernel⟩)),
  ([208, 115, 152, 223, 141, 221, 34], .scotland, (.wholeStarted ⟨2011, 2, 24, by decide +kernel⟩)),
  ([208, 115, 152, 223, 141, 221, 111], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 223, 141, 221, 130], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 223, 141, 221, 141], .scotland, (.wholeStarted ⟨2013, 11, 1, by decide +kernel⟩)),
  ([208, 115, 152, 223, 141, 221, 152], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 223, 141, 221, 163], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 223, 141, 221, 174], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 223, 141, 221, 185], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 223, 141, 221, 196], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 224, 1], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
]
example : cases3_0.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 152, 224, 2], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 3], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 4], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 5], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 6], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 7], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 8], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 224, 9], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 152, 224, 10], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 152, 224, 11], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 152, 224, 12], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 13], .scotland, (.wholeStarted ⟨2010, 9, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 14], .scotland, (.wholeStarted ⟨2010, 9, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 15], .scotland, (.wholeStarted ⟨2010, 9, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 16], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 152, 224, 17], .scotland, (.wholeStarted ⟨2010, 9, 1, by decide +kernel⟩)),
]
example : cases3_16.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 152, 224, 18], .scotland, (.wholeStarted ⟨2010, 9, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 19], .scotland, (.wholeStarted ⟨2010, 9, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 20], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 152, 224, 21], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 152, 224, 22], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 152, 224, 23], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 24], .scotland, (.wholeStarted ⟨2010, 9, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 25], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 152, 224, 26], .scotland, (.wholeStarted ⟨2010, 9, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 27], .scotland, (.wholeStarted ⟨2010, 9, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 28], .scotland, (.wholeStarted ⟨2010, 9, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 29], .scotland, (.wholeStarted ⟨2010, 9, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 30], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 152, 224, 31], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 152, 224, 32], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 224, 32, 0], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
]
example : cases3_32.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_48 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 152, 224, 32, 111], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 152, 224, 32, 130], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 152, 224, 32, 141], .scotland, (.wholeStarted ⟨2010, 9, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 33], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 152, 224, 34], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 35], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 152, 224, 36], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 224, 36, 0], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 36, 111], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 36, 130], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 36, 141], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 37], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 38], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 224, 39], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 40], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 41], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
]
example : cases3_48.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_64 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 152, 224, 42], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 43], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 44], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 45], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 46], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 47], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 48], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 49], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 50], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 51], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 52], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 53], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 54], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 55], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 56], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 57], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
]
example : cases3_64.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_80 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 152, 224, 58], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 59], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 60], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 61], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 62], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 63], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 64], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 224, 65], .scotland, (.wholeStarted ⟨2011, 2, 24, by decide +kernel⟩)),
  ([208, 115, 152, 224, 66], .scotland, (.wholeStarted ⟨2011, 2, 24, by decide +kernel⟩)),
  ([208, 115, 152, 224, 67], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 68], .scotland, (.wholeStarted ⟨2011, 2, 24, by decide +kernel⟩)),
  ([208, 115, 152, 224, 69], .scotland, (.wholeStarted ⟨2011, 2, 24, by decide +kernel⟩)),
  ([208, 115, 152, 224, 70], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 71], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 72], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 73], .scotland, .noWholeAuthorityLocated),
]
example : cases3_80.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_96 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 152, 224, 74], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 224, 75], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 224, 76], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 224, 78], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 89], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 100], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 224, 111], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 224, 112], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 121], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 122], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 123], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 124], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 125], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 126], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 127], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 128], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
]
example : cases3_96.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_112 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 152, 224, 129], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 130], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 131], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 132], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 133], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 134], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 135], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 136], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 137], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 138], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 139], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 140], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 141], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 142], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 143], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 144], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
]
example : cases3_112.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_128 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 152, 224, 145], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 146], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 147], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 148], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 149], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 150], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 151], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 152], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 153], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 154], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 155], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 156], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 157], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 158], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 159], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 160], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
]
example : cases3_128.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_144 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 152, 224, 161], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 162], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 163], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 164], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 165], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 166], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 167], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 152, 224, 168], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 224, 169], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 224, 170], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 224, 171], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 172], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 173], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 174], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 175], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 176], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
]
example : cases3_144.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_160 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 152, 224, 177], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 178], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 179], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 180], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 181], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 182], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 183], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 184], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 185], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 186], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 187], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 188], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 189], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 190], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 191], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 192], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
]
example : cases3_160.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_176 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 152, 224, 193], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 194], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 195], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 196], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 197], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 198], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 199], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 200], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 201], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 202], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 203], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 204], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 205], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 206], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 152, 224, 0], .england, .noWholeAuthorityLocated),
]
example : cases3_176.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

-- asp/2010/6
private def rules4 : List (IndexedScope × PlainDate) := [
  -- ssi/2010/314/article/3
  (⟨[[208, 115, 163, 224, 0], [208, 115, 163, 224, 111], [208, 115, 163, 224, 130], [208, 115, 163, 224, 141], [208, 115, 163, 224, 152], [208, 115, 163, 224, 163], [208, 115, 163, 224, 185]], [], (some [.scotland]), .whole⟩, ⟨2010, 9, 30, by decide +kernel⟩),
  -- ssi/2010/314/article/4
  (⟨[[208, 115, 163, 224, 174]], [], (some [.scotland]), .whole⟩, ⟨2010, 10, 3, by decide +kernel⟩),
  -- ssi/2010/314/article/5
  (⟨[[208, 115, 163, 224, 34]], [], (some [.scotland]), .whole⟩, ⟨2010, 9, 7, by decide +kernel⟩),
  -- ssi/2010/314/article/5
  (⟨[[208, 115, 163, 224, 196, 111], [208, 115, 163, 224, 12]], [], (some [.scotland]), .qualified⟩, ⟨2010, 9, 7, by decide +kernel⟩),
  -- ssi/2010/314/article/6
  (⟨[[208, 115, 163, 222, 111], [208, 115, 163, 224, 196], [208, 115, 163, 224, 1], [208, 115, 163, 224, 12], [208, 115, 163, 224, 23], [208, 115, 163, 224, 34]], [], (some [.scotland]), .remainder⟩, ⟨2010, 11, 15, by decide +kernel⟩),
]

private def cases4_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 163, 222, 111], .scotland, (.fullyStartedBy ⟨2010, 11, 15, by decide +kernel⟩)),
  ([208, 115, 163, 224, 0], .scotland, (.wholeStarted ⟨2010, 9, 30, by decide +kernel⟩)),
  ([208, 115, 163, 224, 1], .scotland, (.fullyStartedBy ⟨2010, 11, 15, by decide +kernel⟩)),
  ([208, 115, 163, 224, 12], .scotland, (.fullyStartedBy ⟨2010, 11, 15, by decide +kernel⟩)),
  ([208, 115, 163, 224, 23], .scotland, (.fullyStartedBy ⟨2010, 11, 15, by decide +kernel⟩)),
  ([208, 115, 163, 224, 34], .scotland, (.wholeStarted ⟨2010, 9, 7, by decide +kernel⟩)),
  ([208, 115, 163, 224, 45], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 163, 224, 56], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 163, 224, 67], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 163, 224, 78], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 163, 224, 111], .scotland, (.wholeStarted ⟨2010, 9, 30, by decide +kernel⟩)),
  ([208, 115, 163, 224, 130], .scotland, (.wholeStarted ⟨2010, 9, 30, by decide +kernel⟩)),
  ([208, 115, 163, 224, 141], .scotland, (.wholeStarted ⟨2010, 9, 30, by decide +kernel⟩)),
  ([208, 115, 163, 224, 152], .scotland, (.wholeStarted ⟨2010, 9, 30, by decide +kernel⟩)),
  ([208, 115, 163, 224, 163], .scotland, (.wholeStarted ⟨2010, 9, 30, by decide +kernel⟩)),
  ([208, 115, 163, 224, 174], .scotland, (.wholeStarted ⟨2010, 10, 3, by decide +kernel⟩)),
]
example : cases4_0.all (fun (p, t, v) => evaluate rules4 p t == v) = true := by decide +kernel

private def cases4_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 163, 224, 185], .scotland, (.wholeStarted ⟨2010, 9, 30, by decide +kernel⟩)),
  ([208, 115, 163, 224, 196], .scotland, (.fullyStartedBy ⟨2010, 11, 15, by decide +kernel⟩)),
  ([208, 115, 163, 224, 196, 111], .scotland, (.fullyStartedBy ⟨2010, 11, 15, by decide +kernel⟩)),
  ([208, 115, 163, 224, 0], .england, .noWholeAuthorityLocated),
]
example : cases4_16.all (fun (p, t, v) => evaluate rules4 p t == v) = true := by decide +kernel

-- asp/2010/8
private def rules5 : List (IndexedScope × PlainDate) := [
  -- ssi/2010/221/article/3/1
  (⟨[[208, 115, 185, 224, 137], [208, 115, 185, 224, 138], [208, 115, 185, 224, 139], [208, 115, 185, 224, 140], [208, 115, 185, 224, 142], [208, 115, 185, 224, 143], [208, 115, 185, 224, 144], [208, 115, 185, 224, 145], [208, 115, 185, 223, 196], [208, 115, 185, 223, 1]], [], (some [.scotland]), .whole⟩, ⟨2010, 7, 1, by decide +kernel⟩),
  -- ssi/2010/221/article/3/2
  (⟨[[208, 115, 185, 224, 0], [208, 115, 185, 224, 111], [208, 115, 185, 224, 141], [208, 115, 185, 224, 152], [208, 115, 185, 224, 163], [208, 115, 185, 224, 174], [208, 115, 185, 224, 185], [208, 115, 185, 224, 196], [208, 115, 185, 224, 1], [208, 115, 185, 224, 12], [208, 115, 185, 224, 23], [208, 115, 185, 224, 45], [208, 115, 185, 224, 56], [208, 115, 185, 224, 67], [208, 115, 185, 224, 78], [208, 115, 185, 224, 89], [208, 115, 185, 224, 100], [208, 115, 185, 224, 112], [208, 115, 185, 224, 121], [208, 115, 185, 224, 122], [208, 115, 185, 224, 123], [208, 115, 185, 224, 124], [208, 115, 185, 224, 125], [208, 115, 185, 224, 126], [208, 115, 185, 224, 127], [208, 115, 185, 224, 128], [208, 115, 185, 224, 129], [208, 115, 185, 224, 131], [208, 115, 185, 224, 9], [208, 115, 185, 224, 22], [208, 115, 185, 224, 24], [208, 115, 185, 224, 25], [208, 115, 185, 224, 26], [208, 115, 185, 224, 27], [208, 115, 185, 224, 28], [208, 115, 185, 224, 30], [208, 115, 185, 224, 31], [208, 115, 185, 224, 32], [208, 115, 185, 224, 33], [208, 115, 185, 223, 0], [208, 115, 185, 223, 152], [208, 115, 185, 223, 163], [208, 115, 185, 223, 174], [208, 115, 185, 223, 56]], [], (some [.scotland]), .whole⟩, ⟨2010, 8, 1, by decide +kernel⟩),
  -- ssi/2010/221/article/3/3
  (⟨[[208, 115, 185, 224, 146], [208, 115, 185, 224, 10], [208, 115, 185, 224, 13, 0], [208, 115, 185, 224, 14], [208, 115, 185, 223, 12, 221, 0], [208, 115, 185, 223, 12, 221, 111], [208, 115, 185, 223, 12, 221, 130], [208, 115, 185, 223, 12, 221, 141], [208, 115, 185, 223, 12, 221, 152], [208, 115, 185, 223, 12, 221, 163], [208, 115, 185, 223, 12, 221, 174], [208, 115, 185, 223, 12, 221, 185], [208, 115, 185, 223, 12, 221, 196], [208, 115, 185, 223, 12, 221, 1], [208, 115, 185, 223, 12, 221, 12], [208, 115, 185, 223, 12, 221, 23], [208, 115, 185, 223, 12, 221, 34], [208, 115, 185, 223, 12, 221, 45], [208, 115, 185, 223, 67], [208, 115, 185, 223, 89]], [], (some [.scotland]), .qualified⟩, ⟨2010, 8, 1, by decide +kernel⟩),
  -- ssi/2010/321/article/3/1
  (⟨[[208, 115, 185, 224, 132], [208, 115, 185, 224, 133], [208, 115, 185, 224, 134], [208, 115, 185, 224, 135], [208, 115, 185, 224, 136], [208, 115, 185, 224, 15], [208, 115, 185, 224, 16], [208, 115, 185, 224, 17], [208, 115, 185, 224, 21], [208, 115, 185, 223, 185], [208, 115, 185, 223, 34], [208, 115, 185, 223, 100], [208, 115, 185, 223, 112]], [], (some [.scotland]), .whole⟩, ⟨2010, 10, 1, by decide +kernel⟩),
  -- ssi/2010/321/article/3/2
  (⟨[[208, 115, 185, 224, 146], [208, 115, 185, 224, 147], [208, 115, 185, 224, 148], [208, 115, 185, 224, 149], [208, 115, 185, 224, 150], [208, 115, 185, 224, 151], [208, 115, 185, 224, 153], [208, 115, 185, 224, 154], [208, 115, 185, 224, 155], [208, 115, 185, 224, 156], [208, 115, 185, 224, 157], [208, 115, 185, 224, 158], [208, 115, 185, 224, 159], [208, 115, 185, 224, 160], [208, 115, 185, 224, 161], [208, 115, 185, 224, 162], [208, 115, 185, 224, 164], [208, 115, 185, 224, 165], [208, 115, 185, 224, 166], [208, 115, 185, 224, 167], [208, 115, 185, 224, 168], [208, 115, 185, 224, 169], [208, 115, 185, 224, 170], [208, 115, 185, 224, 171], [208, 115, 185, 224, 172], [208, 115, 185, 224, 173], [208, 115, 185, 224, 175], [208, 115, 185, 224, 176], [208, 115, 185, 224, 177], [208, 115, 185, 224, 178], [208, 115, 185, 224, 179], [208, 115, 185, 224, 180], [208, 115, 185, 224, 181], [208, 115, 185, 224, 182], [208, 115, 185, 224, 183], [208, 115, 185, 224, 184], [208, 115, 185, 224, 186], [208, 115, 185, 224, 187], [208, 115, 185, 224, 188], [208, 115, 185, 224, 189], [208, 115, 185, 224, 190], [208, 115, 185, 224, 191], [208, 115, 185, 224, 192], [208, 115, 185, 224, 193], [208, 115, 185, 224, 194], [208, 115, 185, 224, 195], [208, 115, 185, 224, 197], [208, 115, 185, 224, 198], [208, 115, 185, 224, 199], [208, 115, 185, 224, 200], [208, 115, 185, 224, 201], [208, 115, 185, 224, 202], [208, 115, 185, 224, 203], [208, 115, 185, 224, 204], [208, 115, 185, 224, 205], [208, 115, 185, 224, 206], [208, 115, 185, 224, 2], [208, 115, 185, 224, 3], [208, 115, 185, 224, 4], [208, 115, 185, 224, 6], [208, 115, 185, 224, 7], [208, 115, 185, 224, 8], [208, 115, 185, 224, 10], [208, 115, 185, 224, 13], [208, 115, 185, 224, 14], [208, 115, 185, 224, 18], [208, 115, 185, 224, 19], [208, 115, 185, 224, 20], [208, 115, 185, 224, 29], [208, 115, 185, 223, 12], [208, 115, 185, 223, 23], [208, 115, 185, 223, 45], [208, 115, 185, 223, 67], [208, 115, 185, 223, 78], [208, 115, 185, 223, 89]], [], (some [.scotland]), .qualified⟩, ⟨2010, 10, 1, by decide +kernel⟩),
  -- ssi/2011/122/article/2/1
  (⟨[[208, 115, 185, 224, 146], [208, 115, 185, 224, 147], [208, 115, 185, 224, 148], [208, 115, 185, 224, 149], [208, 115, 185, 224, 150], [208, 115, 185, 224, 151], [208, 115, 185, 224, 153], [208, 115, 185, 224, 154], [208, 115, 185, 224, 155], [208, 115, 185, 224, 156], [208, 115, 185, 224, 157], [208, 115, 185, 224, 158], [208, 115, 185, 224, 159], [208, 115, 185, 224, 160], [208, 115, 185, 224, 161], [208, 115, 185, 224, 162], [208, 115, 185, 224, 164], [208, 115, 185, 224, 165], [208, 115, 185, 224, 166], [208, 115, 185, 224, 167], [208, 115, 185, 224, 168], [208, 115, 185, 224, 169], [208, 115, 185, 224, 170], [208, 115, 185, 224, 171], [208, 115, 185, 224, 172], [208, 115, 185, 224, 173], [208, 115, 185, 224, 175], [208, 115, 185, 224, 176], [208, 115, 185, 224, 177], [208, 115, 185, 224, 178], [208, 115, 185, 224, 179], [208, 115, 185, 224, 180], [208, 115, 185, 224, 181], [208, 115, 185, 224, 182], [208, 115, 185, 224, 183], [208, 115, 185, 224, 184], [208, 115, 185, 224, 186], [208, 115, 185, 224, 187], [208, 115, 185, 224, 188], [208, 115, 185, 224, 189], [208, 115, 185, 224, 190], [208, 115, 185, 224, 191], [208, 115, 185, 224, 192], [208, 115, 185, 224, 193], [208, 115, 185, 224, 194], [208, 115, 185, 224, 195], [208, 115, 185, 224, 197], [208, 115, 185, 224, 198], [208, 115, 185, 224, 199], [208, 115, 185, 224, 200], [208, 115, 185, 224, 201], [208, 115, 185, 224, 202], [208, 115, 185, 224, 203], [208, 115, 185, 224, 204], [208, 115, 185, 224, 205], [208, 115, 185, 224, 206], [208, 115, 185, 224, 2], [208, 115, 185, 224, 3], [208, 115, 185, 224, 4], [208, 115, 185, 224, 6], [208, 115, 185, 224, 7], [208, 115, 185, 224, 8], [208, 115, 185, 224, 14], [208, 115, 185, 224, 18], [208, 115, 185, 224, 19], [208, 115, 185, 224, 20], [208, 115, 185, 223, 12], [208, 115, 185, 223, 23], [208, 115, 185, 223, 45], [208, 115, 185, 223, 67], [208, 115, 185, 223, 78], [208, 115, 185, 223, 89]], [[208, 115, 185, 223, 45, 221, 136, 207]], (some [.scotland]), .remainder⟩, ⟨2011, 4, 1, by decide +kernel⟩),
  -- ssi/2011/122/article/2/2
  (⟨[[208, 115, 185, 224, 10], [208, 115, 185, 224, 13]], [], (some [.scotland]), .qualified⟩, ⟨2011, 4, 1, by decide +kernel⟩),
  -- ssi/2011/278/article/2/a
  (⟨[[208, 115, 185, 224, 130]], [], (some [.scotland]), .whole⟩, ⟨2011, 8, 15, by decide +kernel⟩),
  -- ssi/2011/278/article/2/b
  (⟨[[208, 115, 185, 224, 35]], [], (some [.scotland]), .whole⟩, ⟨2011, 8, 15, by decide +kernel⟩),
  -- ssi/2011/278/article/2/c
  (⟨[[208, 115, 185, 224, 36]], [], (some [.scotland]), .whole⟩, ⟨2011, 8, 15, by decide +kernel⟩),
  -- ssi/2011/278/article/2/d
  (⟨[[208, 115, 185, 223, 111]], [], (some [.scotland]), .whole⟩, ⟨2011, 8, 15, by decide +kernel⟩),
  -- ssi/2011/278/article/2/e
  (⟨[[208, 115, 185, 223, 130]], [], (some [.scotland]), .whole⟩, ⟨2011, 8, 15, by decide +kernel⟩),
  -- ssi/2011/30/article/3/1
  (⟨[[208, 115, 185, 223, 141, 221, 111], [208, 115, 185, 223, 141, 221, 130], [208, 115, 185, 223, 141, 221, 185], [208, 115, 185, 223, 141, 221, 1], [208, 115, 185, 223, 141, 221, 12], [208, 115, 185, 223, 141, 221, 23], [208, 115, 185, 223, 141, 221, 34], [208, 115, 185, 223, 141, 221, 56], [208, 115, 185, 223, 141, 221, 112], [208, 115, 185, 223, 141, 221, 121], [208, 115, 185, 223, 141, 221, 122], [208, 115, 185, 223, 141, 221, 123], [208, 115, 185, 223, 141, 221, 124], [208, 115, 185, 223, 141, 221, 125], [208, 115, 185, 223, 141, 221, 126], [208, 115, 185, 223, 141, 221, 127], [208, 115, 185, 223, 141, 221, 128], [208, 115, 185, 223, 141, 221, 129], [208, 115, 185, 223, 141, 221, 131], [208, 115, 185, 223, 141, 221, 132], [208, 115, 185, 223, 141, 221, 133], [208, 115, 185, 223, 141, 221, 134]], [], (some [.scotland]), .whole⟩, ⟨2011, 1, 31, by decide +kernel⟩),
  -- ssi/2011/30/article/3/1
  (⟨[[208, 115, 185, 224, 34], [208, 115, 185, 223, 141, 221, 0], [208, 115, 185, 223, 141, 221, 196]], [], (some [.scotland]), .qualified⟩, ⟨2011, 1, 31, by decide +kernel⟩),
  -- ssi/2011/30/article/3/2
  (⟨[[208, 115, 185, 223, 141, 221, 141], [208, 115, 185, 223, 141, 221, 152], [208, 115, 185, 223, 141, 221, 163], [208, 115, 185, 223, 141, 221, 174], [208, 115, 185, 223, 141, 221, 45], [208, 115, 185, 223, 141, 221, 67], [208, 115, 185, 223, 141, 221, 78], [208, 115, 185, 223, 141, 221, 89], [208, 115, 185, 223, 141, 221, 100]], [], (some [.scotland]), .whole⟩, ⟨2011, 4, 1, by decide +kernel⟩),
  -- ssi/2011/30/article/3/2
  (⟨[[208, 115, 185, 224, 34], [208, 115, 185, 223, 141, 221, 0], [208, 115, 185, 223, 141, 221, 196]], [], (some [.scotland]), .qualified⟩, ⟨2011, 4, 1, by decide +kernel⟩),
  -- ssi/2012/218/article/2
  (⟨[[208, 115, 185, 224, 29]], [], (some [.scotland]), .remainder⟩, ⟨2012, 11, 1, by decide +kernel⟩),
  -- ssi/2016/22/article/2/1
  (⟨[[208, 115, 185, 224, 10], [208, 115, 185, 224, 13]], [], (some [.scotland]), .qualified⟩, ⟨2016, 4, 1, by decide +kernel⟩),
  -- ssi/2016/22/article/2/2
  (⟨[[208, 115, 185, 224, 10], [208, 115, 185, 224, 13]], [], (some [.scotland]), .qualified⟩, ⟨2017, 4, 1, by decide +kernel⟩),
  -- ssi/2024/131/article/2/1
  (⟨[[208, 115, 185, 224, 10], [208, 115, 185, 224, 13]], [], (some [.scotland]), .qualified⟩, ⟨2024, 6, 19, by decide +kernel⟩),
  -- ssi/2024/131/article/2/2
  (⟨[[208, 115, 185, 224, 10], [208, 115, 185, 224, 13]], [], (some [.scotland]), .qualified⟩, ⟨2025, 6, 19, by decide +kernel⟩),
]

private def cases5_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 185, 223, 0], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 1], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 12], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 12, 221, 0], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 12, 221, 1], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 12, 221, 12], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 12, 221, 23], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 12, 221, 34], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 12, 221, 45], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 12, 221, 111], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 12, 221, 130], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 12, 221, 141], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 12, 221, 152], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 12, 221, 163], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 12, 221, 174], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 12, 221, 185], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
]
example : cases5_0.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

private def cases5_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 185, 223, 12, 221, 196], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 23], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 34], .scotland, (.wholeStarted ⟨2010, 10, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 45], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 185, 223, 45, 221, 136], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 185, 223, 45, 221, 136, 207], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 185, 223, 45, 221, 136, 209], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 56], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 67], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 78], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 89], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 100], .scotland, (.wholeStarted ⟨2010, 10, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 111], .scotland, (.wholeStarted ⟨2011, 8, 15, by decide +kernel⟩)),
  ([208, 115, 185, 223, 112], .scotland, (.wholeStarted ⟨2010, 10, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 130], .scotland, (.wholeStarted ⟨2011, 8, 15, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 0], .scotland, .noWholeAuthorityLocated),
]
example : cases5_16.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

private def cases5_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 185, 223, 141, 221, 1], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 12], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 23], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 34], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 45], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 56], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 67], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 78], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 89], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 100], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 111], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 112], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 121], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 122], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 123], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 124], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
]
example : cases5_32.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

private def cases5_48 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 185, 223, 141, 221, 125], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 126], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 127], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 128], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 129], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 130], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 131], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 132], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 133], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 134], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 141], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 152], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 163], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 174], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 185], .scotland, (.wholeStarted ⟨2011, 1, 31, by decide +kernel⟩)),
  ([208, 115, 185, 223, 141, 221, 196], .scotland, .noWholeAuthorityLocated),
]
example : cases5_48.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

private def cases5_64 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 185, 223, 152], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 163], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 174], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 185], .scotland, (.wholeStarted ⟨2010, 10, 1, by decide +kernel⟩)),
  ([208, 115, 185, 223, 196], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 0], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 1], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 2], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 3], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 4], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 5], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 185, 224, 6], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 7], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 8], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 9], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 10], .scotland, .noWholeAuthorityLocated),
]
example : cases5_64.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

private def cases5_80 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 185, 224, 11], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 185, 224, 12], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 13], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 185, 224, 13, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 185, 224, 14], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 15], .scotland, (.wholeStarted ⟨2010, 10, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 16], .scotland, (.wholeStarted ⟨2010, 10, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 17], .scotland, (.wholeStarted ⟨2010, 10, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 18], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 19], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 20], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 21], .scotland, (.wholeStarted ⟨2010, 10, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 22], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 23], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 24], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 25], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
]
example : cases5_80.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

private def cases5_96 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 185, 224, 26], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 27], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 28], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 29], .scotland, (.fullyStartedBy ⟨2012, 11, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 30], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 31], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 32], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 33], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 34], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 185, 224, 35], .scotland, (.wholeStarted ⟨2011, 8, 15, by decide +kernel⟩)),
  ([208, 115, 185, 224, 36], .scotland, (.wholeStarted ⟨2011, 8, 15, by decide +kernel⟩)),
  ([208, 115, 185, 224, 37], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 185, 224, 38], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 185, 224, 39], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 185, 224, 45], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 56], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
]
example : cases5_96.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

private def cases5_112 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 185, 224, 67], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 78], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 89], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 100], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 111], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 112], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 121], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 122], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 123], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 124], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 125], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 126], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 127], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 128], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 129], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 130], .scotland, (.wholeStarted ⟨2011, 8, 15, by decide +kernel⟩)),
]
example : cases5_112.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

private def cases5_128 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 185, 224, 131], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 132], .scotland, (.wholeStarted ⟨2010, 10, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 133], .scotland, (.wholeStarted ⟨2010, 10, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 134], .scotland, (.wholeStarted ⟨2010, 10, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 135], .scotland, (.wholeStarted ⟨2010, 10, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 136], .scotland, (.wholeStarted ⟨2010, 10, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 137], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 138], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 139], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 140], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 141], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 142], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 143], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 144], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 145], .scotland, (.wholeStarted ⟨2010, 7, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 146], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
]
example : cases5_128.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

private def cases5_144 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 185, 224, 147], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 148], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 149], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 150], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 151], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 152], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 153], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 154], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 155], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 156], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 157], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 158], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 159], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 160], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 161], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 162], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
]
example : cases5_144.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

private def cases5_160 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 185, 224, 163], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 164], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 165], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 166], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 167], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 168], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 169], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 170], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 171], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 172], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 173], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 174], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 175], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 176], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 177], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 178], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
]
example : cases5_160.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

private def cases5_176 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 185, 224, 179], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 180], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 181], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 182], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 183], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 184], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 185], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 186], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 187], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 188], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 189], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 190], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 191], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 192], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 193], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 194], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
]
example : cases5_176.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

private def cases5_192 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 185, 224, 195], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 196], .scotland, (.wholeStarted ⟨2010, 8, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 197], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 198], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 199], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 200], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 201], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 202], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 203], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 204], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 205], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 206], .scotland, (.fullyStartedBy ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 185, 224, 0], .england, .noWholeAuthorityLocated),
]
example : cases5_192.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

-- asp/2010/10
private def rules6 : List (IndexedScope × PlainDate) := [
  -- ssi/2011/17/article/4/a
  (⟨[[208, 115, 1, 224, 127, 0], [208, 115, 1, 224, 127, 111, 207], [208, 115, 1, 224, 127, 130]], [], (some [.scotland]), .qualified⟩, ⟨2011, 1, 26, by decide +kernel⟩),
  -- ssi/2011/17/article/4/b
  (⟨[[208, 115, 1, 224, 128], [208, 115, 1, 224, 129], [208, 115, 1, 224, 131], [208, 115, 1, 224, 132], [208, 115, 1, 224, 133]], [], (some [.scotland]), .qualified⟩, ⟨2011, 1, 26, by decide +kernel⟩),
  -- ssi/2011/17/article/4/c
  (⟨[[208, 115, 1, 224, 138]], [], (some [.scotland]), .qualified⟩, ⟨2011, 1, 26, by decide +kernel⟩),
  -- ssi/2011/17/article/3/a
  (⟨[[208, 115, 1, 222, 111], [208, 115, 1, 224, 127], [208, 115, 1, 224, 128], [208, 115, 1, 224, 129], [208, 115, 1, 224, 131], [208, 115, 1, 224, 132], [208, 115, 1, 224, 133], [208, 115, 1, 224, 134], [208, 115, 1, 224, 135], [208, 115, 1, 224, 136], [208, 115, 1, 224, 137], [208, 115, 1, 224, 138], [208, 115, 1, 223, 111]], [], (some [.scotland]), .remainder⟩, ⟨2011, 4, 6, by decide +kernel⟩),
  -- ssi/2011/17/article/3/a
  (⟨[[208, 115, 1, 224, 127, 111, 209], [208, 115, 1, 224, 127, 111, 210], [208, 115, 1, 224, 127, 111, 211], [208, 115, 1, 224, 127, 111, 212], [208, 115, 1, 224, 127, 111, 213], [208, 115, 1, 224, 127, 141], [208, 115, 1, 224, 127, 152], [208, 115, 1, 224, 127, 163], [208, 115, 1, 224, 134], [208, 115, 1, 224, 135], [208, 115, 1, 224, 136], [208, 115, 1, 224, 137], [208, 115, 1, 223, 130], [208, 115, 1, 223, 141]], [], (some [.scotland]), .whole⟩, ⟨2011, 4, 6, by decide +kernel⟩),
  -- ssi/2011/17/article/3/b
  (⟨[[208, 115, 1, 222, 141], [208, 115, 1, 224, 150], [208, 115, 1, 224, 151], [208, 115, 1, 224, 153], [208, 115, 1, 224, 154], [208, 115, 1, 224, 155], [208, 115, 1, 224, 156]], [], (some [.scotland]), .whole⟩, ⟨2011, 4, 6, by decide +kernel⟩),
  -- ssi/2011/17/article/3/c
  (⟨[[208, 115, 1, 222, 152], [208, 115, 1, 224, 157]], [], (some [.scotland]), .whole⟩, ⟨2011, 4, 6, by decide +kernel⟩),
  -- ssi/2011/17/article/3/d
  (⟨[[208, 115, 1, 224, 158, 130]], [], (some [.scotland]), .whole⟩, ⟨2011, 4, 6, by decide +kernel⟩),
]

private def cases6_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 1, 222, 111], .scotland, (.fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 222, 141], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 222, 152], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 223, 111], .scotland, (.fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 223, 130], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 223, 141], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 1], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 12], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 23], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 34], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 45], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 56], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 67], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 78], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 89], .scotland, .noWholeAuthorityLocated),
]
example : cases6_0.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 1, 224, 100], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 111], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 112], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 121], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 122], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 123], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 124], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 125], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 126], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 127], .scotland, (.fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 127, 0], .scotland, (.fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 127, 111], .scotland, (.fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 127, 111, 207], .scotland, (.fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 127, 111, 209], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 127, 111, 210], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 127, 111, 211], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
]
example : cases6_16.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 1, 224, 127, 111, 212], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 127, 111, 213], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 127, 130], .scotland, (.fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 127, 141], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 127, 152], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 127, 163], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 128], .scotland, (.fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 129], .scotland, (.fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 130], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 131], .scotland, (.fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 132], .scotland, (.fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 133], .scotland, (.fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 134], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 135], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 136], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 137], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
]
example : cases6_32.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_48 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 1, 224, 138], .scotland, (.fullyStartedBy ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 139], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 140], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 141], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 142], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 143], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 144], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 145], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 146], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 147], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 148], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 149], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 150], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 151], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 152], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 153], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
]
example : cases6_48.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_64 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 1, 224, 154], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 155], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 156], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 157], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 158], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 158, 130], .scotland, (.wholeStarted ⟨2011, 4, 6, by decide +kernel⟩)),
  ([208, 115, 1, 224, 159], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 160], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 161], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 163], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 174], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 185], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 196], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 224, 0], .england, .noWholeAuthorityLocated),
]
example : cases6_64.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

-- asp/2010/13
private def rules7 : List (IndexedScope × PlainDate) := [
  -- ssi/2010/297/article/2
  (⟨[[208, 115, 34, 224, 87, 130, 212]], [], (some [.scotland]), .qualified⟩, ⟨2010, 8, 16, by decide +kernel⟩),
  -- ssi/2010/339/article/2
  (⟨[[208, 115, 34, 224, 139], [208, 115, 34, 224, 204]], [], (some [.scotland]), .whole⟩, ⟨2010, 10, 6, by decide +kernel⟩),
  -- ssi/2010/344/article/2/b/i
  (⟨[[208, 115, 34, 224, 10, 0]], [], (some [.scotland]), .qualified⟩, ⟨2010, 10, 12, by decide +kernel⟩),
  -- ssi/2010/344/article/2/b/ii
  (⟨[[208, 115, 34, 224, 10, 141]], [], (some [.scotland]), .whole⟩, ⟨2010, 10, 12, by decide +kernel⟩),
  -- ssi/2010/357/article/2/b
  (⟨[[208, 115, 34, 224, 145], [208, 115, 34, 224, 146], [208, 115, 34, 224, 167]], [], (some [.scotland]), .whole⟩, ⟨2010, 12, 1, by decide +kernel⟩),
  -- ssi/2010/385/article/2
  (⟨[[208, 115, 34, 224, 189]], [], (some [.scotland]), .whole⟩, ⟨2010, 11, 5, by decide +kernel⟩),
  -- ssi/2010/413/article/2/1
  (⟨[[208, 115, 34, 224, 128], [208, 115, 34, 224, 131], [208, 115, 34, 224, 132], [208, 115, 34, 224, 135], [208, 115, 34, 224, 140], [208, 115, 34, 224, 142], [208, 115, 34, 224, 143], [208, 115, 34, 224, 159], [208, 115, 34, 224, 162], [208, 115, 34, 224, 164], [208, 115, 34, 224, 168], [208, 115, 34, 224, 176], [208, 115, 34, 224, 200], [208, 115, 34, 224, 206], [208, 115, 34, 224, 3], [208, 115, 34, 224, 6], [208, 115, 34, 224, 7], [208, 115, 34, 224, 14], [208, 115, 34, 224, 15], [208, 115, 34, 224, 16], [208, 115, 34, 224, 17], [208, 115, 34, 224, 82], [208, 115, 34, 224, 94, 0], [208, 115, 34, 224, 94, 130, 207, 216], [208, 115, 34, 224, 94, 130, 209], [208, 115, 34, 224, 95], [208, 115, 34, 224, 98, 0], [208, 115, 34, 224, 104], [208, 115, 34, 224, 106, 0], [208, 115, 34, 224, 109], [208, 115, 34, 224, 110], [208, 115, 34, 223, 163, 221, 0], [208, 115, 34, 223, 163, 221, 130], [208, 115, 34, 223, 163, 221, 141], [208, 115, 34, 223, 163, 221, 163, 0], [208, 115, 34, 223, 163, 221, 163, 111], [208, 115, 34, 223, 163, 221, 67], [208, 115, 34, 223, 174, 221, 141], [208, 115, 34, 223, 174, 221, 152], [208, 115, 34, 223, 174, 221, 34], [208, 115, 34, 223, 174, 221, 151], [208, 115, 34, 223, 174, 221, 192]], [], (some [.scotland]), .whole⟩, ⟨2010, 12, 13, by decide +kernel⟩),
  -- ssi/2010/413/article/2/2
  (⟨[[208, 115, 34, 224, 67], [208, 115, 34, 224, 123], [208, 115, 34, 224, 125], [208, 115, 34, 224, 126], [208, 115, 34, 224, 129], [208, 115, 34, 224, 138], [208, 115, 34, 224, 147], [208, 115, 34, 224, 186], [208, 115, 34, 224, 90], [208, 115, 34, 224, 91], [208, 115, 34, 224, 93], [208, 115, 34, 224, 94, 111], [208, 115, 34, 224, 94, 130, 207, 217], [208, 115, 34, 224, 97], [208, 115, 34, 224, 98, 130], [208, 115, 34, 224, 103], [208, 115, 34, 224, 105], [208, 115, 34, 224, 106, 111], [208, 115, 34, 224, 106, 130], [208, 115, 34, 224, 107], [208, 115, 34, 223, 163, 221, 152], [208, 115, 34, 223, 163, 221, 163, 130], [208, 115, 34, 223, 163, 221, 174], [208, 115, 34, 223, 163, 221, 185], [208, 115, 34, 223, 163, 221, 12], [208, 115, 34, 223, 163, 221, 23], [208, 115, 34, 223, 163, 221, 34], [208, 115, 34, 223, 163, 221, 45], [208, 115, 34, 223, 163, 221, 56], [208, 115, 34, 223, 163, 221, 89]], [], (some [.scotland]), .qualified⟩, ⟨2010, 12, 13, by decide +kernel⟩),
  -- ssi/2010/413/article/2/2
  (⟨[[208, 115, 34, 223, 141]], [[208, 115, 34, 223, 141, 221, 23]], (some [.scotland]), .qualified⟩, ⟨2010, 12, 13, by decide +kernel⟩),
  -- ssi/2010/413/article/2/1
  (⟨[[208, 115, 34, 224, 201], [208, 115, 34, 224, 202], [208, 115, 34, 224, 203], [208, 115, 34, 223, 174, 221, 150]], [], (some [.scotland]), .whole⟩, ⟨2011, 1, 10, by decide +kernel⟩),
  -- ssi/2010/413/article/2/2
  (⟨[[208, 115, 34, 224, 45], [208, 115, 34, 224, 78], [208, 115, 34, 224, 112], [208, 115, 34, 224, 121], [208, 115, 34, 223, 111]], [[208, 115, 34, 223, 111, 221, 139]], (some [.scotland]), .qualified⟩, ⟨2011, 2, 1, by decide +kernel⟩),
  -- ssi/2010/413/article/2/2
  (⟨[[208, 115, 34, 224, 87], [208, 115, 34, 224, 92]], [], (some [.scotland]), .qualified⟩, ⟨2011, 2, 28, by decide +kernel⟩),
  -- ssi/2010/413/article/2/2
  (⟨[[208, 115, 34, 224, 45, 0]], [], (some [.scotland]), .qualified⟩, ⟨2011, 4, 1, by decide +kernel⟩),
  -- ssi/2011/157/article/2/b
  (⟨[[208, 115, 34, 224, 10]], [], (some [.scotland]), .remainder⟩, ⟨2011, 2, 28, by decide +kernel⟩),
  -- ssi/2011/178/article/2/1
  (⟨[[208, 115, 34, 224, 100], [208, 115, 34, 224, 127], [208, 115, 34, 224, 133], [208, 115, 34, 224, 134], [208, 115, 34, 224, 136, 141], [208, 115, 34, 224, 137, 111], [208, 115, 34, 224, 137, 130], [208, 115, 34, 224, 144, 111], [208, 115, 34, 224, 144, 130], [208, 115, 34, 224, 149], [208, 115, 34, 224, 151], [208, 115, 34, 224, 154], [208, 115, 34, 224, 155], [208, 115, 34, 224, 165], [208, 115, 34, 224, 177], [208, 115, 34, 224, 180], [208, 115, 34, 224, 190], [208, 115, 34, 224, 195], [208, 115, 34, 224, 197], [208, 115, 34, 224, 8], [208, 115, 34, 224, 9], [208, 115, 34, 224, 117], [208, 115, 34, 224, 124, 0], [208, 115, 34, 224, 124, 111], [208, 115, 34, 224, 124, 130], [208, 115, 34, 224, 4, 130], [208, 115, 34, 224, 4, 141], [208, 115, 34, 224, 4, 152], [208, 115, 34, 224, 4, 163], [208, 115, 34, 223, 152], [208, 115, 34, 223, 174, 221, 0], [208, 115, 34, 223, 174, 221, 111], [208, 115, 34, 223, 174, 221, 130], [208, 115, 34, 223, 174, 221, 163], [208, 115, 34, 223, 174, 221, 12], [208, 115, 34, 223, 174, 221, 23], [208, 115, 34, 223, 174, 221, 45], [208, 115, 34, 223, 174, 221, 56], [208, 115, 34, 223, 174, 221, 78], [208, 115, 34, 223, 174, 221, 89], [208, 115, 34, 223, 174, 221, 100], [208, 115, 34, 223, 174, 221, 112], [208, 115, 34, 223, 174, 221, 121], [208, 115, 34, 223, 174, 221, 122], [208, 115, 34, 223, 174, 221, 123], [208, 115, 34, 223, 174, 221, 125], [208, 115, 34, 223, 174, 221, 127], [208, 115, 34, 223, 174, 221, 128], [208, 115, 34, 223, 174, 221, 129], [208, 115, 34, 223, 174, 221, 131], [208, 115, 34, 223, 174, 221, 132], [208, 115, 34, 223, 174, 221, 135], [208, 115, 34, 223, 174, 221, 136], [208, 115, 34, 223, 174, 221, 137], [208, 115, 34, 223, 174, 221, 146], [208, 115, 34, 223, 174, 221, 147], [208, 115, 34, 223, 174, 221, 149], [208, 115, 34, 223, 174, 221, 153], [208, 115, 34, 223, 174, 221, 154], [208, 115, 34, 223, 174, 221, 155], [208, 115, 34, 223, 174, 221, 156], [208, 115, 34, 223, 174, 221, 157], [208, 115, 34, 223, 174, 221, 158], [208, 115, 34, 223, 174, 221, 159], [208, 115, 34, 223, 174, 221, 162], [208, 115, 34, 223, 174, 221, 164], [208, 115, 34, 223, 174, 221, 165], [208, 115, 34, 223, 174, 221, 167], [208, 115, 34, 223, 174, 221, 168], [208, 115, 34, 223, 174, 221, 169], [208, 115, 34, 223, 174, 221, 171], [208, 115, 34, 223, 174, 221, 172], [208, 115, 34, 223, 174, 221, 173], [208, 115, 34, 223, 174, 221, 177], [208, 115, 34, 223, 174, 221, 179], [208, 115, 34, 223, 174, 221, 182], [208, 115, 34, 223, 174, 221, 183], [208, 115, 34, 223, 174, 221, 184], [208, 115, 34, 223, 174, 221, 186], [208, 115, 34, 223, 174, 221, 187], [208, 115, 34, 223, 174, 221, 188], [208, 115, 34, 223, 174, 221, 189]], [], (some [.scotland]), .whole⟩, ⟨2011, 3, 28, by decide +kernel⟩),
  -- ssi/2011/178/article/2/2
  (⟨[[208, 115, 34, 224, 56], [208, 115, 34, 224, 122], [208, 115, 34, 224, 124, 141], [208, 115, 34, 224, 124, 152], [208, 115, 34, 224, 136, 0], [208, 115, 34, 224, 136, 111], [208, 115, 34, 224, 136, 130], [208, 115, 34, 224, 137, 0], [208, 115, 34, 224, 137, 141], [208, 115, 34, 224, 144, 0], [208, 115, 34, 224, 148], [208, 115, 34, 224, 150], [208, 115, 34, 224, 153], [208, 115, 34, 224, 156], [208, 115, 34, 224, 158], [208, 115, 34, 224, 160], [208, 115, 34, 224, 161], [208, 115, 34, 224, 166], [208, 115, 34, 224, 178], [208, 115, 34, 224, 179], [208, 115, 34, 224, 181], [208, 115, 34, 224, 182, 0], [208, 115, 34, 224, 182, 111, 207], [208, 115, 34, 224, 182, 130], [208, 115, 34, 224, 183], [208, 115, 34, 224, 184], [208, 115, 34, 224, 187], [208, 115, 34, 224, 192], [208, 115, 34, 224, 193], [208, 115, 34, 224, 194], [208, 115, 34, 224, 198], [208, 115, 34, 224, 4, 0], [208, 115, 34, 224, 4, 111], [208, 115, 34, 224, 18], [208, 115, 34, 224, 81, 141, 207], [208, 115, 34, 224, 81, 152], [208, 115, 34, 224, 81, 163], [208, 115, 34, 224, 84], [208, 115, 34, 224, 96], [208, 115, 34, 224, 98, 111], [208, 115, 34, 224, 102], [208, 115, 34, 224, 169], [208, 115, 34, 224, 170], [208, 115, 34, 224, 171], [208, 115, 34, 224, 172], [208, 115, 34, 224, 173], [208, 115, 34, 224, 175], [208, 115, 34, 224, 81, 0], [208, 115, 34, 224, 81, 111], [208, 115, 34, 224, 81, 130], [208, 115, 34, 223, 174, 221, 124]], [], (some [.scotland]), .qualified⟩, ⟨2011, 3, 28, by decide +kernel⟩),
  -- ssi/2011/178/article/2/2
  (⟨[[208, 115, 34, 224, 186]], [], (some [.scotland]), .qualified⟩, ⟨2011, 4, 15, by decide +kernel⟩),
  -- ssi/2011/178/article/2/1
  (⟨[[208, 115, 34, 224, 19], [208, 115, 34, 224, 75], [208, 115, 34, 224, 57], [208, 115, 34, 224, 58], [208, 115, 34, 224, 59], [208, 115, 34, 224, 60], [208, 115, 34, 224, 61], [208, 115, 34, 224, 62], [208, 115, 34, 224, 63], [208, 115, 34, 224, 64], [208, 115, 34, 224, 65], [208, 115, 34, 224, 66], [208, 115, 34, 224, 68], [208, 115, 34, 224, 69], [208, 115, 34, 224, 70], [208, 115, 34, 224, 71], [208, 115, 34, 224, 72], [208, 115, 34, 224, 73]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 6, by decide +kernel⟩),
  -- ssi/2011/178/article/2/2
  (⟨[[208, 115, 34, 224, 157], [208, 115, 34, 224, 191], [208, 115, 34, 224, 74], [208, 115, 34, 224, 20], [208, 115, 34, 224, 21], [208, 115, 34, 224, 22], [208, 115, 34, 224, 24], [208, 115, 34, 224, 25], [208, 115, 34, 224, 26], [208, 115, 34, 224, 27], [208, 115, 34, 224, 28], [208, 115, 34, 224, 29], [208, 115, 34, 224, 30], [208, 115, 34, 224, 31], [208, 115, 34, 224, 32], [208, 115, 34, 224, 33], [208, 115, 34, 224, 35], [208, 115, 34, 224, 36], [208, 115, 34, 224, 37], [208, 115, 34, 224, 38], [208, 115, 34, 224, 39], [208, 115, 34, 224, 40], [208, 115, 34, 224, 41], [208, 115, 34, 224, 42], [208, 115, 34, 224, 43], [208, 115, 34, 224, 44], [208, 115, 34, 224, 46]], [], (some [.scotland]), .qualified⟩, ⟨2011, 6, 6, by decide +kernel⟩),
  -- ssi/2011/178/article/3
  (⟨[[208, 115, 34, 224, 47], [208, 115, 34, 224, 48], [208, 115, 34, 224, 49], [208, 115, 34, 224, 50], [208, 115, 34, 224, 51], [208, 115, 34, 224, 52], [208, 115, 34, 224, 53], [208, 115, 34, 224, 54], [208, 115, 34, 224, 55]], [], (some [.scotland]), .qualified⟩, ⟨2011, 6, 6, by decide +kernel⟩),
  -- ssi/2011/178/article/2/1
  (⟨[[208, 115, 34, 224, 182, 111, 209], [208, 115, 34, 224, 182, 111, 210], [208, 115, 34, 223, 174, 221, 134]], [], (some [.scotland]), .whole⟩, ⟨2011, 8, 1, by decide +kernel⟩),
  -- ssi/2011/178/article/2/2
  (⟨[[208, 115, 34, 224, 182, 0], [208, 115, 34, 224, 188]], [], (some [.scotland]), .qualified⟩, ⟨2011, 8, 1, by decide +kernel⟩),
  -- ssi/2011/178/article/2/2
  (⟨[[208, 115, 34, 224, 99], [208, 115, 34, 224, 101]], [], (some [.scotland]), .qualified⟩, ⟨2011, 10, 1, by decide +kernel⟩),
  -- ssi/2011/178/article/2/1
  (⟨[[208, 115, 34, 224, 85]], [], (some [.scotland]), .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- ssi/2011/178/article/2/2
  (⟨[[208, 115, 34, 224, 86]], [], (some [.scotland]), .qualified⟩, ⟨2012, 10, 1, by decide +kernel⟩),
  -- ssi/2011/354/article/2/1
  (⟨[[208, 115, 34, 224, 2], [208, 115, 34, 224, 5], [208, 115, 34, 224, 11, 0], [208, 115, 34, 224, 11, 111], [208, 115, 34, 224, 11, 141], [208, 115, 34, 224, 13, 0], [208, 115, 34, 224, 13, 130], [208, 115, 34, 224, 13, 141], [208, 115, 34, 224, 13, 152], [208, 115, 34, 224, 83], [208, 115, 34, 223, 174, 221, 174], [208, 115, 34, 223, 174, 221, 196], [208, 115, 34, 223, 174, 221, 1]], [], (some [.scotland]), .whole⟩, ⟨2011, 11, 1, by decide +kernel⟩),
  -- ssi/2011/354/article/2/2
  (⟨[[208, 115, 34, 224, 11, 130], [208, 115, 34, 224, 13, 111], [208, 115, 34, 224, 106], [208, 115, 34, 223, 163, 221, 111], [208, 115, 34, 223, 163, 221, 196], [208, 115, 34, 223, 163, 221, 1], [208, 115, 34, 223, 163, 221, 78]], [], (some [.scotland]), .qualified⟩, ⟨2011, 11, 1, by decide +kernel⟩),
  -- ssi/2012/160/article/3
  (⟨[[208, 115, 34, 224, 76], [208, 115, 34, 224, 77], [208, 115, 34, 224, 79], [208, 115, 34, 224, 80], [208, 115, 34, 223, 174, 221, 185], [208, 115, 34, 223, 174, 221, 67], [208, 115, 34, 223, 174, 221, 133], [208, 115, 34, 223, 174, 221, 138], [208, 115, 34, 223, 174, 221, 139], [208, 115, 34, 223, 174, 221, 140], [208, 115, 34, 223, 174, 221, 142], [208, 115, 34, 223, 174, 221, 143], [208, 115, 34, 223, 174, 221, 144], [208, 115, 34, 223, 174, 221, 145], [208, 115, 34, 223, 174, 221, 148], [208, 115, 34, 223, 174, 221, 154], [208, 115, 34, 223, 174, 221, 160], [208, 115, 34, 223, 174, 221, 161], [208, 115, 34, 223, 174, 221, 166], [208, 115, 34, 223, 174, 221, 170], [208, 115, 34, 223, 174, 221, 176], [208, 115, 34, 223, 174, 221, 178], [208, 115, 34, 223, 174, 221, 180], [208, 115, 34, 223, 174, 221, 181], [208, 115, 34, 223, 174, 221, 190], [208, 115, 34, 223, 174, 221, 191], [208, 115, 34, 223, 174, 221, 193]], [], (some [.scotland]), .qualified⟩, ⟨2012, 6, 25, by decide +kernel⟩),
  -- ssi/2013/214/article/2
  (⟨[[208, 115, 34, 224, 4, 0], [208, 115, 34, 224, 4, 111]], [], (some [.scotland]), .remainder⟩, ⟨2013, 7, 8, by decide +kernel⟩),
  -- ssi/2015/177/article/2/a
  (⟨[[208, 115, 34, 224, 0, 0]], [], (some [.scotland]), .whole⟩, ⟨2015, 5, 7, by decide +kernel⟩),
  -- ssi/2015/177/article/2/b
  (⟨[[208, 115, 34, 224, 0, 111]], [], (some [.scotland]), .qualified⟩, ⟨2015, 5, 7, by decide +kernel⟩),
  -- ssi/2015/177/article/2/c
  (⟨[[208, 115, 34, 223, 0, 221, 111]], [], (some [.scotland]), .qualified⟩, ⟨2015, 5, 7, by decide +kernel⟩),
  -- ssi/2015/336/article/2/a
  (⟨[[208, 115, 34, 224, 0], [208, 115, 34, 224, 111], [208, 115, 34, 224, 130], [208, 115, 34, 224, 141], [208, 115, 34, 224, 152], [208, 115, 34, 224, 163], [208, 115, 34, 224, 174], [208, 115, 34, 224, 185], [208, 115, 34, 224, 196], [208, 115, 34, 224, 1], [208, 115, 34, 224, 12], [208, 115, 34, 224, 23], [208, 115, 34, 224, 34]], [], (some [.scotland]), .remainder⟩, ⟨2015, 10, 19, by decide +kernel⟩),
  -- ssi/2015/336/article/2/b
  (⟨[[208, 115, 34, 223, 0]], [], (some [.scotland]), .remainder⟩, ⟨2015, 10, 19, by decide +kernel⟩),
  -- ssi/2017/445/article/2
  (⟨[[208, 115, 34, 224, 88]], [], (some [.scotland]), .whole⟩, ⟨2018, 3, 30, by decide +kernel⟩),
  -- ssi/2018/102/article/2/a
  (⟨[[208, 115, 34, 224, 94]], [], (some [.scotland]), .remainder⟩, ⟨2018, 6, 29, by decide +kernel⟩),
  -- ssi/2018/102/article/2/b
  (⟨[[208, 115, 34, 224, 108]], [], (some [.scotland]), .whole⟩, ⟨2018, 6, 29, by decide +kernel⟩),
  -- ssi/2021/355/article/2
  (⟨[[208, 115, 34, 224, 205]], [], (some [.scotland]), .whole⟩, ⟨2021, 11, 8, by decide +kernel⟩),
]

private def cases7_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 223, 0], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
  ([208, 115, 34, 223, 0, 221, 111], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
  ([208, 115, 34, 223, 111], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 111, 221, 139], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 141], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 141, 221, 23], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 152], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 163, 221, 0], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 223, 163, 221, 1], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 163, 221, 12], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 163, 221, 23], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 163, 221, 34], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 163, 221, 45], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 163, 221, 56], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 163, 221, 67], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 223, 163, 221, 78], .scotland, .noWholeAuthorityLocated),
]
example : cases7_0.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 223, 163, 221, 89], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 163, 221, 111], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 163, 221, 130], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 223, 163, 221, 141], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 223, 163, 221, 152], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 163, 221, 163, 0], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 223, 163, 221, 163, 111], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 223, 163, 221, 163, 130], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 163, 221, 174], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 163, 221, 185], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 163, 221, 196], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 0], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 1], .scotland, (.wholeStarted ⟨2011, 11, 1, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 12], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 23], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 34], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
]
example : cases7_16.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 223, 174, 221, 45], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 56], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 67], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 78], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 89], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 100], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 111], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 112], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 121], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 122], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 123], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 124], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 125], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 127], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 128], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 129], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
]
example : cases7_32.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_48 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 223, 174, 221, 130], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 131], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 132], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 133], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 134], .scotland, (.wholeStarted ⟨2011, 8, 1, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 135], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 136], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 137], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 138], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 139], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 140], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 141], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 142], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 143], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 144], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 145], .scotland, .noWholeAuthorityLocated),
]
example : cases7_48.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_64 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 223, 174, 221, 146], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 147], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 148], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 149], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 150], .scotland, (.wholeStarted ⟨2011, 1, 10, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 151], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 152], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 153], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 154], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 155], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 156], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 157], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 158], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 159], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 160], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 161], .scotland, .noWholeAuthorityLocated),
]
example : cases7_64.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_80 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 223, 174, 221, 162], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 163], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 164], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 165], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 166], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 167], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 168], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 169], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 170], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 171], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 172], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 173], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 174], .scotland, (.wholeStarted ⟨2011, 11, 1, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 176], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 177], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 178], .scotland, .noWholeAuthorityLocated),
]
example : cases7_80.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_96 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 223, 174, 221, 179], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 180], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 181], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 182], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 183], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 184], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 185], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 186], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 187], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 188], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 189], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 190], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 191], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 192], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 223, 174, 221, 193], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 223, 174, 221, 196], .scotland, (.wholeStarted ⟨2011, 11, 1, by decide +kernel⟩)),
]
example : cases7_96.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_112 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 0], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
  ([208, 115, 34, 224, 0, 0], .scotland, (.wholeStarted ⟨2015, 5, 7, by decide +kernel⟩)),
  ([208, 115, 34, 224, 0, 111], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
  ([208, 115, 34, 224, 1], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
  ([208, 115, 34, 224, 2], .scotland, (.wholeStarted ⟨2011, 11, 1, by decide +kernel⟩)),
  ([208, 115, 34, 224, 3], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 4], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 4, 0], .scotland, (.fullyStartedBy ⟨2013, 7, 8, by decide +kernel⟩)),
  ([208, 115, 34, 224, 4, 111], .scotland, (.fullyStartedBy ⟨2013, 7, 8, by decide +kernel⟩)),
  ([208, 115, 34, 224, 4, 130], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 4, 141], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 4, 152], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 4, 163], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 5], .scotland, (.wholeStarted ⟨2011, 11, 1, by decide +kernel⟩)),
  ([208, 115, 34, 224, 6], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 7], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
]
example : cases7_112.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_128 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 8], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 9], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 10], .scotland, (.fullyStartedBy ⟨2011, 2, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 10, 0], .scotland, (.fullyStartedBy ⟨2011, 2, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 10, 141], .scotland, (.wholeStarted ⟨2010, 10, 12, by decide +kernel⟩)),
  ([208, 115, 34, 224, 11], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 11, 0], .scotland, (.wholeStarted ⟨2011, 11, 1, by decide +kernel⟩)),
  ([208, 115, 34, 224, 11, 111], .scotland, (.wholeStarted ⟨2011, 11, 1, by decide +kernel⟩)),
  ([208, 115, 34, 224, 11, 130], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 11, 141], .scotland, (.wholeStarted ⟨2011, 11, 1, by decide +kernel⟩)),
  ([208, 115, 34, 224, 12], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
  ([208, 115, 34, 224, 13], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 13, 0], .scotland, (.wholeStarted ⟨2011, 11, 1, by decide +kernel⟩)),
  ([208, 115, 34, 224, 13, 111], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 13, 130], .scotland, (.wholeStarted ⟨2011, 11, 1, by decide +kernel⟩)),
  ([208, 115, 34, 224, 13, 141], .scotland, (.wholeStarted ⟨2011, 11, 1, by decide +kernel⟩)),
]
example : cases7_128.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_144 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 13, 152], .scotland, (.wholeStarted ⟨2011, 11, 1, by decide +kernel⟩)),
  ([208, 115, 34, 224, 14], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 15], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 16], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 17], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 18], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 19], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 20], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 21], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 22], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 23], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
  ([208, 115, 34, 224, 24], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 25], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 26], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 27], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 28], .scotland, .noWholeAuthorityLocated),
]
example : cases7_144.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_160 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 29], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 30], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 31], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 32], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 33], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 34], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
  ([208, 115, 34, 224, 35], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 36], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 37], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 38], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 39], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 40], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 41], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 42], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 43], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 44], .scotland, .noWholeAuthorityLocated),
]
example : cases7_160.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_176 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 45], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 45, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 46], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 47], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 48], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 49], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 50], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 51], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 52], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 53], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 54], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 55], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 56], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 57], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 58], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 59], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
]
example : cases7_176.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_192 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 60], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 61], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 62], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 63], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 64], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 65], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 66], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 67], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 68], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 69], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 70], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 71], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 72], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 73], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 74], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 75], .scotland, (.wholeStarted ⟨2011, 6, 6, by decide +kernel⟩)),
]
example : cases7_192.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_208 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 76], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 77], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 78], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 79], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 80], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 81], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 81, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 81, 111], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 81, 130], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 81, 141, 207], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 81, 152], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 81, 163], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 82], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 83], .scotland, (.wholeStarted ⟨2011, 11, 1, by decide +kernel⟩)),
  ([208, 115, 34, 224, 84], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 85], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
]
example : cases7_208.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_224 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 86], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 87], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 87, 130, 212], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 88], .scotland, (.wholeStarted ⟨2018, 3, 30, by decide +kernel⟩)),
  ([208, 115, 34, 224, 89], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 90], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 91], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 92], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 93], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 94], .scotland, (.fullyStartedBy ⟨2018, 6, 29, by decide +kernel⟩)),
  ([208, 115, 34, 224, 94, 0], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 94, 111], .scotland, (.fullyStartedBy ⟨2018, 6, 29, by decide +kernel⟩)),
  ([208, 115, 34, 224, 94, 130, 207, 216], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 94, 130, 207, 217], .scotland, (.fullyStartedBy ⟨2018, 6, 29, by decide +kernel⟩)),
  ([208, 115, 34, 224, 94, 130, 209], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 95], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
]
example : cases7_224.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_240 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 96], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 97], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 98], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 98, 0], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 98, 111], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 98, 130], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 99], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 100], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 101], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 102], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 103], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 104], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 105], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 106], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 106, 0], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 106, 111], .scotland, .noWholeAuthorityLocated),
]
example : cases7_240.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_256 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 106, 130], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 107], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 108], .scotland, (.wholeStarted ⟨2018, 6, 29, by decide +kernel⟩)),
  ([208, 115, 34, 224, 109], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 110], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 111], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
  ([208, 115, 34, 224, 112], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 113], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 114], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 116], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 117], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 118], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 119], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 120], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 121], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 122], .scotland, .noWholeAuthorityLocated),
]
example : cases7_256.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_272 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 123], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 124], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 124, 0], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 124, 111], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 124, 130], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 124, 141], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 124, 152], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 125], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 126], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 127], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 128], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 129], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 130], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
  ([208, 115, 34, 224, 131], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 132], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 133], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
]
example : cases7_272.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_288 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 134], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 135], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 136], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 136, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 136, 111], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 136, 130], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 136, 141], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 137], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 137, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 137, 111], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 137, 130], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 137, 141], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 138], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 139], .scotland, (.wholeStarted ⟨2010, 10, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 140], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 141], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
]
example : cases7_288.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_304 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 142], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 143], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 144], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 144, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 144, 111], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 144, 130], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 145], .scotland, (.wholeStarted ⟨2010, 12, 1, by decide +kernel⟩)),
  ([208, 115, 34, 224, 146], .scotland, (.wholeStarted ⟨2010, 12, 1, by decide +kernel⟩)),
  ([208, 115, 34, 224, 147], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 148], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 149], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 150], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 151], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 152], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
  ([208, 115, 34, 224, 153], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 154], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
]
example : cases7_304.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_320 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 155], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 156], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 157], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 158], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 159], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 160], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 161], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 162], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 163], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
  ([208, 115, 34, 224, 164], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 165], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 166], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 167], .scotland, (.wholeStarted ⟨2010, 12, 1, by decide +kernel⟩)),
  ([208, 115, 34, 224, 168], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 169], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 170], .scotland, .noWholeAuthorityLocated),
]
example : cases7_320.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_336 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 171], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 172], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 173], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 174], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
  ([208, 115, 34, 224, 175], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 176], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 177], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 178], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 179], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 180], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 181], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 182], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 182, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 182, 111, 207], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 182, 111, 209], .scotland, (.wholeStarted ⟨2011, 8, 1, by decide +kernel⟩)),
  ([208, 115, 34, 224, 182, 111, 210], .scotland, (.wholeStarted ⟨2011, 8, 1, by decide +kernel⟩)),
]
example : cases7_336.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_352 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 182, 130], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 183], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 184], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 185], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
  ([208, 115, 34, 224, 186], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 187], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 188], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 189], .scotland, (.wholeStarted ⟨2010, 11, 5, by decide +kernel⟩)),
  ([208, 115, 34, 224, 190], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 191], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 192], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 193], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 194], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 195], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
  ([208, 115, 34, 224, 196], .scotland, (.fullyStartedBy ⟨2015, 10, 19, by decide +kernel⟩)),
  ([208, 115, 34, 224, 197], .scotland, (.wholeStarted ⟨2011, 3, 28, by decide +kernel⟩)),
]
example : cases7_352.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_368 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 34, 224, 198], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 199], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 34, 224, 200], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 201], .scotland, (.wholeStarted ⟨2011, 1, 10, by decide +kernel⟩)),
  ([208, 115, 34, 224, 202], .scotland, (.wholeStarted ⟨2011, 1, 10, by decide +kernel⟩)),
  ([208, 115, 34, 224, 203], .scotland, (.wholeStarted ⟨2011, 1, 10, by decide +kernel⟩)),
  ([208, 115, 34, 224, 204], .scotland, (.wholeStarted ⟨2010, 10, 6, by decide +kernel⟩)),
  ([208, 115, 34, 224, 205], .scotland, (.wholeStarted ⟨2021, 11, 8, by decide +kernel⟩)),
  ([208, 115, 34, 224, 206], .scotland, (.wholeStarted ⟨2010, 12, 13, by decide +kernel⟩)),
  ([208, 115, 34, 224, 0], .england, .noWholeAuthorityLocated),
]
example : cases7_368.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

-- asp/2010/14
private def rules8 : List (IndexedScope × PlainDate) := [
  -- ssi/2010/437/article/3/1
  (⟨[[208, 115, 45, 224, 154], [208, 115, 45, 224, 159], [208, 115, 45, 223, 141, 221, 0], [208, 115, 45, 223, 141, 221, 130, 141], [208, 115, 45, 223, 141, 221, 130, 126], [208, 115, 45, 223, 141, 221, 130, 127], [208, 115, 45, 223, 141, 221, 130, 128], [208, 115, 45, 223, 141, 221, 130, 137, 207], [208, 115, 45, 223, 141, 221, 130, 137, 216]], [], (some [.scotland]), .whole⟩, ⟨2010, 12, 22, by decide +kernel⟩),
  -- ssi/2010/437/article/3/2
  (⟨[[208, 115, 45, 224, 135], [208, 115, 45, 224, 140], [208, 115, 45, 224, 158]], [], (some [.scotland]), .qualified⟩, ⟨2010, 12, 22, by decide +kernel⟩),
  -- ssi/2010/437/article/3/1
  (⟨[[208, 115, 45, 224, 153, 0]], [], (some [.scotland]), .whole⟩, ⟨2011, 2, 1, by decide +kernel⟩),
  -- ssi/2010/437/article/3/1
  (⟨[[208, 115, 45, 224, 142], [208, 115, 45, 224, 143]], [], (some [.scotland]), .whole⟩, ⟨2011, 7, 1, by decide +kernel⟩),
  -- ssi/2011/334/article/3/1/a
  (⟨[[208, 115, 45, 224, 111, 0], [208, 115, 45, 224, 134], [208, 115, 45, 224, 136], [208, 115, 45, 224, 144], [208, 115, 45, 224, 145], [208, 115, 45, 224, 146], [208, 115, 45, 224, 147], [208, 115, 45, 224, 151, 0], [208, 115, 45, 224, 151, 111], [208, 115, 45, 224, 151, 130], [208, 115, 45, 224, 151, 152], [208, 115, 45, 224, 151, 163], [208, 115, 45, 224, 153, 111], [208, 115, 45, 224, 150, 0], [208, 115, 45, 224, 150, 111], [208, 115, 45, 224, 150, 130], [208, 115, 45, 224, 150, 141], [208, 115, 45, 224, 150, 152], [208, 115, 45, 224, 150, 163], [208, 115, 45, 224, 150, 185], [208, 115, 45, 224, 150, 196], [208, 115, 45, 224, 150, 1], [208, 115, 45, 224, 150, 12], [208, 115, 45, 224, 150, 23], [208, 115, 45, 223, 141, 221, 111], [208, 115, 45, 223, 141, 221, 130, 0], [208, 115, 45, 223, 141, 221, 130, 130], [208, 115, 45, 223, 141, 221, 130, 152, 209], [208, 115, 45, 223, 141, 221, 130, 163], [208, 115, 45, 223, 141, 221, 130, 174], [208, 115, 45, 223, 141, 221, 130, 185, 209], [208, 115, 45, 223, 141, 221, 130, 196, 209], [208, 115, 45, 223, 141, 221, 130, 1, 207], [208, 115, 45, 223, 141, 221, 130, 1, 210], [208, 115, 45, 223, 141, 221, 130, 1, 211], [208, 115, 45, 223, 141, 221, 130, 1, 212], [208, 115, 45, 223, 141, 221, 130, 34], [208, 115, 45, 223, 141, 221, 130, 45, 209], [208, 115, 45, 223, 141, 221, 130, 45, 210, 217], [208, 115, 45, 223, 141, 221, 130, 45, 210, 218], [208, 115, 45, 223, 141, 221, 130, 45, 210, 219], [208, 115, 45, 223, 141, 221, 130, 45, 213], [208, 115, 45, 223, 141, 221, 130, 45, 214], [208, 115, 45, 223, 141, 221, 130, 45, 215], [208, 115, 45, 223, 141, 221, 130, 45, 216], [208, 115, 45, 223, 141, 221, 130, 56, 207], [208, 115, 45, 223, 141, 221, 130, 78], [208, 115, 45, 223, 141, 221, 130, 89], [208, 115, 45, 223, 141, 221, 130, 100], [208, 115, 45, 223, 141, 221, 130, 112], [208, 115, 45, 223, 141, 221, 130, 121], [208, 115, 45, 223, 141, 221, 130, 122], [208, 115, 45, 223, 141, 221, 130, 124], [208, 115, 45, 223, 141, 221, 130, 125], [208, 115, 45, 223, 141, 221, 130, 129], [208, 115, 45, 223, 141, 221, 130, 131], [208, 115, 45, 223, 141, 221, 130, 133, 209], [208, 115, 45, 223, 141, 221, 130, 133, 210], [208, 115, 45, 223, 141, 221, 130, 133, 211], [208, 115, 45, 223, 141, 221, 130, 135], [208, 115, 45, 223, 141, 221, 130, 136], [208, 115, 45, 223, 141, 221, 130, 137, 215], [208, 115, 45, 223, 141, 221, 130, 138]], [], (some [.scotland]), .whole⟩, ⟨2011, 10, 1, by decide +kernel⟩),
  -- ssi/2011/334/article/3/1/a
  (⟨[[208, 115, 45, 224, 0, 130], [208, 115, 45, 224, 111, 111], [208, 115, 45, 224, 135], [208, 115, 45, 224, 138], [208, 115, 45, 224, 140], [208, 115, 45, 224, 148], [208, 115, 45, 224, 149], [208, 115, 45, 224, 150, 174], [208, 115, 45, 224, 151, 141], [208, 115, 45, 224, 158], [208, 115, 45, 223, 0], [208, 115, 45, 223, 141, 221, 130, 185, 207], [208, 115, 45, 223, 141, 221, 130, 137, 211], [208, 115, 45, 223, 141, 221, 130, 137, 220]], [], (some [.scotland]), .qualified⟩, ⟨2011, 10, 1, by decide +kernel⟩),
  -- ssi/2011/334/article/3/1/b
  (⟨[[208, 115, 45, 224, 0, 0], [208, 115, 45, 224, 0, 111], [208, 115, 45, 224, 0, 141], [208, 115, 45, 224, 137], [208, 115, 45, 224, 139], [208, 115, 45, 223, 141, 221, 130, 111], [208, 115, 45, 223, 141, 221, 130, 137, 209], [208, 115, 45, 223, 141, 221, 141]], [], (some [.scotland]), .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- ssi/2011/334/article/3/1/b
  (⟨[[208, 115, 45, 224, 0, 130], [208, 115, 45, 224, 111, 111], [208, 115, 45, 224, 150]], [], (some [.scotland]), .remainder⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- ssi/2011/334/article/3/1/b
  (⟨[[208, 115, 45, 224, 158], [208, 115, 45, 223, 0]], [], (some [.scotland]), .qualified⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- ssi/2012/288/article/3/1/a
  (⟨[[208, 115, 45, 224, 130], [208, 115, 45, 224, 100], [208, 115, 45, 224, 155], [208, 115, 45, 223, 130, 221, 23]], [], (some [.scotland]), .whole⟩, ⟨2012, 10, 30, by decide +kernel⟩),
  -- ssi/2012/288/article/3/1/a
  (⟨[[208, 115, 45, 224, 141], [208, 115, 45, 224, 152], [208, 115, 45, 224, 12], [208, 115, 45, 224, 23], [208, 115, 45, 224, 125], [208, 115, 45, 224, 128], [208, 115, 45, 224, 133], [208, 115, 45, 223, 130, 221, 141], [208, 115, 45, 223, 130, 221, 152]], [], (some [.scotland]), .qualified⟩, ⟨2012, 10, 30, by decide +kernel⟩),
  -- ssi/2012/288/article/3/1/b
  (⟨[[208, 115, 45, 224, 141, 1], [208, 115, 45, 224, 141, 12], [208, 115, 45, 224, 163, 111], [208, 115, 45, 224, 174, 0], [208, 115, 45, 224, 185], [208, 115, 45, 224, 196], [208, 115, 45, 224, 1, 0], [208, 115, 45, 224, 1, 111], [208, 115, 45, 224, 34], [208, 115, 45, 224, 45, 0], [208, 115, 45, 224, 45, 111], [208, 115, 45, 224, 56], [208, 115, 45, 224, 67], [208, 115, 45, 224, 78], [208, 115, 45, 224, 89], [208, 115, 45, 224, 112], [208, 115, 45, 224, 121, 0], [208, 115, 45, 224, 121, 111], [208, 115, 45, 224, 121, 141], [208, 115, 45, 224, 121, 152], [208, 115, 45, 224, 122], [208, 115, 45, 224, 124, 0, 209], [208, 115, 45, 224, 124, 111], [208, 115, 45, 224, 124, 130], [208, 115, 45, 224, 126, 0, 209], [208, 115, 45, 224, 131], [208, 115, 45, 224, 132], [208, 115, 45, 224, 174, 130], [208, 115, 45, 224, 174, 141], [208, 115, 45, 224, 174, 152], [208, 115, 45, 224, 174, 163], [208, 115, 45, 224, 174, 174], [208, 115, 45, 224, 174, 185], [208, 115, 45, 224, 45, 141], [208, 115, 45, 224, 45, 152], [208, 115, 45, 224, 45, 163], [208, 115, 45, 224, 45, 174], [208, 115, 45, 224, 126, 130], [208, 115, 45, 224, 126, 141], [208, 115, 45, 224, 126, 152], [208, 115, 45, 224, 126, 163], [208, 115, 45, 224, 126, 174], [208, 115, 45, 224, 126, 185], [208, 115, 45, 224, 126, 196], [208, 115, 45, 224, 126, 1], [208, 115, 45, 224, 126, 12], [208, 115, 45, 224, 126, 23], [208, 115, 45, 224, 126, 34], [208, 115, 45, 224, 126, 45], [208, 115, 45, 224, 129, 141], [208, 115, 45, 224, 129, 152], [208, 115, 45, 224, 129, 163], [208, 115, 45, 223, 141, 221, 130, 185, 210], [208, 115, 45, 223, 141, 221, 130, 185, 211], [208, 115, 45, 223, 141, 221, 130, 196, 210], [208, 115, 45, 223, 141, 221, 130, 1, 209], [208, 115, 45, 223, 141, 221, 130, 12, 209], [208, 115, 45, 223, 141, 221, 130, 12, 210], [208, 115, 45, 223, 141, 221, 130, 12, 211], [208, 115, 45, 223, 141, 221, 130, 23, 209], [208, 115, 45, 223, 141, 221, 130, 67, 207], [208, 115, 45, 223, 141, 221, 130, 132, 207], [208, 115, 45, 223, 141, 221, 130, 132, 209], [208, 115, 45, 223, 141, 221, 130, 132, 211], [208, 115, 45, 223, 141, 221, 130, 132, 212], [208, 115, 45, 223, 141, 221, 130, 132, 213], [208, 115, 45, 223, 141, 221, 130, 132, 214], [208, 115, 45, 223, 141, 221, 130, 132, 215], [208, 115, 45, 223, 141, 221, 130, 133, 207], [208, 115, 45, 223, 141, 221, 130, 134], [208, 115, 45, 223, 141, 221, 130, 137, 210], [208, 115, 45, 223, 141, 221, 130, 137, 213], [208, 115, 45, 223, 141, 221, 130, 137, 214]], [], (some [.scotland]), .whole⟩, ⟨2012, 11, 30, by decide +kernel⟩),
  -- ssi/2012/288/article/3/1/b
  (⟨[[208, 115, 45, 224, 141, 111], [208, 115, 45, 224, 141, 130], [208, 115, 45, 224, 152], [208, 115, 45, 224, 12], [208, 115, 45, 224, 23, 0], [208, 115, 45, 224, 23, 111, 207], [208, 115, 45, 224, 125], [208, 115, 45, 224, 128], [208, 115, 45, 224, 133], [208, 115, 45, 224, 149], [208, 115, 45, 224, 151], [208, 115, 45, 224, 23, 130], [208, 115, 45, 224, 23, 141], [208, 115, 45, 224, 23, 152], [208, 115, 45, 224, 23, 163], [208, 115, 45, 224, 23, 174], [208, 115, 45, 224, 23, 185], [208, 115, 45, 224, 23, 196], [208, 115, 45, 224, 23, 1], [208, 115, 45, 223, 130], [208, 115, 45, 223, 141, 221, 130, 137, 211], [208, 115, 45, 223, 141, 221, 130, 137, 220]], [], (some [.scotland]), .remainder⟩, ⟨2012, 11, 30, by decide +kernel⟩),
  -- ssi/2012/288/article/3/1/b
  (⟨[[208, 115, 45, 224, 135], [208, 115, 45, 224, 138], [208, 115, 45, 224, 140], [208, 115, 45, 224, 148], [208, 115, 45, 224, 158], [208, 115, 45, 223, 111], [208, 115, 45, 223, 141, 221, 130, 152, 207], [208, 115, 45, 223, 141, 221, 130, 12, 207], [208, 115, 45, 223, 141, 221, 130, 23, 207], [208, 115, 45, 223, 141, 221, 130, 45, 207], [208, 115, 45, 223, 141, 221, 130, 45, 211], [208, 115, 45, 223, 141, 221, 130, 45, 212], [208, 115, 45, 223, 141, 221, 130, 56, 210], [208, 115, 45, 223, 141, 221, 130, 67, 209], [208, 115, 45, 223, 141, 221, 130, 132, 210], [208, 115, 45, 223, 141, 221, 130, 137, 212]], [], (some [.scotland]), .qualified⟩, ⟨2012, 11, 30, by decide +kernel⟩),
  -- ssi/2012/288/article/3/1/c
  (⟨[[208, 115, 45, 224, 0], [208, 115, 45, 224, 111], [208, 115, 45, 224, 130], [208, 115, 45, 224, 141], [208, 115, 45, 224, 152], [208, 115, 45, 224, 163], [208, 115, 45, 224, 174], [208, 115, 45, 224, 185], [208, 115, 45, 224, 196], [208, 115, 45, 224, 1], [208, 115, 45, 224, 12], [208, 115, 45, 224, 23], [208, 115, 45, 224, 34], [208, 115, 45, 224, 45], [208, 115, 45, 224, 56], [208, 115, 45, 224, 67], [208, 115, 45, 224, 78], [208, 115, 45, 224, 89], [208, 115, 45, 224, 100], [208, 115, 45, 224, 112], [208, 115, 45, 224, 121], [208, 115, 45, 224, 122], [208, 115, 45, 224, 123], [208, 115, 45, 224, 124], [208, 115, 45, 224, 125], [208, 115, 45, 224, 126], [208, 115, 45, 224, 127], [208, 115, 45, 224, 128], [208, 115, 45, 224, 129], [208, 115, 45, 224, 131], [208, 115, 45, 224, 132], [208, 115, 45, 224, 133], [208, 115, 45, 224, 134], [208, 115, 45, 224, 135], [208, 115, 45, 224, 136], [208, 115, 45, 224, 137], [208, 115, 45, 224, 138], [208, 115, 45, 224, 139], [208, 115, 45, 224, 140], [208, 115, 45, 224, 142], [208, 115, 45, 224, 143], [208, 115, 45, 224, 144], [208, 115, 45, 224, 145], [208, 115, 45, 224, 146], [208, 115, 45, 224, 147], [208, 115, 45, 224, 148], [208, 115, 45, 224, 149], [208, 115, 45, 224, 150], [208, 115, 45, 224, 151], [208, 115, 45, 224, 153], [208, 115, 45, 224, 154], [208, 115, 45, 224, 155], [208, 115, 45, 224, 158], [208, 115, 45, 224, 159], [208, 115, 45, 223, 0], [208, 115, 45, 223, 111], [208, 115, 45, 223, 130], [208, 115, 45, 223, 141]], [], (some [.scotland]), .remainder⟩, ⟨2013, 11, 30, by decide +kernel⟩),
]

private def cases8_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 223, 0], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 111], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 130], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 130, 221, 23], .scotland, (.wholeStarted ⟨2012, 10, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 130, 221, 141], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 130, 221, 152], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 0], .scotland, (.wholeStarted ⟨2010, 12, 22, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 111], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 0], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 1, 207], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 1, 209], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 1, 210], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 1, 211], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 1, 212], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 12, 207], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
]
example : cases8_0.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 223, 141, 221, 130, 12, 209], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 12, 210], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 12, 211], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 23, 207], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 23, 209], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 34], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 45, 207], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 45, 209], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 45, 210, 217], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 45, 210, 218], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 45, 210, 219], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 45, 211], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 45, 212], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 45, 213], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 45, 214], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 45, 215], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
]
example : cases8_16.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 223, 141, 221, 130, 45, 216], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 56, 207], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 56, 210], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 67, 207], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 67, 209], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 78], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 89], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 100], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 111], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 112], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 121], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 122], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 124], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 125], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 126], .scotland, (.wholeStarted ⟨2010, 12, 22, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 127], .scotland, (.wholeStarted ⟨2010, 12, 22, by decide +kernel⟩)),
]
example : cases8_32.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_48 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 223, 141, 221, 130, 128], .scotland, (.wholeStarted ⟨2010, 12, 22, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 129], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 130], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 131], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 132, 207], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 132, 209], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 132, 210], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 132, 211], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 132, 212], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 132, 213], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 132, 214], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 132, 215], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 133, 207], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 133, 209], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 133, 210], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 133, 211], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
]
example : cases8_48.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_64 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 223, 141, 221, 130, 134], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 135], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 136], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 137, 207], .scotland, (.wholeStarted ⟨2010, 12, 22, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 137, 209], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 137, 210], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 137, 211], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 137, 212], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 137, 213], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 137, 214], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 137, 215], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 137, 216], .scotland, (.wholeStarted ⟨2010, 12, 22, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 137, 220], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 138], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 141], .scotland, (.wholeStarted ⟨2010, 12, 22, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 152, 207], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
]
example : cases8_64.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_80 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 223, 141, 221, 130, 152, 209], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 163], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 174], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 185, 207], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 185, 209], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 185, 210], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 185, 211], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 196, 209], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 130, 196, 210], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 223, 141, 221, 141], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 0], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 0, 0], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 0, 111], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 0, 130], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 0, 141], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 1], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
]
example : cases8_80.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_96 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 224, 1, 0], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 1, 111], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 12], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 23], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 23, 0], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 23, 1], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 23, 111, 207], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 23, 130], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 23, 141], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 23, 152], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 23, 163], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 23, 174], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 23, 185], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 23, 196], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 34], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 45], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
]
example : cases8_96.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_112 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 224, 45, 0], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 45, 111], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 45, 141], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 45, 152], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 45, 163], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 45, 174], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 56], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 67], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 78], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 89], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 100], .scotland, (.wholeStarted ⟨2012, 10, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 111], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 111, 0], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 111, 111], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 112], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 121], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
]
example : cases8_112.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_128 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 224, 121, 0], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 121, 111], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 121, 141], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 121, 152], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 122], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 123], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 124], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 124, 0, 209], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 124, 111], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 124, 130], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 125], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 126], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 126, 0, 209], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 126, 1], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 126, 12], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 126, 23], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
]
example : cases8_128.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_144 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 224, 126, 34], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 126, 45], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 126, 130], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 126, 141], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 126, 152], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 126, 163], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 126, 174], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 126, 185], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 126, 196], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 127], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 128], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 129], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 129, 141], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 129, 152], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 129, 163], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 130], .scotland, (.wholeStarted ⟨2012, 10, 30, by decide +kernel⟩)),
]
example : cases8_144.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_160 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 224, 131], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 132], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 133], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 134], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 135], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 136], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 137], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 138], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 139], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 140], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 141], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 141, 1], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 141, 12], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 141, 111], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 141, 130], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 142], .scotland, (.wholeStarted ⟨2011, 7, 1, by decide +kernel⟩)),
]
example : cases8_160.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_176 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 224, 143], .scotland, (.wholeStarted ⟨2011, 7, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 144], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 145], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 146], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 147], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 148], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 149], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 150], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 150, 0], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 150, 1], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 150, 12], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 150, 23], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 150, 111], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 150, 130], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 150, 141], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 150, 152], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
]
example : cases8_176.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_192 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 224, 150, 163], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 150, 174], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 150, 185], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 150, 196], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 151], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 151, 0], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 151, 111], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 151, 130], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 151, 141], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 151, 152], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 151, 163], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 152], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 153], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 153, 0], .scotland, (.wholeStarted ⟨2011, 2, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 153, 111], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 45, 224, 154], .scotland, (.wholeStarted ⟨2010, 12, 22, by decide +kernel⟩)),
]
example : cases8_192.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_208 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 224, 155], .scotland, (.wholeStarted ⟨2012, 10, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 156], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 224, 157], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 224, 158], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 159], .scotland, (.wholeStarted ⟨2010, 12, 22, by decide +kernel⟩)),
  ([208, 115, 45, 224, 160], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 224, 163], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 163, 111], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 174], .scotland, (.fullyStartedBy ⟨2013, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 174, 0], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 174, 130], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 174, 141], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 174, 152], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 174, 163], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 174, 174], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 174, 185], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
]
example : cases8_208.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_224 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 224, 185], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 196], .scotland, (.wholeStarted ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 224, 0], .england, .noWholeAuthorityLocated),
]
example : cases8_224.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

-- asp/2010/16
private def rules9 : List (IndexedScope × PlainDate) := [
  -- ssi/2011/180/article/3/1
  (⟨[[208, 115, 67, 222, 0], [208, 115, 67, 224, 0], [208, 115, 67, 224, 111], [208, 115, 67, 224, 130], [208, 115, 67, 224, 141], [208, 115, 67, 224, 152], [208, 115, 67, 224, 163], [208, 115, 67, 224, 174], [208, 115, 67, 224, 185], [208, 115, 67, 224, 196], [208, 115, 67, 224, 1, 0], [208, 115, 67, 224, 23], [208, 115, 67, 224, 34], [208, 115, 67, 224, 45], [208, 115, 67, 224, 56], [208, 115, 67, 224, 67], [208, 115, 67, 224, 89], [208, 115, 67, 224, 100], [208, 115, 67, 224, 112], [208, 115, 67, 224, 121], [208, 115, 67, 224, 122], [208, 115, 67, 224, 123], [208, 115, 67, 224, 124], [208, 115, 67, 224, 125], [208, 115, 67, 224, 126], [208, 115, 67, 224, 127], [208, 115, 67, 224, 128], [208, 115, 67, 224, 129], [208, 115, 67, 224, 131], [208, 115, 67, 224, 144], [208, 115, 67, 224, 146], [208, 115, 67, 224, 147], [208, 115, 67, 224, 149], [208, 115, 67, 224, 162], [208, 115, 67, 224, 171, 163], [208, 115, 67, 224, 171, 174], [208, 115, 67, 224, 181], [208, 115, 67, 224, 183], [208, 115, 67, 224, 22], [208, 115, 67, 224, 29], [208, 115, 67, 224, 32, 0, 207, 217], [208, 115, 67, 224, 32, 0, 209, 216], [208, 115, 67, 224, 32, 111], [208, 115, 67, 224, 32, 130], [208, 115, 67, 224, 33, 0, 207, 216], [208, 115, 67, 224, 33, 0, 207, 217], [208, 115, 67, 224, 33, 111], [208, 115, 67, 224, 35], [208, 115, 67, 224, 36], [208, 115, 67, 224, 47], [208, 115, 67, 224, 48], [208, 115, 67, 224, 49], [208, 115, 67, 224, 50], [208, 115, 67, 224, 51]], [], (some [.scotland]), .whole⟩, ⟨2011, 4, 1, by decide +kernel⟩),
  -- ssi/2011/180/article/3/2
  (⟨[[208, 115, 67, 224, 1, 111], [208, 115, 67, 224, 1, 130], [208, 115, 67, 224, 1, 141], [208, 115, 67, 224, 1, 152], [208, 115, 67, 224, 1, 163], [208, 115, 67, 224, 132], [208, 115, 67, 224, 139], [208, 115, 67, 224, 145], [208, 115, 67, 224, 150], [208, 115, 67, 224, 151], [208, 115, 67, 224, 154], [208, 115, 67, 224, 155], [208, 115, 67, 224, 156], [208, 115, 67, 224, 158], [208, 115, 67, 224, 159], [208, 115, 67, 224, 160], [208, 115, 67, 224, 166], [208, 115, 67, 224, 167], [208, 115, 67, 224, 169], [208, 115, 67, 224, 175], [208, 115, 67, 224, 184], [208, 115, 67, 224, 187], [208, 115, 67, 224, 189], [208, 115, 67, 224, 190], [208, 115, 67, 224, 198], [208, 115, 67, 224, 199], [208, 115, 67, 224, 200], [208, 115, 67, 224, 202], [208, 115, 67, 224, 2], [208, 115, 67, 224, 4], [208, 115, 67, 224, 5], [208, 115, 67, 224, 6], [208, 115, 67, 224, 8], [208, 115, 67, 224, 14], [208, 115, 67, 224, 15], [208, 115, 67, 224, 17], [208, 115, 67, 224, 38], [208, 115, 67, 224, 171, 0], [208, 115, 67, 224, 171, 111], [208, 115, 67, 224, 171, 130], [208, 115, 67, 224, 171, 141], [208, 115, 67, 224, 171, 152], [208, 115, 67, 223, 0], [208, 115, 67, 223, 111], [208, 115, 67, 223, 130], [208, 115, 67, 223, 141], [208, 115, 67, 223, 152], [208, 115, 67, 223, 163], [208, 115, 67, 223, 185]], [], (some [.scotland]), .qualified⟩, ⟨2011, 4, 1, by decide +kernel⟩),
  -- ssi/2011/180/article/4/a
  (⟨[[208, 115, 67, 224, 39], [208, 115, 67, 224, 40], [208, 115, 67, 224, 41], [208, 115, 67, 224, 42], [208, 115, 67, 224, 43], [208, 115, 67, 224, 44]], [], (some [.scotland]), .whole⟩, ⟨2011, 5, 1, by decide +kernel⟩),
  -- ssi/2011/180/article/4/b
  (⟨[[208, 115, 67, 224, 46]], [], (some [.scotland]), .whole⟩, ⟨2011, 5, 1, by decide +kernel⟩),
  -- ssi/2011/180/article/5/a
  (⟨[[208, 115, 67, 224, 24]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 1, by decide +kernel⟩),
  -- ssi/2011/180/article/5/b
  (⟨[[208, 115, 67, 224, 25]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 1, by decide +kernel⟩),
  -- ssi/2011/180/article/5/c
  (⟨[[208, 115, 67, 224, 26]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 1, by decide +kernel⟩),
  -- ssi/2011/180/article/5/d
  (⟨[[208, 115, 67, 224, 38]], [], (some [.scotland]), .remainder⟩, ⟨2011, 6, 1, by decide +kernel⟩),
  -- ssi/2011/180/article/6
  (⟨[[208, 115, 67, 224, 37]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 30, by decide +kernel⟩),
  -- ssi/2011/180/article/7
  (⟨[[208, 115, 67, 224, 30], [208, 115, 67, 224, 31]], [], (some [.scotland]), .whole⟩, ⟨2011, 9, 1, by decide +kernel⟩),
  -- ssi/2012/152/article/2
  (⟨[[208, 115, 67, 224, 1, 111], [208, 115, 67, 224, 1, 130], [208, 115, 67, 224, 1, 141], [208, 115, 67, 224, 1, 152], [208, 115, 67, 224, 1, 163], [208, 115, 67, 224, 12], [208, 115, 67, 224, 78], [208, 115, 67, 224, 132], [208, 115, 67, 224, 133], [208, 115, 67, 224, 134], [208, 115, 67, 224, 135], [208, 115, 67, 224, 136], [208, 115, 67, 224, 137], [208, 115, 67, 224, 138], [208, 115, 67, 224, 139], [208, 115, 67, 224, 140], [208, 115, 67, 224, 142], [208, 115, 67, 224, 143], [208, 115, 67, 224, 145], [208, 115, 67, 224, 148], [208, 115, 67, 224, 150], [208, 115, 67, 224, 151], [208, 115, 67, 224, 153], [208, 115, 67, 224, 154], [208, 115, 67, 224, 155], [208, 115, 67, 224, 156], [208, 115, 67, 224, 157], [208, 115, 67, 224, 158], [208, 115, 67, 224, 159], [208, 115, 67, 224, 160], [208, 115, 67, 224, 161], [208, 115, 67, 224, 164], [208, 115, 67, 224, 165], [208, 115, 67, 224, 166], [208, 115, 67, 224, 167], [208, 115, 67, 224, 168], [208, 115, 67, 224, 169], [208, 115, 67, 224, 170], [208, 115, 67, 224, 171], [208, 115, 67, 224, 172], [208, 115, 67, 224, 173], [208, 115, 67, 224, 175], [208, 115, 67, 224, 176], [208, 115, 67, 224, 177], [208, 115, 67, 224, 178], [208, 115, 67, 224, 179], [208, 115, 67, 224, 180], [208, 115, 67, 224, 182], [208, 115, 67, 224, 184], [208, 115, 67, 224, 186], [208, 115, 67, 224, 187], [208, 115, 67, 224, 188], [208, 115, 67, 224, 189], [208, 115, 67, 224, 190], [208, 115, 67, 224, 191], [208, 115, 67, 224, 192], [208, 115, 67, 224, 193], [208, 115, 67, 224, 194], [208, 115, 67, 224, 195], [208, 115, 67, 224, 27], [208, 115, 67, 224, 28], [208, 115, 67, 224, 32, 0, 207, 216], [208, 115, 67, 224, 32, 0, 207, 218], [208, 115, 67, 224, 32, 0, 209, 217], [208, 115, 67, 224, 32, 0, 210], [208, 115, 67, 224, 32, 0, 211], [208, 115, 67, 224, 33, 0, 207, 218], [208, 115, 67, 224, 33, 0, 209], [208, 115, 67, 224, 33, 0, 210], [208, 115, 67, 224, 33, 0, 211], [208, 115, 67, 224, 33, 0, 212], [208, 115, 67, 224, 33, 0, 213], [208, 115, 67, 224, 33, 0, 214], [208, 115, 67, 224, 33, 130], [208, 115, 67, 223, 0], [208, 115, 67, 223, 111], [208, 115, 67, 223, 130], [208, 115, 67, 223, 141], [208, 115, 67, 223, 152], [208, 115, 67, 223, 163], [208, 115, 67, 223, 174], [208, 115, 67, 223, 185]], [], (some [.scotland]), .remainder⟩, ⟨2012, 7, 2, by decide +kernel⟩),
]

private def cases9_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 67, 222, 0], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 223, 0], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 223, 111], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 223, 130], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 223, 141], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 223, 152], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 223, 163], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 223, 174], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 223, 185], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 0], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 1], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 1, 0], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 1, 111], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 1, 130], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 1, 141], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 1, 152], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
]
example : cases9_0.all (fun (p, t, v) => evaluate rules9 p t == v) = true := by decide +kernel

private def cases9_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 67, 224, 1, 163], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 2], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 3], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 4], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 5], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 6], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 7], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 8], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 9], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 10], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 11], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 12], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 13], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 14], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 15], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 16], .scotland, .noWholeAuthorityLocated),
]
example : cases9_16.all (fun (p, t, v) => evaluate rules9 p t == v) = true := by decide +kernel

private def cases9_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 67, 224, 17], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 18], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 19], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 20], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 21], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 22], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 23], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 24], .scotland, (.wholeStarted ⟨2011, 6, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 25], .scotland, (.wholeStarted ⟨2011, 6, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 26], .scotland, (.wholeStarted ⟨2011, 6, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 27], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 28], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 29], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 30], .scotland, (.wholeStarted ⟨2011, 9, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 31], .scotland, (.wholeStarted ⟨2011, 9, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 32], .scotland, .noWholeAuthorityLocated),
]
example : cases9_32.all (fun (p, t, v) => evaluate rules9 p t == v) = true := by decide +kernel

private def cases9_48 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 67, 224, 32, 0, 207, 216], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 32, 0, 207, 217], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 32, 0, 207, 218], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 32, 0, 209, 216], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 32, 0, 209, 217], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 32, 0, 210], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 32, 0, 211], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 32, 111], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 32, 130], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 33], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 33, 0, 207, 216], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 33, 0, 207, 217], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 33, 0, 207, 218], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 33, 0, 209], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 33, 0, 210], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 33, 0, 211], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
]
example : cases9_48.all (fun (p, t, v) => evaluate rules9 p t == v) = true := by decide +kernel

private def cases9_64 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 67, 224, 33, 0, 212], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 33, 0, 213], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 33, 0, 214], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 33, 111], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 33, 130], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 34], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 35], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 36], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 37], .scotland, (.wholeStarted ⟨2011, 6, 30, by decide +kernel⟩)),
  ([208, 115, 67, 224, 38], .scotland, (.fullyStartedBy ⟨2011, 6, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 39], .scotland, (.wholeStarted ⟨2011, 5, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 40], .scotland, (.wholeStarted ⟨2011, 5, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 41], .scotland, (.wholeStarted ⟨2011, 5, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 42], .scotland, (.wholeStarted ⟨2011, 5, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 43], .scotland, (.wholeStarted ⟨2011, 5, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 44], .scotland, (.wholeStarted ⟨2011, 5, 1, by decide +kernel⟩)),
]
example : cases9_64.all (fun (p, t, v) => evaluate rules9 p t == v) = true := by decide +kernel

private def cases9_80 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 67, 224, 45], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 46], .scotland, (.wholeStarted ⟨2011, 5, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 47], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 48], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 49], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 50], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 51], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 52], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 53], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 54], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 55], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 56], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 57], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 67], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 78], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 89], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
]
example : cases9_80.all (fun (p, t, v) => evaluate rules9 p t == v) = true := by decide +kernel

private def cases9_96 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 67, 224, 100], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 111], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 112], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 121], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 122], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 123], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 124], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 125], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 126], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 127], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 128], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 129], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 130], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 131], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 132], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 133], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
]
example : cases9_96.all (fun (p, t, v) => evaluate rules9 p t == v) = true := by decide +kernel

private def cases9_112 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 67, 224, 134], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 135], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 136], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 137], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 138], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 139], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 140], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 141], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 142], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 143], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 144], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 145], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 146], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 147], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 148], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 149], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
]
example : cases9_112.all (fun (p, t, v) => evaluate rules9 p t == v) = true := by decide +kernel

private def cases9_128 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 67, 224, 150], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 151], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 152], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 153], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 154], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 155], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 156], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 157], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 158], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 159], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 160], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 161], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 162], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 163], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 164], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 165], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
]
example : cases9_128.all (fun (p, t, v) => evaluate rules9 p t == v) = true := by decide +kernel

private def cases9_144 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 67, 224, 166], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 167], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 168], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 169], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 170], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 171], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 171, 0], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 171, 111], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 171, 130], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 171, 141], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 171, 152], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 171, 163], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 171, 174], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 172], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 173], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 174], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
]
example : cases9_144.all (fun (p, t, v) => evaluate rules9 p t == v) = true := by decide +kernel

private def cases9_160 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 67, 224, 175], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 176], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 177], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 178], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 179], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 180], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 181], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 182], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 183], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 184], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 185], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 186], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 187], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 188], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 189], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 190], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
]
example : cases9_160.all (fun (p, t, v) => evaluate rules9 p t == v) = true := by decide +kernel

private def cases9_176 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 67, 224, 191], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 192], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 193], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 194], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 195], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 67, 224, 196], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 67, 224, 197], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 198], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 199], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 200], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 201], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 202], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 203], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 204], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 205], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 224, 206], .scotland, .noWholeAuthorityLocated),
]
example : cases9_176.all (fun (p, t, v) => evaluate rules9 p t == v) = true := by decide +kernel

private def cases9_192 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 67, 224, 0], .england, .noWholeAuthorityLocated),
]
example : cases9_192.all (fun (p, t, v) => evaluate rules9 p t == v) = true := by decide +kernel

-- asp/2010/17
private def rules10 : List (IndexedScope × PlainDate) := [
  -- ssi/2010/444/article/2
  (⟨[[208, 115, 78, 224, 49]], [], (some [.scotland]), .qualified⟩, ⟨2011, 1, 3, by decide +kernel⟩),
  -- ssi/2011/181/article/2
  (⟨[[208, 115, 78, 224, 60, 207]], [], (some [.scotland]), .qualified⟩, ⟨2011, 3, 20, by decide +kernel⟩),
  -- ssi/2011/339/article/2/a
  (⟨[[208, 115, 78, 224, 64]], [], (some [.scotland]), .whole⟩, ⟨2011, 10, 7, by decide +kernel⟩),
  -- ssi/2011/339/article/2/b
  (⟨[[208, 115, 78, 224, 65]], [], (some [.scotland]), .qualified⟩, ⟨2011, 10, 7, by decide +kernel⟩),
  -- ssi/2011/96/article/2/1
  (⟨[[208, 115, 78, 224, 43], [208, 115, 78, 224, 44], [208, 115, 78, 224, 46], [208, 115, 78, 224, 47], [208, 115, 78, 224, 50], [208, 115, 78, 224, 54], [208, 115, 78, 224, 55], [208, 115, 78, 224, 57], [208, 115, 78, 224, 58], [208, 115, 78, 224, 59, 0], [208, 115, 78, 224, 59, 111], [208, 115, 78, 224, 61], [208, 115, 78, 224, 63], [208, 115, 78, 224, 72], [208, 115, 78, 223, 111, 221, 111]], [], (some [.scotland]), .whole⟩, ⟨2011, 3, 1, by decide +kernel⟩),
  -- ssi/2011/96/article/2/1
  (⟨[[208, 115, 78, 224, 49]], [], (some [.scotland]), .remainder⟩, ⟨2011, 3, 1, by decide +kernel⟩),
  -- ssi/2011/96/article/2/2
  (⟨[[208, 115, 78, 224, 70]], [], (some [.scotland]), .qualified⟩, ⟨2011, 3, 1, by decide +kernel⟩),
  -- ssi/2011/96/article/2/1
  (⟨[[208, 115, 78, 224, 0], [208, 115, 78, 224, 111], [208, 115, 78, 224, 130, 111], [208, 115, 78, 224, 152, 0, 207], [208, 115, 78, 224, 152, 111], [208, 115, 78, 224, 152, 130], [208, 115, 78, 224, 163, 111], [208, 115, 78, 224, 174], [208, 115, 78, 224, 185], [208, 115, 78, 224, 196], [208, 115, 78, 224, 1], [208, 115, 78, 224, 12], [208, 115, 78, 224, 23], [208, 115, 78, 224, 56], [208, 115, 78, 224, 67], [208, 115, 78, 224, 78], [208, 115, 78, 224, 89, 0], [208, 115, 78, 224, 89, 111], [208, 115, 78, 224, 100], [208, 115, 78, 224, 132], [208, 115, 78, 224, 133], [208, 115, 78, 224, 134], [208, 115, 78, 224, 140], [208, 115, 78, 224, 148, 111], [208, 115, 78, 224, 149, 111], [208, 115, 78, 223, 111, 221, 163], [208, 115, 78, 223, 111, 221, 185], [208, 115, 78, 223, 111, 221, 196], [208, 115, 78, 223, 111, 221, 1]], [], (some [.scotland]), .whole⟩, ⟨2011, 4, 1, by decide +kernel⟩),
  -- ssi/2011/96/article/2/2
  (⟨[[208, 115, 78, 224, 141], [208, 115, 78, 224, 124], [208, 115, 78, 224, 125], [208, 115, 78, 224, 126], [208, 115, 78, 224, 128], [208, 115, 78, 224, 136], [208, 115, 78, 224, 137], [208, 115, 78, 224, 153], [208, 115, 78, 224, 154], [208, 115, 78, 224, 157], [208, 115, 78, 224, 172], [208, 115, 78, 224, 178, 130], [208, 115, 78, 224, 10, 130], [208, 115, 78, 224, 11, 141], [208, 115, 78, 224, 70]], [], (some [.scotland]), .qualified⟩, ⟨2011, 4, 1, by decide +kernel⟩),
  -- ssi/2011/96/article/2/1
  (⟨[[208, 115, 78, 224, 59, 130]], [], (some [.scotland]), .whole⟩, ⟨2011, 4, 4, by decide +kernel⟩),
  -- ssi/2011/96/article/2/1
  (⟨[[208, 115, 78, 224, 48]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 30, by decide +kernel⟩),
  -- ssi/2012/19/article/2/a
  (⟨[[208, 115, 78, 224, 60, 207]], [], (some [.scotland]), .qualified⟩, ⟨2012, 2, 22, by decide +kernel⟩),
  -- ssi/2012/19/article/2/b
  (⟨[[208, 115, 78, 224, 60, 209]], [], (some [.scotland]), .whole⟩, ⟨2012, 2, 22, by decide +kernel⟩),
  -- ssi/2012/19/article/2/c
  (⟨[[208, 115, 78, 224, 62, 207], [208, 115, 78, 224, 62, 209]], [], (some [.scotland]), .qualified⟩, ⟨2012, 2, 22, by decide +kernel⟩),
  -- ssi/2012/19/article/2/d
  (⟨[[208, 115, 78, 224, 62, 210]], [], (some [.scotland]), .whole⟩, ⟨2012, 2, 22, by decide +kernel⟩),
  -- ssi/2012/283/article/2
  (⟨[[208, 115, 78, 224, 51], [208, 115, 78, 224, 52]], [], (some [.scotland]), .whole⟩, ⟨2013, 4, 1, by decide +kernel⟩),
  -- ssi/2012/283/article/3
  (⟨[[208, 115, 78, 224, 65]], [], (some [.scotland]), .remainder⟩, ⟨2013, 6, 1, by decide +kernel⟩),
  -- ssi/2012/39/article/2/1
  (⟨[[208, 115, 78, 222, 0], [208, 115, 78, 224, 0], [208, 115, 78, 224, 111], [208, 115, 78, 224, 130], [208, 115, 78, 224, 141], [208, 115, 78, 224, 152], [208, 115, 78, 224, 163], [208, 115, 78, 224, 174], [208, 115, 78, 224, 185], [208, 115, 78, 224, 196], [208, 115, 78, 224, 1], [208, 115, 78, 224, 12], [208, 115, 78, 224, 23], [208, 115, 78, 224, 34], [208, 115, 78, 224, 45], [208, 115, 78, 224, 56], [208, 115, 78, 224, 67], [208, 115, 78, 224, 78], [208, 115, 78, 224, 89], [208, 115, 78, 224, 100], [208, 115, 78, 222, 111], [208, 115, 78, 224, 112], [208, 115, 78, 224, 121], [208, 115, 78, 224, 122], [208, 115, 78, 224, 123], [208, 115, 78, 224, 124], [208, 115, 78, 224, 125], [208, 115, 78, 224, 126], [208, 115, 78, 224, 127], [208, 115, 78, 224, 128], [208, 115, 78, 224, 129], [208, 115, 78, 224, 131], [208, 115, 78, 222, 130], [208, 115, 78, 224, 132], [208, 115, 78, 224, 133], [208, 115, 78, 224, 134], [208, 115, 78, 224, 135], [208, 115, 78, 224, 136], [208, 115, 78, 224, 137], [208, 115, 78, 224, 138], [208, 115, 78, 224, 139], [208, 115, 78, 224, 140], [208, 115, 78, 224, 142], [208, 115, 78, 224, 143], [208, 115, 78, 222, 141], [208, 115, 78, 224, 144], [208, 115, 78, 224, 145], [208, 115, 78, 224, 146], [208, 115, 78, 224, 147], [208, 115, 78, 224, 148], [208, 115, 78, 224, 149], [208, 115, 78, 224, 150], [208, 115, 78, 224, 151], [208, 115, 78, 224, 153], [208, 115, 78, 224, 154], [208, 115, 78, 222, 152], [208, 115, 78, 224, 155], [208, 115, 78, 224, 156], [208, 115, 78, 224, 157], [208, 115, 78, 224, 158], [208, 115, 78, 224, 159], [208, 115, 78, 224, 160], [208, 115, 78, 224, 161], [208, 115, 78, 224, 162], [208, 115, 78, 224, 164], [208, 115, 78, 224, 165], [208, 115, 78, 224, 166], [208, 115, 78, 224, 167], [208, 115, 78, 224, 168], [208, 115, 78, 224, 169], [208, 115, 78, 224, 170], [208, 115, 78, 224, 171], [208, 115, 78, 222, 163], [208, 115, 78, 224, 172], [208, 115, 78, 224, 173], [208, 115, 78, 224, 175], [208, 115, 78, 224, 176], [208, 115, 78, 224, 177], [208, 115, 78, 222, 174], [208, 115, 78, 224, 178], [208, 115, 78, 224, 179], [208, 115, 78, 224, 180], [208, 115, 78, 224, 181], [208, 115, 78, 224, 182], [208, 115, 78, 224, 183], [208, 115, 78, 224, 184], [208, 115, 78, 224, 186], [208, 115, 78, 224, 187], [208, 115, 78, 224, 188], [208, 115, 78, 224, 189], [208, 115, 78, 224, 190], [208, 115, 78, 224, 191], [208, 115, 78, 224, 192], [208, 115, 78, 224, 193], [208, 115, 78, 224, 194], [208, 115, 78, 224, 195], [208, 115, 78, 224, 197], [208, 115, 78, 224, 198], [208, 115, 78, 222, 185], [208, 115, 78, 224, 199], [208, 115, 78, 224, 200], [208, 115, 78, 224, 201], [208, 115, 78, 224, 202], [208, 115, 78, 224, 203], [208, 115, 78, 224, 204], [208, 115, 78, 224, 205], [208, 115, 78, 224, 206], [208, 115, 78, 224, 2], [208, 115, 78, 224, 3], [208, 115, 78, 224, 4], [208, 115, 78, 224, 5], [208, 115, 78, 224, 6], [208, 115, 78, 224, 7], [208, 115, 78, 224, 8], [208, 115, 78, 222, 196], [208, 115, 78, 224, 9], [208, 115, 78, 224, 10], [208, 115, 78, 224, 11], [208, 115, 78, 224, 13], [208, 115, 78, 224, 14], [208, 115, 78, 224, 15], [208, 115, 78, 222, 1], [208, 115, 78, 224, 16], [208, 115, 78, 224, 17], [208, 115, 78, 224, 18], [208, 115, 78, 224, 19], [208, 115, 78, 224, 20], [208, 115, 78, 224, 21], [208, 115, 78, 224, 22], [208, 115, 78, 224, 24], [208, 115, 78, 224, 25], [208, 115, 78, 224, 26], [208, 115, 78, 224, 27], [208, 115, 78, 224, 28], [208, 115, 78, 222, 12], [208, 115, 78, 224, 29], [208, 115, 78, 224, 30], [208, 115, 78, 224, 31], [208, 115, 78, 224, 32], [208, 115, 78, 224, 33], [208, 115, 78, 224, 35], [208, 115, 78, 224, 36], [208, 115, 78, 224, 37], [208, 115, 78, 224, 38], [208, 115, 78, 224, 39], [208, 115, 78, 224, 40], [208, 115, 78, 224, 41], [208, 115, 78, 222, 23], [208, 115, 78, 224, 42], [208, 115, 78, 222, 78], [208, 115, 78, 224, 66], [208, 115, 78, 224, 68], [208, 115, 78, 224, 69], [208, 115, 78, 224, 70], [208, 115, 78, 224, 71], [208, 115, 78, 224, 72], [208, 115, 78, 224, 73], [208, 115, 78, 224, 74], [208, 115, 78, 224, 75], [208, 115, 78, 223, 0], [208, 115, 78, 223, 111]], [[208, 115, 78, 222, 196], [208, 115, 78, 224, 13], [208, 115, 78, 224, 69], [208, 115, 78, 224, 71], [208, 115, 78, 224, 73], [208, 115, 78, 224, 74], [208, 115, 78, 224, 75]], (some [.scotland]), .remainder⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- ssi/2012/39/article/2/2
  (⟨[[208, 115, 78, 224, 13]], [], (some [.scotland]), .qualified⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- ssi/2012/91/article/2/a
  (⟨[[208, 115, 78, 224, 60]], [], (some [.scotland]), .remainder⟩, ⟨2012, 8, 1, by decide +kernel⟩),
  -- ssi/2012/91/article/2/b
  (⟨[[208, 115, 78, 224, 62]], [], (some [.scotland]), .remainder⟩, ⟨2012, 8, 1, by decide +kernel⟩),
]

private def cases10_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 78, 222, 0], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 222, 1], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 222, 12], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 222, 23], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 222, 78], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 222, 111], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 222, 130], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 222, 141], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 222, 152], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 222, 163], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 222, 174], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 222, 185], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 222, 196], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 78, 223, 0], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 223, 111], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 223, 111, 221, 1], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
]
example : cases10_0.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

private def cases10_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 78, 223, 111, 221, 111], .scotland, (.wholeStarted ⟨2011, 3, 1, by decide +kernel⟩)),
  ([208, 115, 78, 223, 111, 221, 163], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 223, 111, 221, 185], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 223, 111, 221, 196], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 0], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 1], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 2], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 3], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 4], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 5], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 6], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 7], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 8], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 9], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 10], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 10, 130], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
]
example : cases10_16.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

private def cases10_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 78, 224, 11], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 11, 141], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 12], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 13], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 78, 224, 14], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 15], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 16], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 17], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 18], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 19], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 20], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 21], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 22], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 23], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 24], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 25], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
]
example : cases10_32.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

private def cases10_48 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 78, 224, 26], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 27], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 28], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 29], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 30], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 31], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 32], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 33], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 34], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 35], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 36], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 37], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 38], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 39], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 40], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 41], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
]
example : cases10_48.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

private def cases10_64 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 78, 224, 42], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 43], .scotland, (.wholeStarted ⟨2011, 3, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 44], .scotland, (.wholeStarted ⟨2011, 3, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 45], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 46], .scotland, (.wholeStarted ⟨2011, 3, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 47], .scotland, (.wholeStarted ⟨2011, 3, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 48], .scotland, (.wholeStarted ⟨2011, 6, 30, by decide +kernel⟩)),
  ([208, 115, 78, 224, 49], .scotland, (.fullyStartedBy ⟨2011, 3, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 50], .scotland, (.wholeStarted ⟨2011, 3, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 51], .scotland, (.wholeStarted ⟨2013, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 52], .scotland, (.wholeStarted ⟨2013, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 53], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 78, 224, 54], .scotland, (.wholeStarted ⟨2011, 3, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 55], .scotland, (.wholeStarted ⟨2011, 3, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 56], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 57], .scotland, (.wholeStarted ⟨2011, 3, 1, by decide +kernel⟩)),
]
example : cases10_64.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

private def cases10_80 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 78, 224, 58], .scotland, (.wholeStarted ⟨2011, 3, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 59], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 78, 224, 59, 0], .scotland, (.wholeStarted ⟨2011, 3, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 59, 111], .scotland, (.wholeStarted ⟨2011, 3, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 59, 130], .scotland, (.wholeStarted ⟨2011, 4, 4, by decide +kernel⟩)),
  ([208, 115, 78, 224, 60], .scotland, (.fullyStartedBy ⟨2012, 8, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 60, 207], .scotland, (.fullyStartedBy ⟨2012, 8, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 60, 209], .scotland, (.wholeStarted ⟨2012, 2, 22, by decide +kernel⟩)),
  ([208, 115, 78, 224, 61], .scotland, (.wholeStarted ⟨2011, 3, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 62], .scotland, (.fullyStartedBy ⟨2012, 8, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 62, 207], .scotland, (.fullyStartedBy ⟨2012, 8, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 62, 209], .scotland, (.fullyStartedBy ⟨2012, 8, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 62, 210], .scotland, (.wholeStarted ⟨2012, 2, 22, by decide +kernel⟩)),
  ([208, 115, 78, 224, 63], .scotland, (.wholeStarted ⟨2011, 3, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 64], .scotland, (.wholeStarted ⟨2011, 10, 7, by decide +kernel⟩)),
  ([208, 115, 78, 224, 65], .scotland, (.fullyStartedBy ⟨2013, 6, 1, by decide +kernel⟩)),
]
example : cases10_80.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

private def cases10_96 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 78, 224, 66], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 67], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 68], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 69], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 78, 224, 70], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 71], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 78, 224, 72], .scotland, (.wholeStarted ⟨2011, 3, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 73], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 78, 224, 74], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 78, 224, 75], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 78, 224, 78], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 89], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 89, 0], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 89, 111], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 100], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 111], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
]
example : cases10_96.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

private def cases10_112 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 78, 224, 112], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 121], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 122], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 123], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 124], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 125], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 126], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 127], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 128], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 129], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 130], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 130, 111], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 131], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 132], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 133], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 134], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
]
example : cases10_112.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

private def cases10_128 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 78, 224, 135], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 136], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 137], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 138], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 139], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 140], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 141], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 142], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 143], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 144], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 145], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 146], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 147], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 148], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 148, 111], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 149], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
]
example : cases10_128.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

private def cases10_144 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 78, 224, 149, 111], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 150], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 151], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 152], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 152, 0, 207], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 152, 111], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 152, 130], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 153], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 154], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 155], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 156], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 157], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 158], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 159], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 160], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 161], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
]
example : cases10_144.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

private def cases10_160 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 78, 224, 162], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 163], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 163, 111], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 164], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 165], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 166], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 167], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 168], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 169], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 170], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 171], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 172], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 173], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 174], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 175], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 176], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
]
example : cases10_160.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

private def cases10_176 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 78, 224, 177], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 178], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 178, 130], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 179], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 180], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 181], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 182], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 183], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 184], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 185], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 186], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 187], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 188], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 189], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 190], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 191], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
]
example : cases10_176.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

private def cases10_192 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 78, 224, 192], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 193], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 194], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 195], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 196], .scotland, (.wholeStarted ⟨2011, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 197], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 198], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 199], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 200], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 201], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 202], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 203], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 204], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 205], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 206], .scotland, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 78, 224, 0], .england, .noWholeAuthorityLocated),
]
example : cases10_192.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

-- asp/2010/18
private def rules11 : List (IndexedScope × PlainDate) := [
  -- ssi/2011/149/article/2/1
  (⟨[[208, 115, 89, 224, 111], [208, 115, 89, 224, 130], [208, 115, 89, 224, 141], [208, 115, 89, 224, 152], [208, 115, 89, 224, 163], [208, 115, 89, 224, 174], [208, 115, 89, 224, 185], [208, 115, 89, 224, 1], [208, 115, 89, 224, 12, 0], [208, 115, 89, 224, 12, 111, 209], [208, 115, 89, 224, 12, 152], [208, 115, 89, 224, 12, 163], [208, 115, 89, 224, 12, 174], [208, 115, 89, 224, 34], [208, 115, 89, 224, 45], [208, 115, 89, 224, 56], [208, 115, 89, 224, 67]], [], (some [.scotland]), .whole⟩, ⟨2011, 10, 1, by decide +kernel⟩),
  -- ssi/2011/149/article/2/2
  (⟨[[208, 115, 89, 224, 196], [208, 115, 89, 224, 12, 111, 207], [208, 115, 89, 224, 12, 130], [208, 115, 89, 224, 12, 141]], [], (some [.scotland]), .qualified⟩, ⟨2011, 10, 1, by decide +kernel⟩),
  -- ssi/2011/149/article/2/1
  (⟨[[208, 115, 89, 224, 23]], [], (some [.scotland]), .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
]

private def cases11_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 89, 224, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 89, 224, 1], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 12], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 89, 224, 12, 0], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 12, 111], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 89, 224, 12, 111, 207], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 89, 224, 12, 111, 207, 216], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 89, 224, 12, 111, 209], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 12, 111, 209, 216], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 12, 130], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 89, 224, 12, 141], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 89, 224, 12, 152], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 12, 163], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 12, 174], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 23], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 34], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
]
example : cases11_0.all (fun (p, t, v) => evaluate rules11 p t == v) = true := by decide +kernel

private def cases11_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 89, 224, 45], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 56], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 67], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 78], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 89, 224, 89], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 89, 224, 111], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 130], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 141], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 152], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 163], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 174], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 185], .scotland, (.wholeStarted ⟨2011, 10, 1, by decide +kernel⟩)),
  ([208, 115, 89, 224, 196], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 89, 224, 0], .england, .noWholeAuthorityLocated),
]
example : cases11_16.all (fun (p, t, v) => evaluate rules11 p t == v) = true := by decide +kernel
