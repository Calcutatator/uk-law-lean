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

-- asp/2011/1
private def rules0 : List (IndexedScope × PlainDate) := [
  -- ssi/2011/111/article/2/1
  (⟨[[208, 115, 0, 220, 111], [208, 115, 0, 220, 1], [208, 115, 0, 220, 12], [208, 115, 0, 220, 23], [208, 115, 0, 220, 34], [208, 115, 0, 219, 0, 217, 0], [208, 115, 0, 219, 0, 217, 111], [208, 115, 0, 219, 0, 217, 130], [208, 115, 0, 219, 0, 217, 141], [208, 115, 0, 219, 0, 217, 152], [208, 115, 0, 219, 0, 217, 163], [208, 115, 0, 219, 0, 217, 174], [208, 115, 0, 219, 0, 217, 185, 0], [208, 115, 0, 219, 0, 217, 185, 111], [208, 115, 0, 219, 0, 217, 185, 130], [208, 115, 0, 219, 0, 217, 185, 141], [208, 115, 0, 219, 0, 217, 185, 152], [208, 115, 0, 219, 0, 217, 185, 163], [208, 115, 0, 219, 0, 217, 185, 185], [208, 115, 0, 219, 0, 217, 185, 196], [208, 115, 0, 219, 0, 217, 185, 1], [208, 115, 0, 219, 0, 217, 196], [208, 115, 0, 219, 0, 217, 12], [208, 115, 0, 219, 0, 217, 56, 0], [208, 115, 0, 219, 0, 217, 56, 111], [208, 115, 0, 219, 0, 217, 56, 130], [208, 115, 0, 219, 0, 217, 56, 141], [208, 115, 0, 219, 0, 217, 56, 152], [208, 115, 0, 219, 0, 217, 67], [208, 115, 0, 219, 0, 217, 78, 0], [208, 115, 0, 219, 0, 217, 89], [208, 115, 0, 219, 0, 217, 100], [208, 115, 0, 219, 0, 217, 112], [208, 115, 0, 219, 0, 217, 121], [208, 115, 0, 219, 0, 217, 122], [208, 115, 0, 219, 0, 217, 123], [208, 115, 0, 219, 0, 217, 124], [208, 115, 0, 219, 0, 217, 125]], [], (some [.scotland]), .whole⟩, ⟨2011, 4, 18, by decide +kernel⟩),
  -- ssi/2011/111/article/2/1
  (⟨[[208, 115, 0, 220, 130]], [], (some [.scotland]), .qualified⟩, ⟨2011, 4, 18, by decide +kernel⟩),
  -- ssi/2011/8/article/2/a
  (⟨[[208, 115, 0, 220, 0]], [], (some [.scotland]), .whole⟩, ⟨2011, 1, 19, by decide +kernel⟩),
  -- ssi/2011/8/article/2/b
  (⟨[[208, 115, 0, 219, 0, 217, 185, 174]], [], (some [.scotland]), .whole⟩, ⟨2011, 1, 19, by decide +kernel⟩),
  -- ssi/2012/1/article/2/1
  (⟨[[208, 115, 0, 220, 102]], [], (some [.scotland]), .qualified⟩, ⟨2012, 1, 31, by decide +kernel⟩),
  -- ssi/2012/1/article/2/1
  (⟨[[208, 115, 0, 220, 102]], [], (some [.scotland]), .qualified⟩, ⟨2012, 3, 26, by decide +kernel⟩),
  -- ssi/2012/1/article/2/2
  (⟨[[208, 115, 0, 220, 117, 0]], [], (some [.scotland]), .qualified⟩, ⟨2012, 1, 31, by decide +kernel⟩),
  -- ssi/2012/23/article/2
  (⟨[[208, 115, 0, 220, 133]], [], (some [.scotland]), .whole⟩, ⟨2012, 2, 13, by decide +kernel⟩),
  -- ssi/2012/246/article/2/1
  (⟨[[208, 115, 0, 220, 130], [208, 115, 0, 220, 141]], [], (some [.scotland]), .qualified⟩, ⟨2012, 9, 19, by decide +kernel⟩),
  -- ssi/2012/246/article/2/1
  (⟨[[208, 115, 0, 219, 0, 217, 1, 0], [208, 115, 0, 219, 0, 217, 1, 130], [208, 115, 0, 219, 0, 217, 1, 163], [208, 115, 0, 219, 0, 217, 23, 0], [208, 115, 0, 219, 0, 217, 23, 111], [208, 115, 0, 219, 0, 217, 23, 130], [208, 115, 0, 219, 0, 217, 23, 174], [208, 115, 0, 219, 0, 217, 34, 0], [208, 115, 0, 219, 0, 217, 34, 111], [208, 115, 0, 219, 0, 217, 34, 130], [208, 115, 0, 219, 0, 217, 34, 141], [208, 115, 0, 219, 0, 217, 34, 174], [208, 115, 0, 219, 0, 217, 45, 111], [208, 115, 0, 219, 0, 217, 45, 163], [208, 115, 0, 219, 0, 217, 45, 174], [208, 115, 0, 219, 0, 217, 45, 185], [208, 115, 0, 219, 111, 217, 0, 0], [208, 115, 0, 219, 111, 217, 141]], [], (some [.scotland]), .whole⟩, ⟨2012, 9, 19, by decide +kernel⟩),
  -- ssi/2012/252/article/2
  (⟨[[208, 115, 0, 219, 0, 217, 1, 111, 207]], [], (some [.scotland]), .whole⟩, ⟨2012, 9, 19, by decide +kernel⟩),
  -- ssi/2013/190/article/2/1
  (⟨[[208, 115, 0, 220, 117, 0], [208, 115, 0, 219, 152, 217, 111, 185]], [], (some [.scotland]), .qualified⟩, ⟨2013, 6, 12, by decide +kernel⟩),
  -- ssi/2013/195/article/2/1
  (⟨[[208, 115, 0, 220, 0], [208, 115, 0, 220, 111], [208, 115, 0, 220, 130], [208, 115, 0, 220, 141], [208, 115, 0, 220, 152], [208, 115, 0, 220, 163], [208, 115, 0, 220, 174], [208, 115, 0, 220, 185], [208, 115, 0, 220, 196], [208, 115, 0, 220, 1], [208, 115, 0, 220, 12], [208, 115, 0, 220, 23], [208, 115, 0, 220, 34], [208, 115, 0, 220, 45], [208, 115, 0, 220, 56], [208, 115, 0, 220, 67], [208, 115, 0, 220, 78], [208, 115, 0, 220, 89], [208, 115, 0, 220, 100], [208, 115, 0, 220, 112], [208, 115, 0, 220, 121], [208, 115, 0, 220, 122], [208, 115, 0, 220, 123], [208, 115, 0, 220, 124], [208, 115, 0, 220, 125], [208, 115, 0, 220, 126], [208, 115, 0, 220, 127], [208, 115, 0, 220, 128], [208, 115, 0, 220, 129], [208, 115, 0, 220, 131], [208, 115, 0, 220, 132], [208, 115, 0, 220, 133], [208, 115, 0, 220, 134], [208, 115, 0, 220, 135], [208, 115, 0, 220, 136], [208, 115, 0, 220, 137], [208, 115, 0, 220, 138], [208, 115, 0, 220, 139], [208, 115, 0, 220, 140], [208, 115, 0, 220, 142], [208, 115, 0, 220, 143], [208, 115, 0, 220, 144], [208, 115, 0, 220, 145], [208, 115, 0, 220, 146], [208, 115, 0, 220, 147], [208, 115, 0, 220, 148], [208, 115, 0, 220, 149], [208, 115, 0, 220, 150], [208, 115, 0, 220, 151], [208, 115, 0, 220, 153], [208, 115, 0, 220, 154], [208, 115, 0, 220, 155], [208, 115, 0, 220, 156], [208, 115, 0, 220, 157], [208, 115, 0, 220, 158], [208, 115, 0, 220, 159], [208, 115, 0, 220, 160], [208, 115, 0, 220, 161], [208, 115, 0, 220, 162], [208, 115, 0, 220, 164], [208, 115, 0, 220, 165], [208, 115, 0, 220, 166], [208, 115, 0, 220, 167], [208, 115, 0, 220, 168], [208, 115, 0, 220, 169], [208, 115, 0, 220, 170], [208, 115, 0, 220, 171], [208, 115, 0, 220, 172], [208, 115, 0, 220, 173], [208, 115, 0, 220, 175], [208, 115, 0, 220, 176], [208, 115, 0, 220, 177], [208, 115, 0, 220, 178], [208, 115, 0, 220, 179], [208, 115, 0, 220, 180], [208, 115, 0, 220, 181], [208, 115, 0, 220, 182], [208, 115, 0, 220, 183], [208, 115, 0, 220, 184], [208, 115, 0, 220, 186], [208, 115, 0, 220, 187], [208, 115, 0, 220, 188], [208, 115, 0, 220, 189], [208, 115, 0, 220, 190], [208, 115, 0, 220, 191], [208, 115, 0, 220, 192], [208, 115, 0, 220, 193], [208, 115, 0, 220, 194], [208, 115, 0, 220, 195], [208, 115, 0, 220, 197], [208, 115, 0, 220, 198], [208, 115, 0, 220, 199], [208, 115, 0, 220, 200], [208, 115, 0, 220, 201], [208, 115, 0, 220, 202], [208, 115, 0, 220, 203], [208, 115, 0, 220, 204], [208, 115, 0, 220, 205], [208, 115, 0, 220, 206], [208, 115, 0, 220, 2], [208, 115, 0, 220, 3], [208, 115, 0, 220, 4], [208, 115, 0, 220, 5], [208, 115, 0, 220, 6], [208, 115, 0, 220, 7], [208, 115, 0, 220, 8], [208, 115, 0, 220, 9], [208, 115, 0, 220, 10], [208, 115, 0, 220, 11], [208, 115, 0, 220, 13], [208, 115, 0, 220, 14], [208, 115, 0, 220, 15], [208, 115, 0, 220, 16], [208, 115, 0, 220, 17], [208, 115, 0, 220, 18], [208, 115, 0, 220, 19], [208, 115, 0, 220, 20], [208, 115, 0, 220, 21], [208, 115, 0, 220, 22], [208, 115, 0, 220, 24], [208, 115, 0, 220, 25], [208, 115, 0, 220, 27], [208, 115, 0, 220, 28], [208, 115, 0, 220, 29], [208, 115, 0, 220, 30], [208, 115, 0, 220, 31], [208, 115, 0, 220, 32], [208, 115, 0, 220, 33], [208, 115, 0, 220, 35], [208, 115, 0, 220, 36], [208, 115, 0, 220, 37], [208, 115, 0, 220, 38], [208, 115, 0, 220, 39], [208, 115, 0, 220, 40], [208, 115, 0, 220, 41], [208, 115, 0, 220, 42], [208, 115, 0, 220, 43], [208, 115, 0, 220, 44], [208, 115, 0, 220, 46], [208, 115, 0, 220, 47], [208, 115, 0, 220, 48], [208, 115, 0, 220, 49], [208, 115, 0, 220, 50], [208, 115, 0, 220, 51], [208, 115, 0, 220, 52], [208, 115, 0, 220, 53], [208, 115, 0, 220, 54], [208, 115, 0, 220, 55], [208, 115, 0, 220, 57], [208, 115, 0, 220, 58], [208, 115, 0, 220, 59], [208, 115, 0, 220, 60], [208, 115, 0, 220, 61], [208, 115, 0, 220, 62], [208, 115, 0, 220, 63], [208, 115, 0, 220, 64], [208, 115, 0, 220, 65], [208, 115, 0, 220, 66], [208, 115, 0, 220, 68], [208, 115, 0, 220, 69], [208, 115, 0, 220, 70], [208, 115, 0, 220, 71], [208, 115, 0, 220, 72], [208, 115, 0, 220, 73], [208, 115, 0, 220, 74], [208, 115, 0, 220, 75], [208, 115, 0, 220, 76], [208, 115, 0, 220, 77], [208, 115, 0, 220, 79], [208, 115, 0, 220, 80], [208, 115, 0, 220, 81], [208, 115, 0, 220, 82], [208, 115, 0, 220, 83], [208, 115, 0, 220, 84], [208, 115, 0, 220, 85], [208, 115, 0, 220, 86], [208, 115, 0, 220, 87], [208, 115, 0, 220, 88], [208, 115, 0, 220, 90], [208, 115, 0, 220, 91], [208, 115, 0, 220, 92], [208, 115, 0, 220, 93], [208, 115, 0, 220, 94], [208, 115, 0, 220, 95], [208, 115, 0, 220, 96], [208, 115, 0, 220, 99], [208, 115, 0, 220, 101], [208, 115, 0, 220, 102], [208, 115, 0, 220, 103], [208, 115, 0, 219, 0], [208, 115, 0, 219, 111], [208, 115, 0, 219, 130], [208, 115, 0, 219, 141], [208, 115, 0, 219, 152]], [[208, 115, 0, 219, 152, 217, 111, 1]], (some [.scotland]), .remainder⟩, ⟨2013, 6, 24, by decide +kernel⟩),
  -- ssi/2013/195/article/2/1
  (⟨[[208, 115, 0, 220, 117, 0], [208, 115, 0, 220, 117, 111], [208, 115, 0, 219, 152, 217, 111, 1], [208, 115, 0, 219, 163]], [], (some [.scotland]), .qualified⟩, ⟨2013, 6, 24, by decide +kernel⟩),
  -- ssi/2013/98/article/2/1
  (⟨[[208, 115, 0, 220, 130], [208, 115, 0, 220, 141]], [], (some [.scotland]), .qualified⟩, ⟨2013, 3, 31, by decide +kernel⟩),
  -- ssi/2013/98/article/2/1
  (⟨[[208, 115, 0, 220, 163], [208, 115, 0, 219, 0, 217, 1, 111, 209], [208, 115, 0, 219, 0, 217, 1, 141], [208, 115, 0, 219, 0, 217, 1, 152], [208, 115, 0, 219, 0, 217, 1, 174], [208, 115, 0, 219, 0, 217, 1, 185], [208, 115, 0, 219, 0, 217, 1, 196], [208, 115, 0, 219, 0, 217, 23, 141], [208, 115, 0, 219, 0, 217, 23, 152], [208, 115, 0, 219, 0, 217, 23, 163], [208, 115, 0, 219, 0, 217, 45, 0], [208, 115, 0, 219, 0, 217, 45, 130], [208, 115, 0, 219, 0, 217, 45, 141], [208, 115, 0, 219, 0, 217, 45, 152], [208, 115, 0, 219, 0, 217, 78, 111], [208, 115, 0, 219, 111, 217, 0, 111], [208, 115, 0, 219, 111, 217, 0, 130], [208, 115, 0, 219, 111, 217, 0, 141], [208, 115, 0, 219, 111, 217, 0, 152], [208, 115, 0, 219, 111, 217, 0, 163], [208, 115, 0, 219, 111, 217, 130]], [], (some [.scotland]), .whole⟩, ⟨2013, 3, 31, by decide +kernel⟩),
  -- ssi/2020/243/article/2/a
  (⟨[[208, 115, 0, 220, 26, 141], [208, 115, 0, 220, 26, 152], [208, 115, 0, 220, 26, 163], [208, 115, 0, 220, 26, 174]], [], (some [.scotland]), .whole⟩, ⟨2020, 9, 7, by decide +kernel⟩),
  -- ssi/2020/243/article/2/b
  (⟨[[208, 115, 0, 220, 26, 0], [208, 115, 0, 220, 26, 111], [208, 115, 0, 220, 26, 130]], [], (some [.scotland]), .whole⟩, ⟨2020, 11, 21, by decide +kernel⟩),
]

private def cases0_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 219, 0], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 0], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 1, 0], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 1, 111, 207], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 1, 111, 209], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 1, 130], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 1, 141], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 1, 152], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 1, 163], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 1, 174], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 1, 185], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 1, 196], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 12], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 23, 0], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 23, 111], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 23, 130], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
]
example : cases0_0.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 219, 0, 217, 23, 141], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 23, 152], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 23, 163], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 23, 174], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 34, 0], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 34, 111], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 34, 130], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 34, 141], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 34, 174], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 45, 0], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 45, 111], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 45, 130], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 45, 141], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 45, 152], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 45, 163], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 45, 174], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
]
example : cases0_16.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 219, 0, 217, 45, 185], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 56, 0], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 56, 111], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 56, 130], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 56, 141], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 56, 152], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 56, 163], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 67], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 78, 0], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 78, 111], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 89], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 100], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 111], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 112], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 121], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 122], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
]
example : cases0_32.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_48 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 219, 0, 217, 123], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 124], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 125], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 130], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 141], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 152], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 163], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 174], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 185, 0], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 185, 1], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 185, 111], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 185, 130], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 185, 141], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 185, 152], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 185, 163], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 185, 174], .scotland, (.wholeStarted ⟨2011, 1, 19, by decide +kernel⟩)),
]
example : cases0_48.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_64 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 219, 0, 217, 185, 185], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 185, 196], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 0, 217, 196], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 219, 111], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 219, 111, 217, 0, 0], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 111, 217, 0, 111], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 111, 217, 0, 130], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 111, 217, 0, 141], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 111, 217, 0, 152], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 111, 217, 0, 163], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 111, 217, 130], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 219, 111, 217, 141], .scotland, (.wholeStarted ⟨2012, 9, 19, by decide +kernel⟩)),
  ([208, 115, 0, 219, 130], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 219, 141], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 219, 152], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 219, 152, 217, 111, 1], .scotland, .noWholeAuthorityLocated),
]
example : cases0_64.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_80 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 219, 152, 217, 111, 185], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 219, 163], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 0], .scotland, (.wholeStarted ⟨2011, 1, 19, by decide +kernel⟩)),
  ([208, 115, 0, 220, 1], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 220, 2], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 3], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 4], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 5], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 6], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 7], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 8], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 9], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 10], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 11], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 12], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 220, 13], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
]
example : cases0_80.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_96 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 220, 14], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 15], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 16], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 17], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 18], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 19], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 20], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 21], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 22], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 23], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 220, 24], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 25], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 26], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 26, 0], .scotland, (.wholeStarted ⟨2020, 11, 21, by decide +kernel⟩)),
  ([208, 115, 0, 220, 26, 111], .scotland, (.wholeStarted ⟨2020, 11, 21, by decide +kernel⟩)),
  ([208, 115, 0, 220, 26, 130], .scotland, (.wholeStarted ⟨2020, 11, 21, by decide +kernel⟩)),
]
example : cases0_96.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_112 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 220, 26, 141], .scotland, (.wholeStarted ⟨2020, 9, 7, by decide +kernel⟩)),
  ([208, 115, 0, 220, 26, 152], .scotland, (.wholeStarted ⟨2020, 9, 7, by decide +kernel⟩)),
  ([208, 115, 0, 220, 26, 163], .scotland, (.wholeStarted ⟨2020, 9, 7, by decide +kernel⟩)),
  ([208, 115, 0, 220, 26, 174], .scotland, (.wholeStarted ⟨2020, 9, 7, by decide +kernel⟩)),
  ([208, 115, 0, 220, 27], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 28], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 29], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 30], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 31], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 32], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 33], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 34], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 220, 35], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 36], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 37], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 38], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
]
example : cases0_112.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_128 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 220, 39], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 40], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 41], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 42], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 43], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 44], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 45], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 46], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 47], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 48], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 49], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 50], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 51], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 52], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 53], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 54], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
]
example : cases0_128.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_144 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 220, 55], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 56], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 57], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 58], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 59], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 60], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 61], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 62], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 63], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 64], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 65], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 66], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 67], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 68], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 69], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 70], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
]
example : cases0_144.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_160 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 220, 71], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 72], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 73], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 74], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 75], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 76], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 77], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 78], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 79], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 80], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 81], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 82], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 83], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 84], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 85], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 86], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
]
example : cases0_160.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_176 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 220, 87], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 88], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 89], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 90], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 91], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 92], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 93], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 94], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 95], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 96], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 97], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 98], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 99], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 100], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 101], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 102], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
]
example : cases0_176.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_192 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 220, 103], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 104], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 105], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 106], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 107], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 108], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 109], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 110], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 111], .scotland, (.wholeStarted ⟨2011, 4, 18, by decide +kernel⟩)),
  ([208, 115, 0, 220, 112], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 113], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 114], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 116], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 117], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 117, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 117, 111], .scotland, .noWholeAuthorityLocated),
]
example : cases0_192.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_208 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 220, 118], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 119], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 120], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 0, 220, 121], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 122], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 123], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 124], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 125], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 126], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 127], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 128], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 129], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 130], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 131], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 132], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 133], .scotland, (.wholeStarted ⟨2012, 2, 13, by decide +kernel⟩)),
]
example : cases0_208.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_224 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 220, 134], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 135], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 136], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 137], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 138], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 139], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 140], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 141], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 142], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 143], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 144], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 145], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 146], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 147], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 148], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 149], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
]
example : cases0_224.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_240 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 220, 150], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 151], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 152], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 153], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 154], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 155], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 156], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 157], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 158], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 159], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 160], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 161], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 162], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 163], .scotland, (.wholeStarted ⟨2013, 3, 31, by decide +kernel⟩)),
  ([208, 115, 0, 220, 164], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 165], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
]
example : cases0_240.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_256 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 220, 166], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 167], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 168], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 169], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 170], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 171], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 172], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 173], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 174], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 175], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 176], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 177], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 178], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 179], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 180], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 181], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
]
example : cases0_256.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_272 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 220, 182], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 183], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 184], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 185], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 186], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 187], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 188], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 189], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 190], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 191], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 192], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 193], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 194], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 195], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 196], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 197], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
]
example : cases0_272.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_288 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 0, 220, 198], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 199], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 200], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 201], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 202], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 203], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 204], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 205], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 206], .scotland, (.fullyStartedBy ⟨2013, 6, 24, by decide +kernel⟩)),
  ([208, 115, 0, 220, 0], .england, .noWholeAuthorityLocated),
]
example : cases0_288.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

-- asp/2011/2
private def rules1 : List (IndexedScope × PlainDate) := [
  -- ssi/2011/38/article/2
  (⟨[[208, 115, 111, 218, 130], [208, 115, 111, 220, 121], [208, 115, 111, 220, 122], [208, 115, 111, 220, 123], [208, 115, 111, 220, 124], [208, 115, 111, 220, 125], [208, 115, 111, 220, 126], [208, 115, 111, 220, 127], [208, 115, 111, 220, 128], [208, 115, 111, 220, 129], [208, 115, 111, 218, 141], [208, 115, 111, 220, 131], [208, 115, 111, 220, 132], [208, 115, 111, 220, 133], [208, 115, 111, 220, 134], [208, 115, 111, 220, 135], [208, 115, 111, 220, 136], [208, 115, 111, 220, 137], [208, 115, 111, 218, 152], [208, 115, 111, 220, 138], [208, 115, 111, 220, 139], [208, 115, 111, 220, 140], [208, 115, 111, 220, 142], [208, 115, 111, 220, 143], [208, 115, 111, 220, 144], [208, 115, 111, 220, 145], [208, 115, 111, 220, 146], [208, 115, 111, 220, 147], [208, 115, 111, 220, 148], [208, 115, 111, 218, 163], [208, 115, 111, 220, 149], [208, 115, 111, 220, 150], [208, 115, 111, 220, 151], [208, 115, 111, 220, 153], [208, 115, 111, 220, 154], [208, 115, 111, 220, 155], [208, 115, 111, 220, 156], [208, 115, 111, 220, 157], [208, 115, 111, 220, 158], [208, 115, 111, 220, 159]], [], (some [.scotland]), .whole⟩, ⟨2011, 2, 3, by decide +kernel⟩),
  -- ssi/2011/38/article/2
  (⟨[[208, 115, 111, 220, 177], [208, 115, 111, 220, 178], [208, 115, 111, 220, 179], [208, 115, 111, 220, 180], [208, 115, 111, 220, 181], [208, 115, 111, 220, 183]], [], (some [.scotland]), .remainder⟩, ⟨2011, 2, 3, by decide +kernel⟩),
  -- ssi/2011/38/article/2
  (⟨[[208, 115, 111, 218, 0], [208, 115, 111, 220, 0], [208, 115, 111, 220, 111], [208, 115, 111, 220, 130], [208, 115, 111, 220, 141], [208, 115, 111, 220, 152], [208, 115, 111, 220, 163], [208, 115, 111, 220, 174], [208, 115, 111, 220, 185], [208, 115, 111, 220, 196], [208, 115, 111, 220, 1], [208, 115, 111, 218, 111], [208, 115, 111, 220, 12], [208, 115, 111, 220, 23], [208, 115, 111, 220, 34], [208, 115, 111, 220, 45], [208, 115, 111, 220, 56], [208, 115, 111, 220, 67], [208, 115, 111, 220, 78], [208, 115, 111, 220, 89], [208, 115, 111, 220, 100], [208, 115, 111, 220, 112], [208, 115, 111, 218, 174], [208, 115, 111, 220, 160], [208, 115, 111, 220, 161], [208, 115, 111, 220, 162], [208, 115, 111, 220, 164], [208, 115, 111, 220, 165], [208, 115, 111, 218, 185], [208, 115, 111, 220, 166], [208, 115, 111, 220, 167], [208, 115, 111, 220, 168], [208, 115, 111, 220, 169], [208, 115, 111, 218, 196], [208, 115, 111, 220, 170], [208, 115, 111, 220, 171], [208, 115, 111, 220, 172], [208, 115, 111, 220, 173], [208, 115, 111, 220, 175], [208, 115, 111, 220, 176]], [], (some [.scotland]), .whole⟩, ⟨2011, 3, 18, by decide +kernel⟩),
]

private def cases1_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 111, 218, 0], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 218, 111], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 218, 130], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 218, 141], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 218, 152], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 218, 163], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 218, 174], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 218, 185], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 218, 196], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 219, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 111, 220, 0], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 1], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 12], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 23], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 34], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 45], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
]
example : cases1_0.all (fun (p, t, v) => evaluate rules1 p t == v) = true := by decide +kernel

private def cases1_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 111, 220, 56], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 67], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 78], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 89], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 100], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 111], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 112], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 121], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 122], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 123], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 124], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 125], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 126], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 127], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 128], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 129], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
]
example : cases1_16.all (fun (p, t, v) => evaluate rules1 p t == v) = true := by decide +kernel

private def cases1_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 111, 220, 130], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 131], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 132], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 133], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 134], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 135], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 136], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 137], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 138], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 139], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 140], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 141], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 142], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 143], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 144], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 145], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
]
example : cases1_32.all (fun (p, t, v) => evaluate rules1 p t == v) = true := by decide +kernel

private def cases1_48 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 111, 220, 146], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 147], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 148], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 149], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 150], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 151], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 152], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 153], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 154], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 155], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 156], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 157], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 158], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 159], .scotland, (.wholeStarted ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 160], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 161], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
]
example : cases1_48.all (fun (p, t, v) => evaluate rules1 p t == v) = true := by decide +kernel

private def cases1_64 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 111, 220, 162], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 163], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 164], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 165], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 166], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 167], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 168], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 169], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 170], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 171], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 172], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 173], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 174], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 175], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 176], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 177], .scotland, (.fullyStartedBy ⟨2011, 2, 3, by decide +kernel⟩)),
]
example : cases1_64.all (fun (p, t, v) => evaluate rules1 p t == v) = true := by decide +kernel

private def cases1_80 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 111, 220, 178], .scotland, (.fullyStartedBy ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 179], .scotland, (.fullyStartedBy ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 180], .scotland, (.fullyStartedBy ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 181], .scotland, (.fullyStartedBy ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 182], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 111, 220, 183], .scotland, (.fullyStartedBy ⟨2011, 2, 3, by decide +kernel⟩)),
  ([208, 115, 111, 220, 184], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 111, 220, 185], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 186], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 111, 220, 187], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 111, 220, 196], .scotland, (.wholeStarted ⟨2011, 3, 18, by decide +kernel⟩)),
  ([208, 115, 111, 220, 0], .england, .noWholeAuthorityLocated),
]
example : cases1_80.all (fun (p, t, v) => evaluate rules1 p t == v) = true := by decide +kernel

-- asp/2011/3
private def rules2 : List (IndexedScope × PlainDate) := [
  -- ssi/2011/174/article/2/1
  (⟨[[208, 115, 130, 220, 0], [208, 115, 130, 220, 152], [208, 115, 130, 220, 174], [208, 115, 130, 220, 185], [208, 115, 130, 220, 196], [208, 115, 130, 220, 12], [208, 115, 130, 220, 23], [208, 115, 130, 220, 34], [208, 115, 130, 220, 127], [208, 115, 130, 220, 129, 0], [208, 115, 130, 220, 131]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 30, by decide +kernel⟩),
  -- ssi/2011/174/article/2/2
  (⟨[[208, 115, 130, 220, 163], [208, 115, 130, 220, 56], [208, 115, 130, 220, 112], [208, 115, 130, 220, 123], [208, 115, 130, 220, 124], [208, 115, 130, 220, 126]], [], (some [.scotland]), .qualified⟩, ⟨2011, 6, 30, by decide +kernel⟩),
  -- ssi/2011/372/article/2
  (⟨[[208, 115, 130, 220, 111], [208, 115, 130, 220, 130], [208, 115, 130, 220, 141], [208, 115, 130, 220, 163], [208, 115, 130, 220, 1], [208, 115, 130, 220, 45], [208, 115, 130, 220, 56], [208, 115, 130, 220, 67], [208, 115, 130, 220, 78], [208, 115, 130, 220, 89], [208, 115, 130, 220, 100], [208, 115, 130, 220, 112], [208, 115, 130, 220, 121], [208, 115, 130, 220, 122], [208, 115, 130, 220, 123], [208, 115, 130, 220, 124], [208, 115, 130, 220, 125], [208, 115, 130, 220, 126], [208, 115, 130, 220, 128]], [], (some [.scotland]), .remainder⟩, ⟨2011, 12, 1, by decide +kernel⟩),
]

private def cases2_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 130, 220, 0], .scotland, (.wholeStarted ⟨2011, 6, 30, by decide +kernel⟩)),
  ([208, 115, 130, 220, 1], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 12], .scotland, (.wholeStarted ⟨2011, 6, 30, by decide +kernel⟩)),
  ([208, 115, 130, 220, 23], .scotland, (.wholeStarted ⟨2011, 6, 30, by decide +kernel⟩)),
  ([208, 115, 130, 220, 34], .scotland, (.wholeStarted ⟨2011, 6, 30, by decide +kernel⟩)),
  ([208, 115, 130, 220, 45], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 56], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 67], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 78], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 89], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 100], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 111], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 112], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 121], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 122], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 123], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
]
example : cases2_0.all (fun (p, t, v) => evaluate rules2 p t == v) = true := by decide +kernel

private def cases2_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 130, 220, 124], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 125], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 126], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 127], .scotland, (.wholeStarted ⟨2011, 6, 30, by decide +kernel⟩)),
  ([208, 115, 130, 220, 128], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 129], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 130, 220, 129, 0], .scotland, (.wholeStarted ⟨2011, 6, 30, by decide +kernel⟩)),
  ([208, 115, 130, 220, 129, 111], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 130, 220, 130], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 131], .scotland, (.wholeStarted ⟨2011, 6, 30, by decide +kernel⟩)),
  ([208, 115, 130, 220, 132], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 130, 220, 133], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 130, 220, 134], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 130, 220, 141], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
  ([208, 115, 130, 220, 152], .scotland, (.wholeStarted ⟨2011, 6, 30, by decide +kernel⟩)),
  ([208, 115, 130, 220, 163], .scotland, (.fullyStartedBy ⟨2011, 12, 1, by decide +kernel⟩)),
]
example : cases2_16.all (fun (p, t, v) => evaluate rules2 p t == v) = true := by decide +kernel

private def cases2_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 130, 220, 174], .scotland, (.wholeStarted ⟨2011, 6, 30, by decide +kernel⟩)),
  ([208, 115, 130, 220, 185], .scotland, (.wholeStarted ⟨2011, 6, 30, by decide +kernel⟩)),
  ([208, 115, 130, 220, 196], .scotland, (.wholeStarted ⟨2011, 6, 30, by decide +kernel⟩)),
  ([208, 115, 130, 220, 0], .england, .noWholeAuthorityLocated),
]
example : cases2_32.all (fun (p, t, v) => evaluate rules2 p t == v) = true := by decide +kernel

-- asp/2011/5
private def rules3 : List (IndexedScope × PlainDate) := [
  -- ssi/2012/35/article/2/a
  (⟨[[208, 115, 152, 220, 0], [208, 115, 152, 220, 111], [208, 115, 152, 220, 130], [208, 115, 152, 220, 141], [208, 115, 152, 220, 152], [208, 115, 152, 220, 163], [208, 115, 152, 220, 174], [208, 115, 152, 220, 45], [208, 115, 152, 220, 56], [208, 115, 152, 220, 67], [208, 115, 152, 220, 78], [208, 115, 152, 220, 89], [208, 115, 152, 220, 100], [208, 115, 152, 220, 112], [208, 115, 152, 220, 121], [208, 115, 152, 220, 123], [208, 115, 152, 219]], [], (some [.scotland]), .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- ssi/2012/35/article/2/b
  (⟨[[208, 115, 152, 220, 185], [208, 115, 152, 220, 196], [208, 115, 152, 220, 1], [208, 115, 152, 220, 12], [208, 115, 152, 220, 23], [208, 115, 152, 220, 34]], [], (some [.scotland]), .remainder⟩, ⟨2012, 10, 1, by decide +kernel⟩),
]

private def cases3_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 152, 219], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 0], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 1], .scotland, (.fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 12], .scotland, (.fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 23], .scotland, (.fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 34], .scotland, (.fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 45], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 56], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 67], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 78], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 89], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 100], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 111], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 112], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 121], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 122], .scotland, .noWholeAuthorityLocated),
]
example : cases3_0.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 152, 220, 123], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 124], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 220, 125], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 220, 126], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 152, 220, 130], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 141], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 152], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 163], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 174], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 185], .scotland, (.fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 196], .scotland, (.fullyStartedBy ⟨2012, 10, 1, by decide +kernel⟩)),
  ([208, 115, 152, 220, 0], .england, .noWholeAuthorityLocated),
]
example : cases3_16.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

-- asp/2011/6
private def rules4 : List (IndexedScope × PlainDate) := [
  -- ssi/2011/279/article/2/1/a
  (⟨[[208, 115, 163, 220, 111]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/b
  (⟨[[208, 115, 163, 220, 130]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/c
  (⟨[[208, 115, 163, 220, 152]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/e
  (⟨[[208, 115, 163, 220, 174]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/h
  (⟨[[208, 115, 163, 220, 1]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/j
  (⟨[[208, 115, 163, 220, 89]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/k
  (⟨[[208, 115, 163, 220, 100]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/m
  (⟨[[208, 115, 163, 220, 134]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/n
  (⟨[[208, 115, 163, 220, 138]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/o
  (⟨[[208, 115, 163, 220, 139]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/p
  (⟨[[208, 115, 163, 220, 140]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/q
  (⟨[[208, 115, 163, 220, 142]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/d
  (⟨[[208, 115, 163, 220, 163, 111], [208, 115, 163, 220, 163, 152]], [], (some [.scotland]), .qualified⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/f
  (⟨[[208, 115, 163, 220, 185]], [], (some [.scotland]), .qualified⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/g
  (⟨[[208, 115, 163, 220, 196]], [], (some [.scotland]), .qualified⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/i
  (⟨[[208, 115, 163, 220, 23]], [], (some [.scotland]), .qualified⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/l
  (⟨[[208, 115, 163, 220, 125], [208, 115, 163, 219, 218, 111]], [], (some [.scotland]), .qualified⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/1/l/i
  (⟨[[208, 115, 163, 219, 218, 0], [208, 115, 163, 219, 217, 0]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/279/article/2/2
  (⟨[[208, 115, 163, 220, 135]], [], (some [.scotland]), .whole⟩, ⟨2011, 8, 1, by decide +kernel⟩),
  -- ssi/2011/433/article/2/1/a
  (⟨[[208, 115, 163, 220, 141]], [], (some [.scotland]), .whole⟩, ⟨2012, 1, 1, by decide +kernel⟩),
  -- ssi/2011/433/article/2/1/b
  (⟨[[208, 115, 163, 220, 163], [208, 115, 163, 220, 185], [208, 115, 163, 220, 196], [208, 115, 163, 220, 23]], [], (some [.scotland]), .remainder⟩, ⟨2012, 1, 1, by decide +kernel⟩),
  -- ssi/2011/433/article/2/1/b
  (⟨[[208, 115, 163, 220, 12]], [], (some [.scotland]), .whole⟩, ⟨2012, 1, 1, by decide +kernel⟩),
  -- ssi/2011/433/article/2/1/c/i
  (⟨[[208, 115, 163, 220, 34, 0], [208, 115, 163, 220, 34, 111]], [], (some [.scotland]), .whole⟩, ⟨2012, 1, 1, by decide +kernel⟩),
  -- ssi/2011/433/article/2/1/c/ii
  (⟨[[208, 115, 163, 220, 34, 130]], [], (some [.scotland]), .qualified⟩, ⟨2012, 1, 1, by decide +kernel⟩),
  -- ssi/2011/433/article/2/1/c/iii
  (⟨[[208, 115, 163, 220, 34, 141]], [], (some [.scotland]), .whole⟩, ⟨2012, 1, 1, by decide +kernel⟩),
  -- ssi/2011/433/article/2/1/d
  (⟨[[208, 115, 163, 220, 56]], [], (some [.scotland]), .whole⟩, ⟨2012, 1, 1, by decide +kernel⟩),
  -- ssi/2011/433/article/2/1/e
  (⟨[[208, 115, 163, 220, 121], [208, 115, 163, 220, 123], [208, 115, 163, 220, 124]], [], (some [.scotland]), .whole⟩, ⟨2012, 1, 1, by decide +kernel⟩),
  -- ssi/2011/433/article/2/1/f
  (⟨[[208, 115, 163, 220, 126], [208, 115, 163, 220, 127], [208, 115, 163, 220, 128], [208, 115, 163, 220, 131], [208, 115, 163, 220, 132], [208, 115, 163, 220, 133]], [], (some [.scotland]), .whole⟩, ⟨2012, 1, 1, by decide +kernel⟩),
  -- ssi/2011/433/article/2/1/g
  (⟨[[208, 115, 163, 220, 136]], [], (some [.scotland]), .whole⟩, ⟨2012, 1, 1, by decide +kernel⟩),
  -- ssi/2011/433/article/2/1/h
  (⟨[[208, 115, 163, 220, 137]], [], (some [.scotland]), .whole⟩, ⟨2012, 1, 1, by decide +kernel⟩),
  -- ssi/2011/433/article/2/1/i
  (⟨[[208, 115, 163, 220, 143]], [], (some [.scotland]), .whole⟩, ⟨2012, 1, 1, by decide +kernel⟩),
  -- ssi/2011/433/article/2/2
  (⟨[[208, 115, 163, 220, 112]], [], (some [.scotland]), .whole⟩, ⟨2012, 1, 2, by decide +kernel⟩),
  -- ssi/2011/433/article/2/3
  (⟨[[208, 115, 163, 220, 129]], [], (some [.scotland]), .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- ssi/2011/433/article/2/3A/a
  (⟨[[208, 115, 163, 220, 34, 130]], [], (some [.scotland]), .qualified⟩, ⟨2012, 11, 22, by decide +kernel⟩),
  -- ssi/2011/433/article/2/3A/b
  (⟨[[208, 115, 163, 220, 34, 152]], [], (some [.scotland]), .whole⟩, ⟨2012, 11, 22, by decide +kernel⟩),
  -- ssi/2011/433/article/2/4
  (⟨[[208, 115, 163, 220, 34]], [], (some [.scotland]), .remainder⟩, ⟨2013, 4, 1, by decide +kernel⟩),
  -- ssi/2012/116/article/2/a/i
  (⟨[[208, 115, 163, 220, 45, 111, 207]], [], (some [.scotland]), .qualified⟩, ⟨2012, 5, 1, by decide +kernel⟩),
  -- ssi/2012/116/article/2/a/ii
  (⟨[[208, 115, 163, 220, 45, 130]], [], (some [.scotland]), .qualified⟩, ⟨2012, 5, 1, by decide +kernel⟩),
  -- ssi/2012/116/article/2/a/iii
  (⟨[[208, 115, 163, 220, 45, 152]], [], (some [.scotland]), .qualified⟩, ⟨2012, 5, 1, by decide +kernel⟩),
  -- ssi/2012/116/article/2/b/i
  (⟨[[208, 115, 163, 220, 78, 163, 209, 213], [208, 115, 163, 220, 78, 163, 209, 214]], [], (some [.scotland]), .qualified⟩, ⟨2012, 5, 1, by decide +kernel⟩),
  -- ssi/2012/116/article/2/b/ii
  (⟨[[208, 115, 163, 220, 78, 163, 210]], [], (some [.scotland]), .qualified⟩, ⟨2012, 5, 1, by decide +kernel⟩),
  -- ssi/2012/175/article/2/1/a
  (⟨[[208, 115, 163, 220, 45]], [], (some [.scotland]), .remainder⟩, ⟨2012, 7, 2, by decide +kernel⟩),
  -- ssi/2012/175/article/2/1/b
  (⟨[[208, 115, 163, 220, 67]], [], (some [.scotland]), .whole⟩, ⟨2012, 7, 2, by decide +kernel⟩),
  -- ssi/2012/175/article/2/1/c
  (⟨[[208, 115, 163, 220, 78]], [], (some [.scotland]), .remainder⟩, ⟨2012, 7, 2, by decide +kernel⟩),
  -- ssi/2012/175/article/2/1/d
  (⟨[[208, 115, 163, 220, 122]], [], (some [.scotland]), .whole⟩, ⟨2012, 7, 2, by decide +kernel⟩),
  -- ssi/2012/175/article/2/1/e
  (⟨[[208, 115, 163, 220, 125], [208, 115, 163, 219, 218, 111]], [], (some [.scotland]), .qualified⟩, ⟨2012, 7, 2, by decide +kernel⟩),
]

private def cases4_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 163, 219, 217, 0], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 163, 219, 218, 0], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 163, 219, 218, 111], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 163, 220, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 163, 220, 1], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 163, 220, 12], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 23], .scotland, (.fullyStartedBy ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 34], .scotland, (.fullyStartedBy ⟨2013, 4, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 34, 0], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 34, 111], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 34, 130], .scotland, (.fullyStartedBy ⟨2013, 4, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 34, 141], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 34, 152], .scotland, (.wholeStarted ⟨2012, 11, 22, by decide +kernel⟩)),
  ([208, 115, 163, 220, 34, 152, 207], .scotland, (.wholeStarted ⟨2012, 11, 22, by decide +kernel⟩)),
  ([208, 115, 163, 220, 45], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 163, 220, 45, 111, 207], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
]
example : cases4_0.all (fun (p, t, v) => evaluate rules4 p t == v) = true := by decide +kernel

private def cases4_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 163, 220, 45, 130], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 163, 220, 45, 152], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 163, 220, 56], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 67], .scotland, (.wholeStarted ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 163, 220, 78], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 163, 220, 78, 163, 209, 213], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 163, 220, 78, 163, 209, 214], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 163, 220, 78, 163, 210], .scotland, (.fullyStartedBy ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 163, 220, 89], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 163, 220, 100], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 163, 220, 111], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 163, 220, 112], .scotland, (.wholeStarted ⟨2012, 1, 2, by decide +kernel⟩)),
  ([208, 115, 163, 220, 121], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 122], .scotland, (.wholeStarted ⟨2012, 7, 2, by decide +kernel⟩)),
  ([208, 115, 163, 220, 123], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 124], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
]
example : cases4_16.all (fun (p, t, v) => evaluate rules4 p t == v) = true := by decide +kernel

private def cases4_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 163, 220, 125], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 163, 220, 126], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 127], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 128], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 129], .scotland, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 130], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 163, 220, 131], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 132], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 133], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 134], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 163, 220, 135], .scotland, (.wholeStarted ⟨2011, 8, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 136], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 137], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 138], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 163, 220, 139], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 163, 220, 140], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
]
example : cases4_32.all (fun (p, t, v) => evaluate rules4 p t == v) = true := by decide +kernel

private def cases4_48 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 163, 220, 141], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 142], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 163, 220, 143], .scotland, (.wholeStarted ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 144], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 163, 220, 145], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 163, 220, 152], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 163, 220, 163], .scotland, (.fullyStartedBy ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 163, 111], .scotland, (.fullyStartedBy ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 163, 152], .scotland, (.fullyStartedBy ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 174], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 163, 220, 185], .scotland, (.fullyStartedBy ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 196], .scotland, (.fullyStartedBy ⟨2012, 1, 1, by decide +kernel⟩)),
  ([208, 115, 163, 220, 0], .england, .noWholeAuthorityLocated),
]
example : cases4_48.all (fun (p, t, v) => evaluate rules4 p t == v) = true := by decide +kernel

-- asp/2011/7
private def rules5 : List (IndexedScope × PlainDate) := [
  -- ssi/2011/268/article/3
  (⟨[[208, 115, 174, 220, 0], [208, 115, 174, 220, 111], [208, 115, 174, 220, 130], [208, 115, 174, 220, 141], [208, 115, 174, 220, 152], [208, 115, 174, 220, 163], [208, 115, 174, 220, 174], [208, 115, 174, 220, 185], [208, 115, 174, 220, 196], [208, 115, 174, 220, 1], [208, 115, 174, 220, 12], [208, 115, 174, 220, 23], [208, 115, 174, 220, 34], [208, 115, 174, 220, 45], [208, 115, 174, 220, 56], [208, 115, 174, 220, 67], [208, 115, 174, 220, 78], [208, 115, 174, 219, 0], [208, 115, 174, 219, 111]], [], (some [.scotland]), .remainder⟩, ⟨2011, 7, 7, by decide +kernel⟩),
]

private def cases5_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 174, 219, 0], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 219, 111], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 0], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 1], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 12], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 23], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 34], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 45], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 56], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 67], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 78], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 89], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 174, 220, 100], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 174, 220, 111], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 130], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 141], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
]
example : cases5_0.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

private def cases5_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 174, 220, 152], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 163], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 174], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 185], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 196], .scotland, (.fullyStartedBy ⟨2011, 7, 7, by decide +kernel⟩)),
  ([208, 115, 174, 220, 0], .england, .noWholeAuthorityLocated),
]
example : cases5_16.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

-- asp/2011/9
private def rules6 : List (IndexedScope × PlainDate) := [
  -- ssi/2014/348/article/2/1
  (⟨[[208, 115, 196, 220, 163], [208, 115, 196, 220, 1, 111], [208, 115, 196, 220, 12, 130], [208, 115, 196, 220, 45], [208, 115, 196, 220, 56, 141], [208, 115, 196, 220, 122, 141], [208, 115, 196, 220, 123, 185], [208, 115, 196, 220, 124, 174], [208, 115, 196, 220, 125], [208, 115, 196, 220, 128, 174], [208, 115, 196, 220, 128, 185], [208, 115, 196, 220, 131, 111], [208, 115, 196, 220, 132, 0, 209], [208, 115, 196, 220, 132, 111], [208, 115, 196, 220, 154, 111], [208, 115, 196, 220, 157], [208, 115, 196, 220, 158], [208, 115, 196, 220, 168, 0], [208, 115, 196, 220, 173, 174], [208, 115, 196, 220, 173, 185], [208, 115, 196, 220, 178], [208, 115, 196, 220, 179], [208, 115, 196, 220, 180], [208, 115, 196, 220, 181], [208, 115, 196, 220, 188], [208, 115, 196, 220, 189], [208, 115, 196, 220, 190], [208, 115, 196, 220, 191], [208, 115, 196, 220, 192], [208, 115, 196, 220, 193], [208, 115, 196, 220, 194], [208, 115, 196, 220, 197], [208, 115, 196, 220, 4], [208, 115, 196, 220, 6], [208, 115, 196, 220, 7], [208, 115, 196, 220, 9], [208, 115, 196, 220, 11], [208, 115, 196, 220, 13, 111], [208, 115, 196, 220, 15, 152], [208, 115, 196, 220, 16]], [], (some [.scotland]), .whole⟩, ⟨2015, 1, 1, by decide +kernel⟩),
  -- ssi/2014/348/article/2/1
  (⟨[[208, 115, 196, 220, 23], [208, 115, 196, 220, 127, 207], [208, 115, 196, 220, 133, 141, 209], [208, 115, 196, 220, 136, 0, 211], [208, 115, 196, 220, 139, 130, 210], [208, 115, 196, 220, 154, 0, 212], [208, 115, 196, 220, 159, 130], [208, 115, 196, 220, 160, 111], [208, 115, 196, 220, 160, 130], [208, 115, 196, 220, 195]], [], (some [.scotland]), .qualified⟩, ⟨2015, 1, 1, by decide +kernel⟩),
  -- ssi/2014/348/article/2/1
  (⟨[[208, 115, 196, 219]], [], (some [.scotland]), .qualified⟩, ⟨2015, 1, 1, by decide +kernel⟩),
  -- ssi/2015/314/article/2/a
  (⟨[[208, 115, 196, 220, 89]], [], (some [.scotland]), .whole⟩, ⟨2015, 10, 1, by decide +kernel⟩),
  -- ssi/2015/314/article/2/b
  (⟨[[208, 115, 196, 220, 100]], [], (some [.scotland]), .whole⟩, ⟨2015, 10, 1, by decide +kernel⟩),
  -- ssi/2015/314/article/2/c
  (⟨[[208, 115, 196, 220, 112]], [], (some [.scotland]), .whole⟩, ⟨2015, 10, 1, by decide +kernel⟩),
  -- ssi/2015/314/article/2/d
  (⟨[[208, 115, 196, 220, 121]], [], (some [.scotland]), .whole⟩, ⟨2015, 10, 1, by decide +kernel⟩),
  -- ssi/2015/314/article/2/e
  (⟨[[208, 115, 196, 220, 122, 0], [208, 115, 196, 220, 122, 111], [208, 115, 196, 220, 122, 130]], [], (some [.scotland]), .whole⟩, ⟨2015, 10, 1, by decide +kernel⟩),
  -- ssi/2015/314/article/2/f
  (⟨[[208, 115, 196, 220, 123, 0], [208, 115, 196, 220, 123, 111], [208, 115, 196, 220, 123, 130], [208, 115, 196, 220, 123, 141], [208, 115, 196, 220, 123, 152], [208, 115, 196, 220, 123, 163], [208, 115, 196, 220, 123, 174]], [], (some [.scotland]), .whole⟩, ⟨2015, 10, 1, by decide +kernel⟩),
  -- ssi/2015/314/article/2/g
  (⟨[[208, 115, 196, 220, 124, 0], [208, 115, 196, 220, 124, 111], [208, 115, 196, 220, 124, 130], [208, 115, 196, 220, 124, 141], [208, 115, 196, 220, 124, 152], [208, 115, 196, 220, 124, 163]], [], (some [.scotland]), .whole⟩, ⟨2015, 10, 1, by decide +kernel⟩),
  -- ssi/2015/314/article/2/h
  (⟨[[208, 115, 196, 220, 126, 0]], [], (some [.scotland]), .whole⟩, ⟨2015, 10, 1, by decide +kernel⟩),
  -- ssi/2015/314/article/2/i
  (⟨[[208, 115, 196, 220, 198, 111, 209]], [], (some [.scotland]), .whole⟩, ⟨2015, 10, 1, by decide +kernel⟩),
  -- ssi/2015/43/article/2/2/a
  (⟨[[208, 115, 196, 220, 127, 207]], [], (some [.scotland]), .remainder⟩, ⟨2015, 2, 20, by decide +kernel⟩),
  -- ssi/2015/43/article/2/2/b
  (⟨[[208, 115, 196, 220, 132, 0, 207]], [], (some [.scotland]), .whole⟩, ⟨2015, 2, 20, by decide +kernel⟩),
  -- ssi/2015/63/article/2/1
  (⟨[[208, 115, 196, 220, 141], [208, 115, 196, 220, 152, 111], [208, 115, 196, 220, 152, 130], [208, 115, 196, 220, 152, 141], [208, 115, 196, 220, 196], [208, 115, 196, 220, 12, 0], [208, 115, 196, 220, 12, 111], [208, 115, 196, 220, 67, 111], [208, 115, 196, 220, 67, 163], [208, 115, 196, 220, 128, 0], [208, 115, 196, 220, 128, 111], [208, 115, 196, 220, 128, 130], [208, 115, 196, 220, 128, 141], [208, 115, 196, 220, 128, 152], [208, 115, 196, 220, 128, 163], [208, 115, 196, 220, 129], [208, 115, 196, 220, 131, 0], [208, 115, 196, 220, 198, 0], [208, 115, 196, 220, 198, 111, 207], [208, 115, 196, 220, 198, 111, 215], [208, 115, 196, 220, 199], [208, 115, 196, 220, 200, 111], [208, 115, 196, 220, 200, 130], [208, 115, 196, 220, 200, 141], [208, 115, 196, 220, 200, 152], [208, 115, 196, 220, 201], [208, 115, 196, 220, 202, 0], [208, 115, 196, 220, 202, 111], [208, 115, 196, 220, 202, 130], [208, 115, 196, 220, 203], [208, 115, 196, 220, 205, 0], [208, 115, 196, 220, 205, 111, 209], [208, 115, 196, 220, 206, 0, 209], [208, 115, 196, 220, 206, 111], [208, 115, 196, 220, 206, 130], [208, 115, 196, 220, 2], [208, 115, 196, 220, 8], [208, 115, 196, 220, 10], [208, 115, 196, 220, 13, 0], [208, 115, 196, 220, 14], [208, 115, 196, 220, 13, 130], [208, 115, 196, 220, 13, 141], [208, 115, 196, 220, 13, 152], [208, 115, 196, 220, 13, 163], [208, 115, 196, 220, 13, 174], [208, 115, 196, 220, 13, 185], [208, 115, 196, 220, 13, 196]], [], (some [.scotland]), .whole⟩, ⟨2015, 4, 1, by decide +kernel⟩),
  -- ssi/2015/63/article/2/1
  (⟨[[208, 115, 196, 220, 152, 0, 216]], [], (some [.scotland]), .whole⟩, ⟨2015, 4, 1, by decide +kernel⟩),
  -- ssi/2015/63/article/2/1
  (⟨[[208, 115, 196, 220, 127], [208, 115, 196, 220, 132]], [], (some [.scotland]), .remainder⟩, ⟨2015, 4, 1, by decide +kernel⟩),
  -- ssi/2015/63/article/2/1
  (⟨[[208, 115, 196, 220, 1, 0], [208, 115, 196, 220, 34], [208, 115, 196, 220, 56, 0], [208, 115, 196, 220, 56, 111], [208, 115, 196, 220, 56, 130], [208, 115, 196, 220, 78]], [], (some [.scotland]), .qualified⟩, ⟨2015, 4, 1, by decide +kernel⟩),
  -- ssi/2016/42/article/2/1
  (⟨[[208, 115, 196, 220, 185], [208, 115, 196, 220, 67, 0], [208, 115, 196, 220, 67, 130], [208, 115, 196, 220, 67, 141], [208, 115, 196, 220, 67, 152], [208, 115, 196, 220, 126, 111], [208, 115, 196, 220, 134], [208, 115, 196, 220, 135], [208, 115, 196, 220, 137], [208, 115, 196, 220, 138], [208, 115, 196, 220, 140], [208, 115, 196, 220, 142], [208, 115, 196, 220, 143], [208, 115, 196, 220, 144], [208, 115, 196, 220, 145], [208, 115, 196, 220, 146, 0], [208, 115, 196, 220, 146, 111], [208, 115, 196, 220, 146, 163], [208, 115, 196, 220, 147], [208, 115, 196, 220, 148], [208, 115, 196, 220, 149], [208, 115, 196, 220, 150], [208, 115, 196, 220, 151], [208, 115, 196, 220, 153], [208, 115, 196, 220, 155], [208, 115, 196, 220, 156], [208, 115, 196, 220, 160, 141], [208, 115, 196, 220, 160, 152], [208, 115, 196, 220, 160, 163], [208, 115, 196, 220, 162], [208, 115, 196, 220, 164], [208, 115, 196, 220, 165], [208, 115, 196, 220, 166], [208, 115, 196, 220, 167], [208, 115, 196, 220, 168, 111], [208, 115, 196, 220, 169], [208, 115, 196, 220, 170], [208, 115, 196, 220, 171], [208, 115, 196, 220, 172], [208, 115, 196, 220, 173, 0], [208, 115, 196, 220, 173, 111], [208, 115, 196, 220, 173, 130], [208, 115, 196, 220, 173, 141], [208, 115, 196, 220, 173, 152], [208, 115, 196, 220, 173, 163], [208, 115, 196, 220, 175], [208, 115, 196, 220, 176], [208, 115, 196, 220, 177], [208, 115, 196, 220, 182], [208, 115, 196, 220, 200, 0], [208, 115, 196, 220, 202, 141], [208, 115, 196, 220, 204], [208, 115, 196, 220, 3], [208, 115, 196, 220, 5], [208, 115, 196, 220, 15, 0], [208, 115, 196, 220, 15, 111], [208, 115, 196, 220, 15, 130], [208, 115, 196, 220, 15, 141]], [], (some [.scotland]), .whole⟩, ⟨2016, 4, 1, by decide +kernel⟩),
  -- ssi/2016/42/article/2/1
  (⟨[[208, 115, 196, 220, 152, 0], [208, 115, 196, 220, 1, 0], [208, 115, 196, 220, 34], [208, 115, 196, 220, 56, 0], [208, 115, 196, 220, 56, 111], [208, 115, 196, 220, 56, 130], [208, 115, 196, 220, 133], [208, 115, 196, 220, 136], [208, 115, 196, 220, 139], [208, 115, 196, 220, 154], [208, 115, 196, 220, 159], [208, 115, 196, 220, 195], [208, 115, 196, 220, 198], [208, 115, 196, 220, 205, 111], [208, 115, 196, 220, 206, 0]], [], (some [.scotland]), .remainder⟩, ⟨2016, 4, 1, by decide +kernel⟩),
  -- ssi/2016/42/article/2/1
  (⟨[[208, 115, 196, 220, 161]], [], (some [.scotland]), .qualified⟩, ⟨2016, 4, 1, by decide +kernel⟩),
]

private def cases6_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 196, 219], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 0], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 1], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 1, 0], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 1, 111], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 2], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 3], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 4], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 5], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 6], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 7], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 8], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 9], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 10], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 11], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 12], .scotland, .noWholeAuthorityLocated),
]
example : cases6_0.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 196, 220, 12, 0], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 12, 111], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 12, 130], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 13], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 13, 0], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 13, 111], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 13, 130], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 13, 141], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 13, 152], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 13, 163], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 13, 174], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 13, 185], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 13, 196], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 14], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 15], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 15, 0], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
]
example : cases6_16.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 196, 220, 15, 111], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 15, 130], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 15, 141], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 15, 152], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 16], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 17], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 18], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 19], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 23], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 34], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 45], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 56], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 56, 0], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 56, 111], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 56, 130], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 56, 141], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
]
example : cases6_32.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_48 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 196, 220, 67], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 67, 0], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 67, 111], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 67, 130], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 67, 141], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 67, 152], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 67, 163], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 78], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 89], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 100], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 111], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 112], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 121], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 122], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 122, 0], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 122, 111], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
]
example : cases6_48.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_64 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 196, 220, 122, 130], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 122, 141], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 123], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 123, 0], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 123, 111], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 123, 130], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 123, 141], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 123, 152], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 123, 163], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 123, 174], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 123, 185], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 124], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 124, 0], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 124, 111], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 124, 130], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 124, 141], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
]
example : cases6_64.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_80 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 196, 220, 124, 152], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 124, 163], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 124, 174], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 125], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 126], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 126, 0], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 126, 111], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 127], .scotland, (.fullyStartedBy ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 127, 207], .scotland, (.fullyStartedBy ⟨2015, 2, 20, by decide +kernel⟩)),
  ([208, 115, 196, 220, 128], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 128, 0], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 128, 111], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 128, 130], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 128, 141], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 128, 152], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 128, 163], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
]
example : cases6_80.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_96 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 196, 220, 128, 174], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 128, 185], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 129], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 130], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 131], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 131, 0], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 131, 111], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 132], .scotland, (.fullyStartedBy ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 132, 0, 207], .scotland, (.wholeStarted ⟨2015, 2, 20, by decide +kernel⟩)),
  ([208, 115, 196, 220, 132, 0, 209], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 132, 111], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 133], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 133, 141, 209], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 134], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 135], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 136], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
]
example : cases6_96.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_112 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 196, 220, 136, 0, 211], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 137], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 138], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 139], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 139, 130, 210], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 140], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 141], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 142], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 143], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 144], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 145], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 146], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 146, 0], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 146, 111], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 146, 163], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 147], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
]
example : cases6_112.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_128 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 196, 220, 148], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 149], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 150], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 151], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 152], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 152, 0], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 152, 0, 216], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 152, 111], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 152, 130], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 152, 141], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 153], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 154], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 154, 0, 212], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 154, 111], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 155], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 156], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
]
example : cases6_128.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_144 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 196, 220, 157], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 158], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 159], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 159, 130], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 160], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 160, 111], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 160, 130], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 160, 141], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 160, 152], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 160, 163], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 161], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 162], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 163], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 164], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 165], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 166], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
]
example : cases6_144.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_160 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 196, 220, 167], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 168], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 168, 0], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 168, 111], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 169], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 170], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 171], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 172], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 173], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 173, 0], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 173, 111], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 173, 130], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 173, 141], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 173, 152], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 173, 163], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 173, 174], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
]
example : cases6_160.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_176 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 196, 220, 173, 185], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 174], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 175], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 176], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 177], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 178], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 179], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 180], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 181], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 182], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 183], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 184], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 185], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 186], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 187], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 188], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
]
example : cases6_176.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_192 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 196, 220, 189], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 190], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 191], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 192], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 193], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 194], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 195], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 196], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 197], .scotland, (.wholeStarted ⟨2015, 1, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 198], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 198, 0], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 198, 111, 207], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 198, 111, 209], .scotland, (.wholeStarted ⟨2015, 10, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 198, 111, 215], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 199], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 200], .scotland, .noWholeAuthorityLocated),
]
example : cases6_192.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_208 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 196, 220, 200, 0], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 200, 111], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 200, 130], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 200, 141], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 200, 152], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 201], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 202], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 202, 0], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 202, 111], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 202, 130], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 202, 141], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 203], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 204], .scotland, (.wholeStarted ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 205], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 205, 0], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 205, 111], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
]
example : cases6_208.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_224 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 196, 220, 205, 111, 209], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 206], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 196, 220, 206, 0], .scotland, (.fullyStartedBy ⟨2016, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 206, 0, 209], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 206, 111], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 206, 130], .scotland, (.wholeStarted ⟨2015, 4, 1, by decide +kernel⟩)),
  ([208, 115, 196, 220, 0], .england, .noWholeAuthorityLocated),
]
example : cases6_224.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

-- asp/2011/10
private def rules7 : List (IndexedScope × PlainDate) := [
  -- ssi/2011/277/article/2/a
  (⟨[[208, 115, 1, 218, 0], [208, 115, 1, 220, 0], [208, 115, 1, 220, 111], [208, 115, 1, 220, 130], [208, 115, 1, 220, 141], [208, 115, 1, 220, 152], [208, 115, 1, 220, 163], [208, 115, 1, 220, 174], [208, 115, 1, 220, 185], [208, 115, 1, 220, 196]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 29, by decide +kernel⟩),
  -- ssi/2011/277/article/2/b
  (⟨[[208, 115, 1, 218, 111], [208, 115, 1, 220, 1], [208, 115, 1, 220, 12], [208, 115, 1, 220, 23], [208, 115, 1, 220, 34], [208, 115, 1, 220, 45], [208, 115, 1, 220, 56], [208, 115, 1, 220, 67], [208, 115, 1, 220, 78], [208, 115, 1, 220, 89], [208, 115, 1, 220, 100]], [], (some [.scotland]), .whole⟩, ⟨2011, 6, 29, by decide +kernel⟩),
]

private def cases7_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 1, 218, 0], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 218, 111], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 0], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 1], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 12], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 23], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 34], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 45], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 56], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 67], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 78], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 89], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 100], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 111], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 112], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 220, 121], .scotland, .noWholeAuthorityLocated),
]
example : cases7_0.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

private def cases7_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 1, 220, 122], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 1, 220, 130], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 141], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 152], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 163], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 174], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 185], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 196], .scotland, (.wholeStarted ⟨2011, 6, 29, by decide +kernel⟩)),
  ([208, 115, 1, 220, 0], .england, .noWholeAuthorityLocated),
]
example : cases7_16.all (fun (p, t, v) => evaluate rules7 p t == v) = true := by decide +kernel

-- asp/2011/11
private def rules8 : List (IndexedScope × PlainDate) := [
  -- ssi/2013/159/article/2
  (⟨[[208, 115, 12, 220, 0, 0], [208, 115, 12, 220, 0, 111], [208, 115, 12, 220, 121], [208, 115, 12, 220, 122]], [], (some [.scotland]), .qualified⟩, ⟨2013, 6, 8, by decide +kernel⟩),
  -- ssi/2013/159/article/2
  (⟨[[208, 115, 12, 220, 0, 130], [208, 115, 12, 220, 112], [208, 115, 12, 220, 126], [208, 115, 12, 220, 127], [208, 115, 12, 220, 132], [208, 115, 12, 219, 0]], [], (some [.scotland]), .whole⟩, ⟨2013, 6, 8, by decide +kernel⟩),
  -- ssi/2015/115/article/2
  (⟨[[208, 115, 12, 220, 141, 185], [208, 115, 12, 220, 89, 141], [208, 115, 12, 220, 100, 141], [208, 115, 12, 220, 125]], [], (some [.scotland]), .qualified⟩, ⟨2015, 3, 25, by decide +kernel⟩),
  -- ssi/2015/115/article/3
  (⟨[[208, 115, 12, 220, 0], [208, 115, 12, 220, 111], [208, 115, 12, 220, 130], [208, 115, 12, 220, 141], [208, 115, 12, 220, 152], [208, 115, 12, 220, 163], [208, 115, 12, 220, 174], [208, 115, 12, 220, 185], [208, 115, 12, 220, 196], [208, 115, 12, 220, 1], [208, 115, 12, 220, 12], [208, 115, 12, 220, 23], [208, 115, 12, 220, 34], [208, 115, 12, 220, 45], [208, 115, 12, 220, 56], [208, 115, 12, 220, 67], [208, 115, 12, 220, 78], [208, 115, 12, 220, 89], [208, 115, 12, 220, 100], [208, 115, 12, 220, 112], [208, 115, 12, 220, 121], [208, 115, 12, 220, 122], [208, 115, 12, 220, 123], [208, 115, 12, 220, 124], [208, 115, 12, 220, 125], [208, 115, 12, 220, 126], [208, 115, 12, 220, 127], [208, 115, 12, 220, 131], [208, 115, 12, 220, 132], [208, 115, 12, 219, 0], [208, 115, 12, 219, 111]], [], (some [.scotland]), .remainder⟩, ⟨2015, 5, 13, by decide +kernel⟩),
]

private def cases8_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 12, 219, 0], .scotland, (.wholeStarted ⟨2013, 6, 8, by decide +kernel⟩)),
  ([208, 115, 12, 219, 111], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 0], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 0, 0], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 0, 111], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 0, 130], .scotland, (.wholeStarted ⟨2013, 6, 8, by decide +kernel⟩)),
  ([208, 115, 12, 220, 1], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 12], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 23], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 34], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 45], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 56], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 67], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 78], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 89], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 89, 141], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
]
example : cases8_0.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 12, 220, 100], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 100, 141], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 111], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 112], .scotland, (.wholeStarted ⟨2013, 6, 8, by decide +kernel⟩)),
  ([208, 115, 12, 220, 121], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 122], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 123], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 124], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 125], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 126], .scotland, (.wholeStarted ⟨2013, 6, 8, by decide +kernel⟩)),
  ([208, 115, 12, 220, 127], .scotland, (.wholeStarted ⟨2013, 6, 8, by decide +kernel⟩)),
  ([208, 115, 12, 220, 128], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 12, 220, 129], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 12, 220, 130], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 131], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 132], .scotland, (.wholeStarted ⟨2013, 6, 8, by decide +kernel⟩)),
]
example : cases8_16.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

private def cases8_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 12, 220, 133], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 12, 220, 141], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 141, 185], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 152], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 163], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 174], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 185], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 196], .scotland, (.fullyStartedBy ⟨2015, 5, 13, by decide +kernel⟩)),
  ([208, 115, 12, 220, 0], .england, .noWholeAuthorityLocated),
]
example : cases8_32.all (fun (p, t, v) => evaluate rules8 p t == v) = true := by decide +kernel

-- asp/2011/12
private def rules9 : List (IndexedScope × PlainDate) := [
  -- ssi/2012/21/article/2
  (⟨[[208, 115, 23, 220, 0, 141], [208, 115, 23, 220, 0, 152], [208, 115, 23, 220, 0, 163], [208, 115, 23, 220, 111], [208, 115, 23, 220, 130], [208, 115, 23, 220, 185, 0], [208, 115, 23, 220, 185, 111], [208, 115, 23, 220, 34]], [], (some [.scotland]), .whole⟩, ⟨2012, 2, 24, by decide +kernel⟩),
  -- ssi/2012/247/article/2
  (⟨[[208, 115, 23, 218, 0], [208, 115, 23, 220, 0], [208, 115, 23, 220, 111], [208, 115, 23, 220, 130], [208, 115, 23, 220, 141], [208, 115, 23, 220, 152], [208, 115, 23, 220, 163], [208, 115, 23, 220, 174], [208, 115, 23, 220, 185], [208, 115, 23, 220, 196], [208, 115, 23, 220, 1], [208, 115, 23, 220, 12], [208, 115, 23, 220, 23], [208, 115, 23, 220, 34], [208, 115, 23, 220, 45], [208, 115, 23, 218, 111], [208, 115, 23, 220, 56]], [], (some [.scotland]), .remainder⟩, ⟨2013, 1, 1, by decide +kernel⟩),
]

private def cases9_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 23, 218, 0], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 218, 111], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 220, 0], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 220, 0, 0], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 220, 0, 141], .scotland, (.wholeStarted ⟨2012, 2, 24, by decide +kernel⟩)),
  ([208, 115, 23, 220, 0, 152], .scotland, (.wholeStarted ⟨2012, 2, 24, by decide +kernel⟩)),
  ([208, 115, 23, 220, 0, 163], .scotland, (.wholeStarted ⟨2012, 2, 24, by decide +kernel⟩)),
  ([208, 115, 23, 220, 1], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 220, 12], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 220, 23], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 220, 34], .scotland, (.wholeStarted ⟨2012, 2, 24, by decide +kernel⟩)),
  ([208, 115, 23, 220, 45], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 220, 56], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 220, 67], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 23, 220, 78], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 23, 220, 111], .scotland, (.wholeStarted ⟨2012, 2, 24, by decide +kernel⟩)),
]
example : cases9_0.all (fun (p, t, v) => evaluate rules9 p t == v) = true := by decide +kernel

private def cases9_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 23, 220, 130], .scotland, (.wholeStarted ⟨2012, 2, 24, by decide +kernel⟩)),
  ([208, 115, 23, 220, 141], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 220, 152], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 220, 163], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 220, 174], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 220, 185], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 220, 185, 0], .scotland, (.wholeStarted ⟨2012, 2, 24, by decide +kernel⟩)),
  ([208, 115, 23, 220, 185, 111], .scotland, (.wholeStarted ⟨2012, 2, 24, by decide +kernel⟩)),
  ([208, 115, 23, 220, 185, 130], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 220, 196], .scotland, (.fullyStartedBy ⟨2013, 1, 1, by decide +kernel⟩)),
  ([208, 115, 23, 220, 0], .england, .noWholeAuthorityLocated),
]
example : cases9_16.all (fun (p, t, v) => evaluate rules9 p t == v) = true := by decide +kernel

-- asp/2011/14
private def rules10 : List (IndexedScope × PlainDate) := [
  -- ssi/2011/270/article/2/1
  (⟨[[208, 115, 45, 220, 111], [208, 115, 45, 220, 141, 209], [208, 115, 45, 220, 174], [208, 115, 45, 220, 1], [208, 115, 45, 220, 34, 0], [208, 115, 45, 220, 34, 130], [208, 115, 45, 220, 34, 163], [208, 115, 45, 220, 45], [208, 115, 45, 220, 56], [208, 115, 45, 220, 67], [208, 115, 45, 220, 135], [208, 115, 45, 220, 137], [208, 115, 45, 220, 138]], [], (some [.scotland]), .whole⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- ssi/2011/270/article/2/2
  (⟨[[208, 115, 45, 220, 141, 207], [208, 115, 45, 220, 134]], [], (some [.scotland]), .qualified⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- ssi/2012/150/article/2/1
  (⟨[[208, 115, 45, 220, 0]], [], (some [.scotland]), .whole⟩, ⟨2012, 7, 1, by decide +kernel⟩),
  -- ssi/2012/150/article/2/2
  (⟨[[208, 115, 45, 220, 141, 207]], [], (some [.scotland]), .remainder⟩, ⟨2012, 7, 1, by decide +kernel⟩),
  -- ssi/2012/2/article/2/1
  (⟨[[208, 115, 45, 220, 34, 111], [208, 115, 45, 220, 34, 141], [208, 115, 45, 220, 34, 152]], [], (some [.scotland]), .whole⟩, ⟨2012, 1, 31, by decide +kernel⟩),
  -- ssi/2012/2/article/2/2
  (⟨[[208, 115, 45, 220, 78], [208, 115, 45, 220, 100], [208, 115, 45, 220, 129], [208, 115, 45, 220, 133, 111]], [], (some [.scotland]), .qualified⟩, ⟨2012, 1, 31, by decide +kernel⟩),
  -- ssi/2012/267/article/2
  (⟨[[208, 115, 45, 220, 133]], [], (some [.scotland]), .remainder⟩, ⟨2012, 11, 30, by decide +kernel⟩),
  -- ssi/2013/19/article/2
  (⟨[[208, 115, 45, 220, 134]], [], (some [.scotland]), .remainder⟩, ⟨2013, 5, 1, by decide +kernel⟩),
  -- ssi/2013/82/article/2/1
  (⟨[[208, 115, 45, 220, 130], [208, 115, 45, 220, 152], [208, 115, 45, 220, 185], [208, 115, 45, 220, 196], [208, 115, 45, 220, 12], [208, 115, 45, 220, 23], [208, 115, 45, 219]], [], (some [.scotland]), .whole⟩, ⟨2013, 4, 1, by decide +kernel⟩),
  -- ssi/2013/82/article/2/2
  (⟨[[208, 115, 45, 220, 163]], [], (some [.scotland]), .whole⟩, ⟨2013, 6, 1, by decide +kernel⟩),
  -- ssi/2015/326/article/2/2/a
  (⟨[[208, 115, 45, 220, 136, 0]], [], (some [.scotland]), .whole⟩, ⟨2015, 9, 22, by decide +kernel⟩),
  -- ssi/2015/326/article/2/2/b
  (⟨[[208, 115, 45, 220, 136, 141]], [], (some [.scotland]), .qualified⟩, ⟨2015, 9, 22, by decide +kernel⟩),
  -- ssi/2015/326/article/2/2/c
  (⟨[[208, 115, 45, 220, 136, 185]], [], (some [.scotland]), .whole⟩, ⟨2015, 9, 22, by decide +kernel⟩),
  -- ssi/2015/326/article/2/3
  (⟨[[208, 115, 45, 220, 136, 111], [208, 115, 45, 220, 136, 152], [208, 115, 45, 220, 136, 163], [208, 115, 45, 220, 136, 174]], [], (some [.scotland]), .whole⟩, ⟨2015, 12, 1, by decide +kernel⟩),
  -- ssi/2015/326/article/2/3
  (⟨[[208, 115, 45, 220, 136, 141]], [], (some [.scotland]), .remainder⟩, ⟨2015, 12, 1, by decide +kernel⟩),
]

private def cases10_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 219], .scotland, (.wholeStarted ⟨2013, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 0], .scotland, (.wholeStarted ⟨2012, 7, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 1], .scotland, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 12], .scotland, (.wholeStarted ⟨2013, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 23], .scotland, (.wholeStarted ⟨2013, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 34], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 34, 0], .scotland, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 34, 111], .scotland, (.wholeStarted ⟨2012, 1, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 34, 130], .scotland, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 34, 141], .scotland, (.wholeStarted ⟨2012, 1, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 34, 152], .scotland, (.wholeStarted ⟨2012, 1, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 34, 163], .scotland, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 45], .scotland, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 56], .scotland, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 67], .scotland, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 78], .scotland, .noWholeAuthorityLocated),
]
example : cases10_0.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

private def cases10_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 220, 89], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 100], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 111], .scotland, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 112], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 121], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 122], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 123], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 124], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 125], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 126], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 127], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 128], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 129], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 130], .scotland, (.wholeStarted ⟨2013, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 131], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 132], .scotland, .noWholeAuthorityLocated),
]
example : cases10_16.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

private def cases10_32 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 220, 133], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 220, 133, 111], .scotland, (.fullyStartedBy ⟨2012, 11, 30, by decide +kernel⟩)),
  ([208, 115, 45, 220, 134], .scotland, (.fullyStartedBy ⟨2013, 5, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 135], .scotland, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 136], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 136, 0], .scotland, (.wholeStarted ⟨2015, 9, 22, by decide +kernel⟩)),
  ([208, 115, 45, 220, 136, 111], .scotland, (.wholeStarted ⟨2015, 12, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 136, 141], .scotland, (.fullyStartedBy ⟨2015, 12, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 136, 152], .scotland, (.wholeStarted ⟨2015, 12, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 136, 163], .scotland, (.wholeStarted ⟨2015, 12, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 136, 174], .scotland, (.wholeStarted ⟨2015, 12, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 136, 185], .scotland, (.wholeStarted ⟨2015, 9, 22, by decide +kernel⟩)),
  ([208, 115, 45, 220, 137], .scotland, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 138], .scotland, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 139], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 140], .scotland, .noWholeAuthorityLocated),
]
example : cases10_32.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

private def cases10_48 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 45, 220, 141], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 141, 207], .scotland, (.fullyStartedBy ⟨2012, 7, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 141, 209], .scotland, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 142], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 143], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 45, 220, 152], .scotland, (.wholeStarted ⟨2013, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 163], .scotland, (.wholeStarted ⟨2013, 6, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 174], .scotland, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([208, 115, 45, 220, 185], .scotland, (.wholeStarted ⟨2013, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 196], .scotland, (.wholeStarted ⟨2013, 4, 1, by decide +kernel⟩)),
  ([208, 115, 45, 220, 0], .england, .noWholeAuthorityLocated),
]
example : cases10_48.all (fun (p, t, v) => evaluate rules10 p t == v) = true := by decide +kernel

-- asp/2011/15
private def rules11 : List (IndexedScope × PlainDate) := [
  -- ssi/2011/352/article/2
  (⟨[[208, 115, 56, 220, 0], [208, 115, 56, 220, 111], [208, 115, 56, 220, 130], [208, 115, 56, 220, 141], [208, 115, 56, 220, 152], [208, 115, 56, 220, 163], [208, 115, 56, 220, 174], [208, 115, 56, 220, 185], [208, 115, 56, 220, 196], [208, 115, 56, 220, 1], [208, 115, 56, 220, 12], [208, 115, 56, 220, 23], [208, 115, 56, 220, 34], [208, 115, 56, 220, 45], [208, 115, 56, 220, 56], [208, 115, 56, 220, 67], [208, 115, 56, 220, 78], [208, 115, 56, 220, 89]], [], (some [.scotland]), .whole⟩, ⟨2011, 11, 28, by decide +kernel⟩),
]

private def cases11_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 56, 220, 0], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 1], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 12], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 23], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 34], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 45], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 56], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 67], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 78], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 89], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 100], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 56, 220, 111], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 130], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 141], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 152], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 163], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
]
example : cases11_0.all (fun (p, t, v) => evaluate rules11 p t == v) = true := by decide +kernel

private def cases11_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 56, 220, 174], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 185], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 196], .scotland, (.wholeStarted ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 56, 220, 0], .england, .noWholeAuthorityLocated),
]
example : cases11_16.all (fun (p, t, v) => evaluate rules11 p t == v) = true := by decide +kernel

-- asp/2011/16
private def rules12 : List (IndexedScope × PlainDate) := [
  -- ssi/2011/365/article/3
  (⟨[[208, 115, 67, 220, 0], [208, 115, 67, 220, 111], [208, 115, 67, 220, 130], [208, 115, 67, 220, 141], [208, 115, 67, 220, 152], [208, 115, 67, 220, 163], [208, 115, 67, 220, 174], [208, 115, 67, 220, 185], [208, 115, 67, 220, 196], [208, 115, 67, 220, 1], [208, 115, 67, 220, 12], [208, 115, 67, 220, 23], [208, 115, 67, 220, 34], [208, 115, 67, 220, 45], [208, 115, 67, 220, 56], [208, 115, 67, 220, 67], [208, 115, 67, 219]], [], (some [.scotland]), .remainder⟩, ⟨2011, 11, 28, by decide +kernel⟩),
]

private def cases12_0 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 67, 219], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 0], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 1], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 12], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 23], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 34], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 45], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 56], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 67], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 78], .scotland, .noWholeAuthorityLocated),
  ([208, 115, 67, 220, 111], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 130], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 141], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 152], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 163], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 174], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
]
example : cases12_0.all (fun (p, t, v) => evaluate rules12 p t == v) = true := by decide +kernel

private def cases12_16 : List (List Nat × Territory × StartReading) := [
  ([208, 115, 67, 220, 185], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 196], .scotland, (.fullyStartedBy ⟨2011, 11, 28, by decide +kernel⟩)),
  ([208, 115, 67, 220, 0], .england, .noWholeAuthorityLocated),
]
example : cases12_16.all (fun (p, t, v) => evaluate rules12 p t == v) = true := by decide +kernel
