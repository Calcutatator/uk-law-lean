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

-- mwa/2011/1
private def rules0 : List (IndexedScope × PlainDate) := [
  -- mwa/2011/1/section/156/1/a
  (⟨[[192, 93, 0, 194, 0], [192, 93, 0, 196, 0]], [], none, .whole⟩, ⟨2011, 2, 9, by decide +kernel⟩),
  -- mwa/2011/1/section/156/1/b
  (⟨[[192, 93, 0, 194, 12], [192, 93, 0, 196, 57], [192, 93, 0, 196, 58], [192, 93, 0, 196, 59], [192, 93, 0, 196, 60], [192, 93, 0, 196, 61], [192, 93, 0, 196, 62], [192, 93, 0, 196, 63], [192, 93, 0, 196, 64]], [], none, .whole⟩, ⟨2011, 2, 9, by decide +kernel⟩),
  -- wsi/2011/1586/article/2/a
  (⟨[[192, 93, 0, 195, 0, 193, 103], [192, 93, 0, 195, 0, 193, 147], [192, 93, 0, 195, 0, 193, 158], [192, 93, 0, 195, 0, 193, 34], [192, 93, 0, 195, 0, 193, 94]], [], (some [.wales]), .whole⟩, ⟨2011, 6, 28, by decide +kernel⟩),
  -- wsi/2011/1586/article/2/a
  (⟨[[192, 93, 0, 196, 91, 91], [192, 93, 0, 196, 91, 103]], [], (some [.wales]), .qualified⟩, ⟨2011, 6, 28, by decide +kernel⟩),
  -- wsi/2011/1586/article/2/b
  (⟨[[192, 93, 0, 196, 43]], [], (some [.wales]), .whole⟩, ⟨2011, 6, 28, by decide +kernel⟩),
  -- wsi/2011/1586/article/2/c
  (⟨[[192, 93, 0, 196, 44]], [], (some [.wales]), .whole⟩, ⟨2011, 6, 28, by decide +kernel⟩),
  -- wsi/2011/1586/article/2/d
  (⟨[[192, 93, 0, 195, 23, 193, 0], [192, 93, 0, 195, 23, 193, 91], [192, 93, 0, 195, 23, 193, 136]], [], (some [.wales]), .whole⟩, ⟨2011, 6, 28, by decide +kernel⟩),
  -- wsi/2011/1586/article/2/d
  (⟨[[192, 93, 0, 196, 52]], [], (some [.wales]), .qualified⟩, ⟨2011, 6, 28, by decide +kernel⟩),
  -- wsi/2012/1096/article/2/a
  (⟨[[192, 93, 0, 196, 95]], [[192, 93, 0, 196, 95, 91, 187], [192, 93, 0, 196, 95, 91, 188], [192, 93, 0, 196, 95, 91, 190], [192, 93, 0, 196, 95, 169]], none, .whole⟩, ⟨2012, 4, 17, by decide +kernel⟩),
  -- wsi/2012/1096/article/2/b
  (⟨[[192, 93, 0, 196, 97]], [], none, .whole⟩, ⟨2012, 4, 17, by decide +kernel⟩),
  -- wsi/2012/1096/article/2/c
  (⟨[[192, 93, 0, 196, 119]], [], none, .whole⟩, ⟨2012, 4, 17, by decide +kernel⟩),
  -- wsi/2012/1423/article/2/a
  (⟨[[192, 93, 0, 196, 114], [192, 93, 0, 196, 12]], [], none, .whole⟩, ⟨2012, 6, 1, by decide +kernel⟩),
  -- wsi/2012/1423/article/2/b
  (⟨[[192, 93, 0, 196, 50, 0]], [], none, .qualified⟩, ⟨2012, 6, 1, by decide +kernel⟩),
  -- wsi/2012/1423/article/2/c
  (⟨[[192, 93, 0, 196, 50, 103, 186]], [], none, .qualified⟩, ⟨2012, 6, 1, by decide +kernel⟩),
  -- wsi/2012/223/article/2/a
  (⟨[[192, 93, 0, 196, 54]], [], none, .whole⟩, ⟨2012, 2, 5, by decide +kernel⟩),
  -- wsi/2012/223/article/2/b
  (⟨[[192, 93, 0, 196, 55]], [], none, .whole⟩, ⟨2012, 2, 5, by decide +kernel⟩),
  -- wsi/2012/46/article/2/a
  (⟨[[192, 93, 0, 196, 96, 114]], [], none, .whole⟩, ⟨2012, 1, 10, by decide +kernel⟩),
  -- wsi/2012/46/article/2/b
  (⟨[[192, 93, 0, 195, 114, 193, 0], [192, 93, 0, 195, 114, 193, 125], [192, 93, 0, 195, 114, 193, 1], [192, 93, 0, 195, 114, 193, 12]], [], none, .whole⟩, ⟨2012, 1, 10, by decide +kernel⟩),
  -- wsi/2012/46/article/2/b
  (⟨[[192, 93, 0, 196, 96, 0]], [], none, .qualified⟩, ⟨2012, 1, 10, by decide +kernel⟩),
  -- wsi/2012/969/article/2/a
  (⟨[[192, 93, 0, 196, 91], [192, 93, 0, 196, 96], [192, 93, 0, 196, 43], [192, 93, 0, 196, 44], [192, 93, 0, 196, 52]], [], none, .remainder⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/b
  (⟨[[192, 93, 0, 195, 0], [192, 93, 0, 195, 114], [192, 93, 0, 195, 23]], [], none, .remainder⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/c
  (⟨[[192, 93, 0, 196, 103], [192, 93, 0, 196, 125], [192, 93, 0, 196, 136]], [], none, .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/d
  (⟨[[192, 93, 0, 196, 147]], [[192, 93, 0, 196, 147, 91], [192, 93, 0, 196, 147, 136], [192, 93, 0, 196, 147, 103, 187], [192, 93, 0, 196, 147, 114], [192, 93, 0, 196, 147, 158], [192, 93, 0, 196, 147, 1]], none, .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/e
  (⟨[[192, 93, 0, 195, 91]], [[192, 93, 0, 195, 91, 193, 158, 91, 186]], none, .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/f
  (⟨[[192, 93, 0, 196, 158], [192, 93, 0, 196, 169], [192, 93, 0, 196, 1], [192, 93, 0, 196, 23], [192, 93, 0, 196, 34], [192, 93, 0, 196, 45], [192, 93, 0, 196, 56]], [], none, .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/g
  (⟨[[192, 93, 0, 196, 67]], [[192, 93, 0, 196, 67, 91, 186], [192, 93, 0, 196, 67, 91, 187]], none, .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/h
  (⟨[[192, 93, 0, 196, 78], [192, 93, 0, 196, 89], [192, 93, 0, 196, 90]], [], none, .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/i/i
  (⟨[[192, 93, 0, 194, 114, 189, 91], [192, 93, 0, 196, 99], [192, 93, 0, 196, 100], [192, 93, 0, 196, 101], [192, 93, 0, 196, 102], [192, 93, 0, 196, 104], [192, 93, 0, 196, 105], [192, 93, 0, 196, 106], [192, 93, 0, 194, 114, 189, 103], [192, 93, 0, 196, 107], [192, 93, 0, 196, 108], [192, 93, 0, 196, 109], [192, 93, 0, 194, 114, 189, 114], [192, 93, 0, 196, 110], [192, 93, 0, 196, 111], [192, 93, 0, 196, 112], [192, 93, 0, 194, 114, 189, 125], [192, 93, 0, 196, 113], [192, 93, 0, 196, 115], [192, 93, 0, 196, 116], [192, 93, 0, 196, 117], [192, 93, 0, 196, 118]], [], none, .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/i/ii
  (⟨[[192, 93, 0, 194, 114, 189, 158], [192, 93, 0, 196, 138], [192, 93, 0, 196, 139], [192, 93, 0, 196, 140], [192, 93, 0, 196, 141], [192, 93, 0, 196, 142], [192, 93, 0, 196, 143]], [], none, .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/i/iii
  (⟨[[192, 93, 0, 196, 144], [192, 93, 0, 196, 145], [192, 93, 0, 196, 148]], [], none, .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/j
  (⟨[[192, 93, 0, 195, 125], [192, 93, 0, 195, 136], [192, 93, 0, 195, 147], [192, 93, 0, 195, 158], [192, 93, 0, 195, 169]], [], none, .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/k
  (⟨[[192, 93, 0, 194, 136], [192, 93, 0, 196, 14], [192, 93, 0, 196, 15], [192, 93, 0, 196, 16], [192, 93, 0, 196, 17], [192, 93, 0, 196, 18], [192, 93, 0, 196, 19], [192, 93, 0, 196, 20], [192, 93, 0, 196, 21], [192, 93, 0, 196, 22]], [], none, .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/l
  (⟨[[192, 93, 0, 195, 12, 193, 169], [192, 93, 0, 195, 12, 193, 89]], [], none, .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/l
  (⟨[[192, 93, 0, 196, 24, 114]], [], none, .qualified⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/m
  (⟨[[192, 93, 0, 196, 39], [192, 93, 0, 196, 40], [192, 93, 0, 196, 41], [192, 93, 0, 196, 42]], [], none, .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/n
  (⟨[[192, 93, 0, 196, 46]], [[192, 93, 0, 196, 46, 0, 188], [192, 93, 0, 196, 46, 0, 190], [192, 93, 0, 196, 46, 0, 191]], none, .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/o
  (⟨[[192, 93, 0, 196, 47]], [], none, .qualified⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2012/969/article/2/p
  (⟨[[192, 93, 0, 196, 48], [192, 93, 0, 196, 49], [192, 93, 0, 196, 50, 103, 187], [192, 93, 0, 196, 53]], [], none, .whole⟩, ⟨2012, 4, 1, by decide +kernel⟩),
  -- wsi/2013/3140/article/2/a
  (⟨[[192, 93, 0, 196, 24, 91]], [], none, .whole⟩, ⟨2014, 1, 7, by decide +kernel⟩),
  -- wsi/2013/3140/article/2/b
  (⟨[[192, 93, 0, 196, 24, 103]], [], none, .whole⟩, ⟨2014, 1, 7, by decide +kernel⟩),
  -- wsi/2013/3140/article/2/c
  (⟨[[192, 93, 0, 196, 24, 114]], [], none, .remainder⟩, ⟨2014, 1, 7, by decide +kernel⟩),
  -- wsi/2013/3140/article/2/d
  (⟨[[192, 93, 0, 196, 27]], [], none, .whole⟩, ⟨2014, 1, 7, by decide +kernel⟩),
  -- wsi/2013/3140/article/2/e
  (⟨[[192, 93, 0, 196, 28]], [], none, .whole⟩, ⟨2014, 1, 7, by decide +kernel⟩),
  -- wsi/2013/3140/article/2/f
  (⟨[[192, 93, 0, 196, 29]], [], none, .whole⟩, ⟨2014, 1, 7, by decide +kernel⟩),
  -- wsi/2013/3140/article/2/g
  (⟨[[192, 93, 0, 196, 31]], [], none, .whole⟩, ⟨2014, 1, 7, by decide +kernel⟩),
  -- wsi/2013/3140/article/2/h
  (⟨[[192, 93, 0, 196, 32]], [], none, .whole⟩, ⟨2014, 1, 7, by decide +kernel⟩),
  -- wsi/2013/3140/article/2/i
  (⟨[[192, 93, 0, 196, 36]], [], none, .whole⟩, ⟨2014, 1, 7, by decide +kernel⟩),
  -- wsi/2013/3140/article/2/j
  (⟨[[192, 93, 0, 196, 38]], [], none, .whole⟩, ⟨2014, 1, 7, by decide +kernel⟩),
  -- wsi/2013/3140/article/2/k
  (⟨[[192, 93, 0, 195, 12]], [], none, .remainder⟩, ⟨2014, 1, 7, by decide +kernel⟩),
  -- wsi/2015/1217/article/2
  (⟨[[192, 93, 0, 194, 147], [192, 93, 0, 196, 24], [192, 93, 0, 196, 25], [192, 93, 0, 196, 26], [192, 93, 0, 196, 27], [192, 93, 0, 196, 28], [192, 93, 0, 196, 29], [192, 93, 0, 196, 30], [192, 93, 0, 196, 31], [192, 93, 0, 196, 32], [192, 93, 0, 196, 33], [192, 93, 0, 196, 35], [192, 93, 0, 196, 36], [192, 93, 0, 196, 37], [192, 93, 0, 196, 38]], [], none, .remainder⟩, ⟨2015, 4, 30, by decide +kernel⟩),
  -- wsi/2015/1413/article/2/a
  (⟨[[192, 93, 0, 196, 50, 103, 186]], [], (some [.scotland, .northernIreland]), .remainder⟩, ⟨2015, 7, 6, by decide +kernel⟩),
  -- wsi/2015/1413/article/2/b
  (⟨[[192, 93, 0, 196, 51, 91]], [], (some [.scotland, .northernIreland]), .remainder⟩, ⟨2015, 7, 6, by decide +kernel⟩),
  -- wsi/2015/1413/article/3/a
  (⟨[[192, 93, 0, 194, 91], [192, 93, 0, 196, 91], [192, 93, 0, 196, 103], [192, 93, 0, 196, 114], [192, 93, 0, 196, 125], [192, 93, 0, 196, 136], [192, 93, 0, 196, 147], [192, 93, 0, 196, 158], [192, 93, 0, 196, 169], [192, 93, 0, 196, 1], [192, 93, 0, 196, 12], [192, 93, 0, 196, 23], [192, 93, 0, 196, 34], [192, 93, 0, 196, 45], [192, 93, 0, 196, 56], [192, 93, 0, 196, 67], [192, 93, 0, 196, 78], [192, 93, 0, 196, 89], [192, 93, 0, 196, 90], [192, 93, 0, 196, 92], [192, 93, 0, 196, 94], [192, 93, 0, 196, 95]], [], none, .remainder⟩, ⟨2015, 7, 7, by decide +kernel⟩),
  -- wsi/2015/1413/article/3/b
  (⟨[[192, 93, 0, 194, 114], [192, 93, 0, 196, 98], [192, 93, 0, 196, 99], [192, 93, 0, 196, 100], [192, 93, 0, 196, 101], [192, 93, 0, 196, 102], [192, 93, 0, 196, 104], [192, 93, 0, 196, 105], [192, 93, 0, 196, 106], [192, 93, 0, 196, 107], [192, 93, 0, 196, 108], [192, 93, 0, 196, 109], [192, 93, 0, 196, 110], [192, 93, 0, 196, 111], [192, 93, 0, 196, 112], [192, 93, 0, 196, 113], [192, 93, 0, 196, 115], [192, 93, 0, 196, 116], [192, 93, 0, 196, 117], [192, 93, 0, 196, 118], [192, 93, 0, 196, 119], [192, 93, 0, 196, 120], [192, 93, 0, 196, 121], [192, 93, 0, 196, 122], [192, 93, 0, 196, 123], [192, 93, 0, 196, 124], [192, 93, 0, 196, 126], [192, 93, 0, 196, 127], [192, 93, 0, 196, 128], [192, 93, 0, 196, 129], [192, 93, 0, 196, 130], [192, 93, 0, 196, 131], [192, 93, 0, 196, 132], [192, 93, 0, 196, 133], [192, 93, 0, 196, 134], [192, 93, 0, 196, 135], [192, 93, 0, 196, 137], [192, 93, 0, 196, 138], [192, 93, 0, 196, 139], [192, 93, 0, 196, 140], [192, 93, 0, 196, 141], [192, 93, 0, 196, 142], [192, 93, 0, 196, 143], [192, 93, 0, 196, 144], [192, 93, 0, 196, 145], [192, 93, 0, 196, 146], [192, 93, 0, 196, 148]], [], none, .remainder⟩, ⟨2015, 7, 7, by decide +kernel⟩),
  -- wsi/2015/1413/article/3/c
  (⟨[[192, 93, 0, 196, 149], [192, 93, 0, 196, 150], [192, 93, 0, 196, 151], [192, 93, 0, 196, 152], [192, 93, 0, 196, 153], [192, 93, 0, 196, 154], [192, 93, 0, 196, 155], [192, 93, 0, 196, 156], [192, 93, 0, 196, 157], [192, 93, 0, 196, 159], [192, 93, 0, 196, 160], [192, 93, 0, 196, 161], [192, 93, 0, 196, 162], [192, 93, 0, 196, 163], [192, 93, 0, 196, 164], [192, 93, 0, 196, 165], [192, 93, 0, 196, 166], [192, 93, 0, 196, 167], [192, 93, 0, 196, 168], [192, 93, 0, 196, 170], [192, 93, 0, 196, 171], [192, 93, 0, 196, 172], [192, 93, 0, 196, 173], [192, 93, 0, 196, 174], [192, 93, 0, 196, 175], [192, 93, 0, 196, 176], [192, 93, 0, 196, 177], [192, 93, 0, 196, 178], [192, 93, 0, 196, 179], [192, 93, 0, 196, 2], [192, 93, 0, 196, 3], [192, 93, 0, 196, 4], [192, 93, 0, 196, 5], [192, 93, 0, 196, 6], [192, 93, 0, 196, 7], [192, 93, 0, 196, 8], [192, 93, 0, 196, 9], [192, 93, 0, 196, 11], [192, 93, 0, 196, 13]], [], none, .whole⟩, ⟨2015, 7, 7, by decide +kernel⟩),
  -- wsi/2015/1413/article/3/d
  (⟨[[192, 93, 0, 194, 158], [192, 93, 0, 196, 39], [192, 93, 0, 196, 40], [192, 93, 0, 196, 41], [192, 93, 0, 196, 42], [192, 93, 0, 196, 43], [192, 93, 0, 196, 44], [192, 93, 0, 196, 46], [192, 93, 0, 196, 47], [192, 93, 0, 196, 48]], [], none, .remainder⟩, ⟨2015, 7, 7, by decide +kernel⟩),
  -- wsi/2015/1413/article/3/e
  (⟨[[192, 93, 0, 196, 50, 0], [192, 93, 0, 196, 50, 91], [192, 93, 0, 196, 50, 103, 186]], [], none, .remainder⟩, ⟨2015, 7, 7, by decide +kernel⟩),
  -- wsi/2015/1413/article/3/f
  (⟨[[192, 93, 0, 195, 91]], [], none, .remainder⟩, ⟨2015, 7, 7, by decide +kernel⟩),
  -- wsi/2015/1413/article/3/g
  (⟨[[192, 93, 0, 195, 103]], [], none, .whole⟩, ⟨2015, 7, 7, by decide +kernel⟩),
  -- wsi/2015/1413/article/3/h
  (⟨[[192, 93, 0, 195, 1]], [], none, .whole⟩, ⟨2015, 7, 7, by decide +kernel⟩),
  -- wsi/2015/985/article/2
  (⟨[[192, 93, 0, 196, 10]], [], none, .qualified⟩, ⟨2015, 3, 25, by decide +kernel⟩),
]

private def cases0_0 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 0, 196, 0], .wales, (.wholeStarted ⟨2011, 2, 9, by decide +kernel⟩)),
  ([192, 93, 0, 196, 91], .wales, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 103], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 114], .wales, (.wholeStarted ⟨2012, 6, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 125], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 136], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 147], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 158], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 169], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 1], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 12], .wales, (.wholeStarted ⟨2012, 6, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 23], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 34], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 45], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 56], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 67], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
]
example : cases0_0.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_16 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 0, 196, 78], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 89], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 90], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 92], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 94], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 95], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 96], .wales, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 97], .wales, (.wholeStarted ⟨2012, 4, 17, by decide +kernel⟩)),
  ([192, 93, 0, 196, 98], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 99], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 100], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 101], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 102], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 104], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 105], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 106], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
]
example : cases0_16.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_32 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 0, 196, 107], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 108], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 109], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 110], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 111], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 112], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 113], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 115], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 116], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 117], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 118], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 119], .wales, (.wholeStarted ⟨2012, 4, 17, by decide +kernel⟩)),
  ([192, 93, 0, 196, 120], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 121], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 122], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 123], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
]
example : cases0_32.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_48 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 0, 196, 124], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 126], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 127], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 128], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 129], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 130], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 131], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 132], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 133], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 134], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 135], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 137], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 138], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 139], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 140], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 141], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
]
example : cases0_48.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_64 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 0, 196, 142], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 143], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 144], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 145], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 146], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 148], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 149], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 150], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 151], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 152], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 153], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 154], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 155], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 156], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 157], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 159], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
]
example : cases0_64.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_80 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 0, 196, 160], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 161], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 162], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 163], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 164], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 165], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 166], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 167], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 168], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 170], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 171], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 172], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 173], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 174], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 175], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 176], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
]
example : cases0_80.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_96 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 0, 196, 177], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 178], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 179], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 2], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 3], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 4], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 5], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 6], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 7], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 8], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 9], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 10], .wales, .noWholeAuthorityLocated),
  ([192, 93, 0, 196, 11], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 13], .wales, (.wholeStarted ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 14], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 15], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
]
example : cases0_96.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_112 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 0, 196, 16], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 17], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 18], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 19], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 20], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 21], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 22], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 24], .wales, (.fullyStartedBy ⟨2015, 4, 30, by decide +kernel⟩)),
  ([192, 93, 0, 196, 25], .wales, (.fullyStartedBy ⟨2015, 4, 30, by decide +kernel⟩)),
  ([192, 93, 0, 196, 26], .wales, (.fullyStartedBy ⟨2015, 4, 30, by decide +kernel⟩)),
  ([192, 93, 0, 196, 27], .wales, (.wholeStarted ⟨2014, 1, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 28], .wales, (.wholeStarted ⟨2014, 1, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 29], .wales, (.wholeStarted ⟨2014, 1, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 30], .wales, (.fullyStartedBy ⟨2015, 4, 30, by decide +kernel⟩)),
  ([192, 93, 0, 196, 31], .wales, (.wholeStarted ⟨2014, 1, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 32], .wales, (.wholeStarted ⟨2014, 1, 7, by decide +kernel⟩)),
]
example : cases0_112.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_128 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 0, 196, 33], .wales, (.fullyStartedBy ⟨2015, 4, 30, by decide +kernel⟩)),
  ([192, 93, 0, 196, 35], .wales, (.fullyStartedBy ⟨2015, 4, 30, by decide +kernel⟩)),
  ([192, 93, 0, 196, 36], .wales, (.wholeStarted ⟨2014, 1, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 37], .wales, (.fullyStartedBy ⟨2015, 4, 30, by decide +kernel⟩)),
  ([192, 93, 0, 196, 38], .wales, (.wholeStarted ⟨2014, 1, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 39], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 40], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 41], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 42], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 43], .wales, (.wholeStarted ⟨2011, 6, 28, by decide +kernel⟩)),
  ([192, 93, 0, 196, 44], .wales, (.wholeStarted ⟨2011, 6, 28, by decide +kernel⟩)),
  ([192, 93, 0, 196, 46], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 47], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 48], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 49], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 50], .wales, .noWholeAuthorityLocated),
]
example : cases0_128.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_144 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 0, 196, 51], .wales, .noWholeAuthorityLocated),
  ([192, 93, 0, 196, 52], .wales, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 53], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 54], .wales, (.wholeStarted ⟨2012, 2, 5, by decide +kernel⟩)),
  ([192, 93, 0, 196, 55], .wales, (.wholeStarted ⟨2012, 2, 5, by decide +kernel⟩)),
  ([192, 93, 0, 196, 57], .wales, (.wholeStarted ⟨2011, 2, 9, by decide +kernel⟩)),
  ([192, 93, 0, 196, 58], .wales, (.wholeStarted ⟨2011, 2, 9, by decide +kernel⟩)),
  ([192, 93, 0, 196, 59], .wales, (.wholeStarted ⟨2011, 2, 9, by decide +kernel⟩)),
  ([192, 93, 0, 196, 60], .wales, (.wholeStarted ⟨2011, 2, 9, by decide +kernel⟩)),
  ([192, 93, 0, 196, 61], .wales, (.wholeStarted ⟨2011, 2, 9, by decide +kernel⟩)),
  ([192, 93, 0, 196, 62], .wales, (.wholeStarted ⟨2011, 2, 9, by decide +kernel⟩)),
  ([192, 93, 0, 196, 63], .wales, (.wholeStarted ⟨2011, 2, 9, by decide +kernel⟩)),
  ([192, 93, 0, 196, 64], .wales, (.wholeStarted ⟨2011, 2, 9, by decide +kernel⟩)),
  ([192, 93, 0, 196, 147, 91], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 147, 103, 186], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 147, 103, 187], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
]
example : cases0_144.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_160 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 0, 196, 67, 91, 187], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 67, 91, 188], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 95, 91, 186], .wales, (.wholeStarted ⟨2012, 4, 17, by decide +kernel⟩)),
  ([192, 93, 0, 196, 95, 91, 187], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 95, 169], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 46, 0, 187], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 46, 0, 188], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 50, 103, 186], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 51, 91], .wales, .noWholeAuthorityLocated),
  ([192, 93, 0, 195, 91, 193, 158, 91, 186], .wales, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 195, 91, 193, 158, 91, 187], .wales, (.wholeStarted ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 43], .england, (.fullyStartedBy ⟨2012, 4, 1, by decide +kernel⟩)),
  ([192, 93, 0, 196, 50, 103, 186], .england, (.fullyStartedBy ⟨2015, 7, 7, by decide +kernel⟩)),
  ([192, 93, 0, 196, 51, 91], .england, .noWholeAuthorityLocated),
  ([192, 93, 0, 196, 50, 103, 186], .scotland, (.fullyStartedBy ⟨2015, 7, 6, by decide +kernel⟩)),
  ([192, 93, 0, 196, 51, 91], .scotland, (.fullyStartedBy ⟨2015, 7, 6, by decide +kernel⟩)),
]
example : cases0_160.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

private def cases0_176 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 0, 196, 50, 103, 186], .northernIreland, (.fullyStartedBy ⟨2015, 7, 6, by decide +kernel⟩)),
  ([192, 93, 0, 196, 51, 91], .northernIreland, (.fullyStartedBy ⟨2015, 7, 6, by decide +kernel⟩)),
]
example : cases0_176.all (fun (p, t, v) => evaluate rules0 p t == v) = true := by decide +kernel

-- mwa/2011/2
private def rules1 : List (IndexedScope × PlainDate) := [
  -- mwa/2011/2/section/11
  (⟨[[192, 93, 91]], [], none, .whole⟩, ⟨2011, 5, 16, by decide +kernel⟩),
]

private def cases1_0 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 91, 196, 0], .wales, (.wholeStarted ⟨2011, 5, 16, by decide +kernel⟩)),
  ([192, 93, 91, 196, 91], .wales, (.wholeStarted ⟨2011, 5, 16, by decide +kernel⟩)),
  ([192, 93, 91, 196, 103], .wales, (.wholeStarted ⟨2011, 5, 16, by decide +kernel⟩)),
  ([192, 93, 91, 196, 114], .wales, (.wholeStarted ⟨2011, 5, 16, by decide +kernel⟩)),
  ([192, 93, 91, 196, 125], .wales, (.wholeStarted ⟨2011, 5, 16, by decide +kernel⟩)),
  ([192, 93, 91, 196, 136], .wales, (.wholeStarted ⟨2011, 5, 16, by decide +kernel⟩)),
  ([192, 93, 91, 196, 147], .wales, (.wholeStarted ⟨2011, 5, 16, by decide +kernel⟩)),
  ([192, 93, 91, 196, 158], .wales, (.wholeStarted ⟨2011, 5, 16, by decide +kernel⟩)),
  ([192, 93, 91, 196, 169], .wales, (.wholeStarted ⟨2011, 5, 16, by decide +kernel⟩)),
  ([192, 93, 91, 196, 1], .wales, (.wholeStarted ⟨2011, 5, 16, by decide +kernel⟩)),
  ([192, 93, 91, 196, 12], .wales, (.wholeStarted ⟨2011, 5, 16, by decide +kernel⟩)),
  ([192, 93, 91, 196, 23], .wales, (.wholeStarted ⟨2011, 5, 16, by decide +kernel⟩)),
]
example : cases1_0.all (fun (p, t, v) => evaluate rules1 p t == v) = true := by decide +kernel

-- mwa/2011/3
private def rules2 : List (IndexedScope × PlainDate) := [
  -- mwa/2011/3/section/9/2/b
  (⟨[[192, 93, 103, 196, 136], [192, 93, 103, 196, 147], [192, 93, 103, 196, 158]], [], none, .whole⟩, ⟨2011, 4, 8, by decide +kernel⟩),
  -- mwa/2011/3/section/9/2/c
  (⟨[[192, 93, 103, 196, 169]], [], none, .whole⟩, ⟨2011, 4, 8, by decide +kernel⟩),
  -- wsi/2013/2727/article/2/1/a
  (⟨[[192, 93, 103, 196, 0, 0], [192, 93, 103, 196, 0, 91], [192, 93, 103, 196, 0, 103]], [], none, .qualified⟩, ⟨2014, 4, 30, by decide +kernel⟩),
  -- wsi/2013/2727/article/2/1/b
  (⟨[[192, 93, 103, 196, 0, 114]], [], none, .qualified⟩, ⟨2014, 4, 30, by decide +kernel⟩),
  -- wsi/2013/2727/article/2/1/c
  (⟨[[192, 93, 103, 196, 0, 125]], [], none, .qualified⟩, ⟨2014, 4, 30, by decide +kernel⟩),
  -- wsi/2013/2727/article/2/1/a
  (⟨[[192, 93, 103, 196, 0, 0], [192, 93, 103, 196, 0, 91], [192, 93, 103, 196, 0, 103]], [], none, .qualified⟩, ⟨2016, 1, 1, by decide +kernel⟩),
  -- wsi/2013/2727/article/2/1/b
  (⟨[[192, 93, 103, 196, 0, 114]], [], none, .qualified⟩, ⟨2016, 1, 1, by decide +kernel⟩),
  -- wsi/2013/2727/article/2/1/c
  (⟨[[192, 93, 103, 196, 0, 125]], [], none, .qualified⟩, ⟨2016, 1, 1, by decide +kernel⟩),
]

private def cases2_0 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 103, 196, 0], .wales, .noWholeAuthorityLocated),
  ([192, 93, 103, 196, 91], .wales, .noWholeAuthorityLocated),
  ([192, 93, 103, 196, 103], .wales, .noWholeAuthorityLocated),
  ([192, 93, 103, 196, 114], .wales, .noWholeAuthorityLocated),
  ([192, 93, 103, 196, 125], .wales, .noWholeAuthorityLocated),
  ([192, 93, 103, 196, 136], .wales, (.wholeStarted ⟨2011, 4, 8, by decide +kernel⟩)),
  ([192, 93, 103, 196, 147], .wales, (.wholeStarted ⟨2011, 4, 8, by decide +kernel⟩)),
  ([192, 93, 103, 196, 158], .wales, (.wholeStarted ⟨2011, 4, 8, by decide +kernel⟩)),
  ([192, 93, 103, 196, 169], .wales, (.wholeStarted ⟨2011, 4, 8, by decide +kernel⟩)),
  ([192, 93, 103, 196, 0, 0], .wales, .noWholeAuthorityLocated),
  ([192, 93, 103, 196, 0, 114], .wales, .noWholeAuthorityLocated),
  ([192, 93, 103, 196, 103, 0], .wales, .noWholeAuthorityLocated),
]
example : cases2_0.all (fun (p, t, v) => evaluate rules2 p t == v) = true := by decide +kernel

-- mwa/2011/4
private def rules3 : List (IndexedScope × PlainDate) := [
  -- mwa/2011/4/section/178/1/a
  (⟨[[192, 93, 114, 196, 134], [192, 93, 114, 196, 155], [192, 93, 114, 196, 157], [192, 93, 114, 196, 159], [192, 93, 114, 196, 66]], [], none, .whole⟩, ⟨2011, 5, 11, by decide +kernel⟩),
  -- mwa/2011/4/section/178/1/b
  (⟨[[192, 93, 114, 196, 81], [192, 93, 114, 196, 82], [192, 93, 114, 196, 83], [192, 93, 114, 196, 84], [192, 93, 114, 196, 86], [192, 93, 114, 196, 87], [192, 93, 114, 196, 88]], [], none, .whole⟩, ⟨2011, 5, 11, by decide +kernel⟩),
  -- mwa/2011/4/section/178/1/c
  (⟨[[192, 93, 114, 195, 114, 194, 184]], [], none, .whole⟩, ⟨2011, 5, 11, by decide +kernel⟩),
  -- mwa/2011/4/section/178/2/a
  (⟨[[192, 93, 114, 194, 103], [192, 93, 114, 196, 108], [192, 93, 114, 196, 109], [192, 93, 114, 196, 110], [192, 93, 114, 194, 114], [192, 93, 114, 196, 111], [192, 93, 114, 196, 112], [192, 93, 114, 196, 113], [192, 93, 114, 196, 115], [192, 93, 114, 196, 116], [192, 93, 114, 196, 117], [192, 93, 114, 196, 118], [192, 93, 114, 196, 119], [192, 93, 114, 196, 120], [192, 93, 114, 196, 121], [192, 93, 114, 196, 122], [192, 93, 114, 196, 123], [192, 93, 114, 196, 124], [192, 93, 114, 196, 126], [192, 93, 114, 196, 127], [192, 93, 114, 196, 128], [192, 93, 114, 196, 129], [192, 93, 114, 196, 130]], [], none, .whole⟩, ⟨2011, 7, 10, by decide +kernel⟩),
  -- mwa/2011/4/section/178/2/b
  (⟨[[192, 93, 114, 196, 131], [192, 93, 114, 196, 154]], [], none, .whole⟩, ⟨2011, 7, 10, by decide +kernel⟩),
  -- mwa/2011/4/section/178/2/c
  (⟨[[192, 93, 114, 194, 147, 189, 91], [192, 93, 114, 196, 2], [192, 93, 114, 196, 3], [192, 93, 114, 196, 4], [192, 93, 114, 196, 5], [192, 93, 114, 196, 6], [192, 93, 114, 196, 7], [192, 93, 114, 196, 8], [192, 93, 114, 196, 9], [192, 93, 114, 196, 10], [192, 93, 114, 196, 11], [192, 93, 114, 196, 13], [192, 93, 114, 196, 14], [192, 93, 114, 196, 15], [192, 93, 114, 196, 16], [192, 93, 114, 196, 17], [192, 93, 114, 196, 18], [192, 93, 114, 194, 147, 189, 103], [192, 93, 114, 196, 19], [192, 93, 114, 196, 20], [192, 93, 114, 194, 147, 189, 114], [192, 93, 114, 196, 21], [192, 93, 114, 196, 22], [192, 93, 114, 196, 24], [192, 93, 114, 196, 25], [192, 93, 114, 194, 147, 189, 125], [192, 93, 114, 196, 26], [192, 93, 114, 196, 27], [192, 93, 114, 196, 28], [192, 93, 114, 196, 29], [192, 93, 114, 194, 147, 189, 136], [192, 93, 114, 196, 30], [192, 93, 114, 196, 31], [192, 93, 114, 196, 32], [192, 93, 114, 194, 147, 189, 147], [192, 93, 114, 196, 33], [192, 93, 114, 194, 147, 189, 158], [192, 93, 114, 196, 35], [192, 93, 114, 196, 36], [192, 93, 114, 196, 37], [192, 93, 114, 196, 38], [192, 93, 114, 194, 147, 189, 169], [192, 93, 114, 196, 39], [192, 93, 114, 196, 40], [192, 93, 114, 196, 41], [192, 93, 114, 196, 42], [192, 93, 114, 196, 43], [192, 93, 114, 196, 44], [192, 93, 114, 196, 46]], [], none, .whole⟩, ⟨2011, 7, 10, by decide +kernel⟩),
  -- mwa/2011/4/section/178/2/d
  (⟨[[192, 93, 114, 195, 114, 194, 181], [192, 93, 114, 195, 114, 194, 182]], [], none, .whole⟩, ⟨2011, 7, 10, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/a
  (⟨[[192, 93, 114, 196, 0], [192, 93, 114, 196, 91], [192, 93, 114, 196, 103]], [], (some [.wales]), .whole⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/b
  (⟨[[192, 93, 114, 196, 47]], [], (some [.wales]), .whole⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/e
  (⟨[[192, 93, 114, 196, 50]], [], (some [.wales]), .whole⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/g
  (⟨[[192, 93, 114, 196, 52]], [], (some [.wales]), .whole⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/q
  (⟨[[192, 93, 114, 196, 65]], [], (some [.wales]), .whole⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/r
  (⟨[[192, 93, 114, 196, 69]], [], (some [.wales]), .whole⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/c
  (⟨[[192, 93, 114, 196, 48]], [], (some [.wales]), .qualified⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/d
  (⟨[[192, 93, 114, 196, 49]], [], (some [.wales]), .qualified⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/f
  (⟨[[192, 93, 114, 196, 51]], [], (some [.wales]), .qualified⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/h
  (⟨[[192, 93, 114, 196, 54]], [], (some [.wales]), .qualified⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/i
  (⟨[[192, 93, 114, 196, 55]], [], (some [.wales]), .qualified⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/j
  (⟨[[192, 93, 114, 196, 57]], [], (some [.wales]), .qualified⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/k
  (⟨[[192, 93, 114, 196, 58]], [], (some [.wales]), .qualified⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/l
  (⟨[[192, 93, 114, 196, 59]], [], (some [.wales]), .qualified⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/m
  (⟨[[192, 93, 114, 196, 61]], [], (some [.wales]), .qualified⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/o
  (⟨[[192, 93, 114, 196, 63]], [], (some [.wales]), .qualified⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/p
  (⟨[[192, 93, 114, 196, 64]], [], (some [.wales]), .qualified⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/n
  (⟨[[192, 93, 114, 196, 62, 91], [192, 93, 114, 196, 62, 103], [192, 93, 114, 196, 62, 114]], [], (some [.wales]), .qualified⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/s
  (⟨[[192, 93, 114, 196, 70], [192, 93, 114, 196, 71], [192, 93, 114, 196, 72], [192, 93, 114, 196, 73], [192, 93, 114, 196, 74], [192, 93, 114, 196, 75], [192, 93, 114, 196, 76], [192, 93, 114, 196, 77], [192, 93, 114, 196, 79], [192, 93, 114, 196, 80]], [], (some [.wales]), .whole⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2011/2011/article/2/t
  (⟨[[192, 93, 114, 195, 91]], [], (some [.wales]), .whole⟩, ⟨2011, 8, 31, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/a
  (⟨[[192, 93, 114, 196, 125], [192, 93, 114, 196, 136], [192, 93, 114, 196, 147]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/b
  (⟨[[192, 93, 114, 196, 158], [192, 93, 114, 196, 169], [192, 93, 114, 196, 1], [192, 93, 114, 196, 12], [192, 93, 114, 196, 23], [192, 93, 114, 196, 34], [192, 93, 114, 196, 45], [192, 93, 114, 196, 56], [192, 93, 114, 196, 67], [192, 93, 114, 196, 78], [192, 93, 114, 196, 89], [192, 93, 114, 196, 90], [192, 93, 114, 196, 92], [192, 93, 114, 196, 94], [192, 93, 114, 196, 95]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/c
  (⟨[[192, 93, 114, 196, 96], [192, 93, 114, 196, 97], [192, 93, 114, 196, 98], [192, 93, 114, 196, 99], [192, 93, 114, 196, 100], [192, 93, 114, 196, 101], [192, 93, 114, 196, 102], [192, 93, 114, 196, 104], [192, 93, 114, 196, 105], [192, 93, 114, 196, 106], [192, 93, 114, 196, 107]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/d
  (⟨[[192, 93, 114, 196, 132], [192, 93, 114, 196, 133]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/e
  (⟨[[192, 93, 114, 196, 138]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/f
  (⟨[[192, 93, 114, 196, 139]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/g
  (⟨[[192, 93, 114, 196, 140], [192, 93, 114, 196, 141], [192, 93, 114, 196, 142]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/h
  (⟨[[192, 93, 114, 196, 143], [192, 93, 114, 196, 144], [192, 93, 114, 196, 145], [192, 93, 114, 196, 146], [192, 93, 114, 196, 148], [192, 93, 114, 196, 149], [192, 93, 114, 196, 150], [192, 93, 114, 196, 151], [192, 93, 114, 196, 152], [192, 93, 114, 196, 153]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/i
  (⟨[[192, 93, 114, 196, 156]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/j
  (⟨[[192, 93, 114, 196, 160], [192, 93, 114, 196, 161], [192, 93, 114, 196, 162], [192, 93, 114, 196, 163], [192, 93, 114, 196, 164], [192, 93, 114, 196, 165], [192, 93, 114, 196, 166]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/k
  (⟨[[192, 93, 114, 196, 167], [192, 93, 114, 196, 168], [192, 93, 114, 196, 170], [192, 93, 114, 196, 171], [192, 93, 114, 196, 172], [192, 93, 114, 196, 173], [192, 93, 114, 196, 174], [192, 93, 114, 196, 175], [192, 93, 114, 196, 176], [192, 93, 114, 196, 177], [192, 93, 114, 196, 178], [192, 93, 114, 196, 179]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/l
  (⟨[[192, 93, 114, 196, 53]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/m
  (⟨[[192, 93, 114, 196, 60]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/n
  (⟨[[192, 93, 114, 196, 62, 0]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/o
  (⟨[[192, 93, 114, 196, 68]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/p
  (⟨[[192, 93, 114, 196, 85, 0]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/1/q
  (⟨[[192, 93, 114, 195, 103]], [], none, .whole⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/2/a
  (⟨[[192, 93, 114, 196, 48], [192, 93, 114, 196, 49]], [], none, .qualified⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/2/b
  (⟨[[192, 93, 114, 196, 51]], [], none, .qualified⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/2/c
  (⟨[[192, 93, 114, 196, 54]], [], none, .qualified⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/2/d
  (⟨[[192, 93, 114, 196, 55]], [], none, .qualified⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/2/e
  (⟨[[192, 93, 114, 196, 57]], [], none, .qualified⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/2/f
  (⟨[[192, 93, 114, 196, 58]], [], none, .qualified⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/2/g
  (⟨[[192, 93, 114, 196, 59]], [], none, .qualified⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/2/h
  (⟨[[192, 93, 114, 196, 61]], [], none, .qualified⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/2/i
  (⟨[[192, 93, 114, 196, 62, 91], [192, 93, 114, 196, 62, 103], [192, 93, 114, 196, 62, 114]], [], none, .qualified⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/2/j
  (⟨[[192, 93, 114, 196, 63]], [], none, .qualified⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/2/k
  (⟨[[192, 93, 114, 196, 64]], [], none, .qualified⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/2/l
  (⟨[[192, 93, 114, 196, 85, 91]], [], none, .qualified⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2012/1187/article/2/2/m
  (⟨[[192, 93, 114, 195, 114]], [], none, .qualified⟩, ⟨2012, 4, 30, by decide +kernel⟩),
  -- wsi/2014/453/article/2/a
  (⟨[[192, 93, 114, 196, 114]], [], none, .whole⟩, ⟨2014, 2, 28, by decide +kernel⟩),
  -- wsi/2014/453/article/2/b
  (⟨[[192, 93, 114, 196, 62, 125]], [], none, .whole⟩, ⟨2014, 2, 28, by decide +kernel⟩),
]

private def cases3_0 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 114, 196, 0], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 91], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 103], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 114], .wales, (.wholeStarted ⟨2014, 2, 28, by decide +kernel⟩)),
  ([192, 93, 114, 196, 125], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 136], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 147], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 158], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 169], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 1], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 12], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 23], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 34], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 45], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 56], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 67], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
]
example : cases3_0.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_16 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 114, 196, 78], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 89], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 90], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 92], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 94], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 95], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 96], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 97], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 98], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 99], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 100], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 101], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 102], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 104], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 105], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 106], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
]
example : cases3_16.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_32 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 114, 196, 107], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 108], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 109], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 110], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 111], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 112], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 113], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 115], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 116], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 117], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 118], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 119], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 120], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 121], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 122], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 123], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
]
example : cases3_32.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_48 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 114, 196, 124], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 126], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 127], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 128], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 129], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 130], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 131], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 132], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 133], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 134], .wales, (.wholeStarted ⟨2011, 5, 11, by decide +kernel⟩)),
  ([192, 93, 114, 196, 135], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 137], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 138], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 139], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 140], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 141], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
]
example : cases3_48.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_64 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 114, 196, 142], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 143], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 144], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 145], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 146], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 148], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 149], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 150], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 151], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 152], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 153], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 154], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 155], .wales, (.wholeStarted ⟨2011, 5, 11, by decide +kernel⟩)),
  ([192, 93, 114, 196, 156], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 157], .wales, (.wholeStarted ⟨2011, 5, 11, by decide +kernel⟩)),
  ([192, 93, 114, 196, 159], .wales, (.wholeStarted ⟨2011, 5, 11, by decide +kernel⟩)),
]
example : cases3_64.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_80 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 114, 196, 160], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 161], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 162], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 163], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 164], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 165], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 166], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 167], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 168], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 170], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 171], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 172], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 173], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 174], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 175], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 176], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
]
example : cases3_80.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_96 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 114, 196, 177], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 178], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 179], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 2], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 3], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 4], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 5], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 6], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 7], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 8], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 9], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 10], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 11], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 13], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 14], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 15], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
]
example : cases3_96.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_112 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 114, 196, 16], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 17], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 18], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 19], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 20], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 21], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 22], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 24], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 25], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 26], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 27], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 28], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 29], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 30], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 31], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 32], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
]
example : cases3_112.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_128 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 114, 196, 33], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 35], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 36], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 37], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 38], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 39], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 40], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 41], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 42], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 43], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 44], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 46], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 196, 47], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 48], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 49], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 50], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
]
example : cases3_128.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_144 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 114, 196, 51], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 52], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 53], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 54], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 55], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 57], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 58], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 59], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 60], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 61], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 62], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 63], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 64], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 65], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 66], .wales, (.wholeStarted ⟨2011, 5, 11, by decide +kernel⟩)),
  ([192, 93, 114, 196, 68], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
]
example : cases3_144.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_160 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 114, 196, 69], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 70], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 71], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 72], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 73], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 74], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 75], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 76], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 77], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 79], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 80], .wales, (.wholeStarted ⟨2011, 8, 31, by decide +kernel⟩)),
  ([192, 93, 114, 196, 81], .wales, (.wholeStarted ⟨2011, 5, 11, by decide +kernel⟩)),
  ([192, 93, 114, 196, 82], .wales, (.wholeStarted ⟨2011, 5, 11, by decide +kernel⟩)),
  ([192, 93, 114, 196, 83], .wales, (.wholeStarted ⟨2011, 5, 11, by decide +kernel⟩)),
  ([192, 93, 114, 196, 84], .wales, (.wholeStarted ⟨2011, 5, 11, by decide +kernel⟩)),
  ([192, 93, 114, 196, 85], .wales, .noWholeAuthorityLocated),
]
example : cases3_160.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

private def cases3_176 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 114, 196, 86], .wales, (.wholeStarted ⟨2011, 5, 11, by decide +kernel⟩)),
  ([192, 93, 114, 196, 87], .wales, (.wholeStarted ⟨2011, 5, 11, by decide +kernel⟩)),
  ([192, 93, 114, 196, 88], .wales, (.wholeStarted ⟨2011, 5, 11, by decide +kernel⟩)),
  ([192, 93, 114, 196, 62, 0], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 62, 91], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 62, 125], .wales, (.wholeStarted ⟨2014, 2, 28, by decide +kernel⟩)),
  ([192, 93, 114, 196, 85, 0], .wales, (.wholeStarted ⟨2012, 4, 30, by decide +kernel⟩)),
  ([192, 93, 114, 196, 85, 91], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 195, 114, 194, 180], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 195, 114, 194, 181], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 195, 114, 194, 182], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 114, 195, 114, 194, 183], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 195, 114, 194, 184], .wales, (.wholeStarted ⟨2011, 5, 11, by decide +kernel⟩)),
  ([192, 93, 114, 195, 114, 194, 185], .wales, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 0], .england, .noWholeAuthorityLocated),
  ([192, 93, 114, 196, 48], .england, .noWholeAuthorityLocated),
]
example : cases3_176.all (fun (p, t, v) => evaluate rules3 p t == v) = true := by decide +kernel

-- mwa/2011/5
private def rules4 : List (IndexedScope × PlainDate) := [
  -- mwa/2011/5/section/90/1
  (⟨[[192, 93, 125, 194, 103], [192, 93, 125, 196, 168], [192, 93, 125, 196, 170], [192, 93, 125, 196, 171]], [], none, .whole⟩, ⟨2011, 7, 10, by decide +kernel⟩),
  -- wsi/2011/2475/article/2
  (⟨[[192, 93, 125, 196, 109], [192, 93, 125, 196, 110], [192, 93, 125, 196, 128], [192, 93, 125, 196, 133], [192, 93, 125, 196, 141], [192, 93, 125, 196, 150], [192, 93, 125, 196, 154], [192, 93, 125, 196, 167]], [], (some [.wales]), .qualified⟩, ⟨2011, 10, 18, by decide +kernel⟩),
  -- wsi/2011/2475/article/2
  (⟨[[192, 93, 125, 196, 111], [192, 93, 125, 196, 113], [192, 93, 125, 196, 115], [192, 93, 125, 196, 116], [192, 93, 125, 196, 118], [192, 93, 125, 196, 119], [192, 93, 125, 196, 120], [192, 93, 125, 196, 121], [192, 93, 125, 196, 122], [192, 93, 125, 196, 123], [192, 93, 125, 196, 124], [192, 93, 125, 196, 126], [192, 93, 125, 196, 127], [192, 93, 125, 196, 129], [192, 93, 125, 196, 130], [192, 93, 125, 196, 131], [192, 93, 125, 196, 132], [192, 93, 125, 196, 134], [192, 93, 125, 196, 135], [192, 93, 125, 196, 137], [192, 93, 125, 196, 138], [192, 93, 125, 196, 139], [192, 93, 125, 196, 140], [192, 93, 125, 196, 142], [192, 93, 125, 196, 143], [192, 93, 125, 196, 144], [192, 93, 125, 196, 145], [192, 93, 125, 196, 146], [192, 93, 125, 196, 148], [192, 93, 125, 196, 149], [192, 93, 125, 196, 151], [192, 93, 125, 196, 152], [192, 93, 125, 196, 153], [192, 93, 125, 196, 155], [192, 93, 125, 196, 156], [192, 93, 125, 196, 157], [192, 93, 125, 196, 159], [192, 93, 125, 196, 160], [192, 93, 125, 196, 161], [192, 93, 125, 196, 162], [192, 93, 125, 196, 163], [192, 93, 125, 196, 164], [192, 93, 125, 196, 165], [192, 93, 125, 196, 166], [192, 93, 125, 195, 193, 0], [192, 93, 125, 195, 193, 91], [192, 93, 125, 195, 193, 103], [192, 93, 125, 195, 193, 169], [192, 93, 125, 195, 193, 1], [192, 93, 125, 195, 193, 12], [192, 93, 125, 195, 193, 23], [192, 93, 125, 195, 193, 34], [192, 93, 125, 195, 193, 45], [192, 93, 125, 195, 193, 56], [192, 93, 125, 195, 193, 67], [192, 93, 125, 195, 193, 78], [192, 93, 125, 195, 193, 89], [192, 93, 125, 195, 193, 90], [192, 93, 125, 195, 193, 92]], [], (some [.wales]), .whole⟩, ⟨2011, 10, 18, by decide +kernel⟩),
  -- wsi/2011/2475/article/3
  (⟨[[192, 93, 125, 196, 112], [192, 93, 125, 196, 117], [192, 93, 125, 195, 193, 114], [192, 93, 125, 195, 193, 125], [192, 93, 125, 195, 193, 136], [192, 93, 125, 195, 193, 147], [192, 93, 125, 195, 193, 158]], [], (some [.wales]), .whole⟩, ⟨2011, 12, 2, by decide +kernel⟩),
  -- wsi/2011/2475/article/3
  (⟨[[192, 93, 125, 196, 109], [192, 93, 125, 196, 110], [192, 93, 125, 196, 128], [192, 93, 125, 196, 133], [192, 93, 125, 196, 141], [192, 93, 125, 196, 150], [192, 93, 125, 196, 154]], [], (some [.wales]), .remainder⟩, ⟨2011, 12, 2, by decide +kernel⟩),
  -- wsi/2011/2475/article/3
  (⟨[[192, 93, 125, 196, 167]], [], (some [.wales]), .qualified⟩, ⟨2011, 12, 2, by decide +kernel⟩),
  -- wsi/2012/2091/article/2
  (⟨[[192, 93, 125, 194, 0], [192, 93, 125, 196, 0], [192, 93, 125, 196, 91], [192, 93, 125, 196, 103], [192, 93, 125, 196, 114], [192, 93, 125, 196, 125], [192, 93, 125, 196, 136], [192, 93, 125, 196, 147], [192, 93, 125, 196, 158], [192, 93, 125, 196, 169], [192, 93, 125, 196, 1], [192, 93, 125, 196, 12], [192, 93, 125, 196, 23], [192, 93, 125, 196, 34], [192, 93, 125, 196, 45], [192, 93, 125, 196, 56], [192, 93, 125, 196, 67], [192, 93, 125, 196, 78], [192, 93, 125, 196, 89], [192, 93, 125, 196, 90], [192, 93, 125, 196, 92], [192, 93, 125, 196, 94], [192, 93, 125, 196, 95], [192, 93, 125, 196, 96], [192, 93, 125, 196, 97], [192, 93, 125, 196, 98], [192, 93, 125, 196, 99], [192, 93, 125, 196, 100], [192, 93, 125, 196, 101], [192, 93, 125, 196, 102], [192, 93, 125, 196, 104], [192, 93, 125, 196, 105], [192, 93, 125, 196, 106], [192, 93, 125, 196, 107], [192, 93, 125, 196, 108]], [], (some [.wales]), .whole⟩, ⟨2012, 9, 3, by decide +kernel⟩),
]

private def cases4_0 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 125, 196, 0], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 91], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 103], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 114], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 125], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 136], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 147], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 158], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 169], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 1], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 12], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 23], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 34], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 45], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 56], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 67], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
]
example : cases4_0.all (fun (p, t, v) => evaluate rules4 p t == v) = true := by decide +kernel

private def cases4_16 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 125, 196, 78], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 89], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 90], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 92], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 94], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 95], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 96], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 97], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 98], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 99], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 100], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 101], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 102], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 104], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 105], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 106], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
]
example : cases4_16.all (fun (p, t, v) => evaluate rules4 p t == v) = true := by decide +kernel

private def cases4_32 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 125, 196, 107], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 108], .wales, (.wholeStarted ⟨2012, 9, 3, by decide +kernel⟩)),
  ([192, 93, 125, 196, 109], .wales, (.fullyStartedBy ⟨2011, 12, 2, by decide +kernel⟩)),
  ([192, 93, 125, 196, 110], .wales, (.fullyStartedBy ⟨2011, 12, 2, by decide +kernel⟩)),
  ([192, 93, 125, 196, 111], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 112], .wales, (.wholeStarted ⟨2011, 12, 2, by decide +kernel⟩)),
  ([192, 93, 125, 196, 113], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 115], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 116], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 117], .wales, (.wholeStarted ⟨2011, 12, 2, by decide +kernel⟩)),
  ([192, 93, 125, 196, 118], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 119], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 120], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 121], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 122], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 123], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
]
example : cases4_32.all (fun (p, t, v) => evaluate rules4 p t == v) = true := by decide +kernel

private def cases4_48 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 125, 196, 124], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 126], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 127], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 128], .wales, (.fullyStartedBy ⟨2011, 12, 2, by decide +kernel⟩)),
  ([192, 93, 125, 196, 129], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 130], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 131], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 132], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 133], .wales, (.fullyStartedBy ⟨2011, 12, 2, by decide +kernel⟩)),
  ([192, 93, 125, 196, 134], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 135], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 137], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 138], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 139], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 140], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 141], .wales, (.fullyStartedBy ⟨2011, 12, 2, by decide +kernel⟩)),
]
example : cases4_48.all (fun (p, t, v) => evaluate rules4 p t == v) = true := by decide +kernel

private def cases4_64 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 125, 196, 142], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 143], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 144], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 145], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 146], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 148], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 149], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 150], .wales, (.fullyStartedBy ⟨2011, 12, 2, by decide +kernel⟩)),
  ([192, 93, 125, 196, 151], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 152], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 153], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 154], .wales, (.fullyStartedBy ⟨2011, 12, 2, by decide +kernel⟩)),
  ([192, 93, 125, 196, 155], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 156], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 157], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 159], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
]
example : cases4_64.all (fun (p, t, v) => evaluate rules4 p t == v) = true := by decide +kernel

private def cases4_80 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 125, 196, 160], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 161], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 162], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 163], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 164], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 165], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 166], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 196, 167], .wales, .noWholeAuthorityLocated),
  ([192, 93, 125, 196, 168], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 125, 196, 170], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 125, 196, 171], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 125, 195, 193, 0], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 195, 193, 114], .wales, (.wholeStarted ⟨2011, 12, 2, by decide +kernel⟩)),
  ([192, 93, 125, 195, 193, 158], .wales, (.wholeStarted ⟨2011, 12, 2, by decide +kernel⟩)),
  ([192, 93, 125, 195, 193, 169], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
  ([192, 93, 125, 195, 193, 92], .wales, (.wholeStarted ⟨2011, 10, 18, by decide +kernel⟩)),
]
example : cases4_80.all (fun (p, t, v) => evaluate rules4 p t == v) = true := by decide +kernel

private def cases4_96 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 125, 196, 0], .england, .noWholeAuthorityLocated),
  ([192, 93, 125, 196, 109], .england, .noWholeAuthorityLocated),
  ([192, 93, 125, 196, 112], .england, .noWholeAuthorityLocated),
  ([192, 93, 125, 196, 168], .england, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
]
example : cases4_96.all (fun (p, t, v) => evaluate rules4 p t == v) = true := by decide +kernel

-- mwa/2011/6
private def rules5 : List (IndexedScope × PlainDate) := [
  -- mwa/2011/6/section/16/1
  (⟨[[192, 93, 136, 196, 0]], [], none, .whole⟩, ⟨2014, 10, 1, by decide +kernel⟩),
  -- mwa/2011/6/section/16/2
  (⟨[[192, 93, 136]], [[192, 93, 136, 196, 0]], none, .whole⟩, ⟨2011, 7, 10, by decide +kernel⟩),
]

private def cases5_0 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 136, 196, 0], .wales, (.wholeStarted ⟨2014, 10, 1, by decide +kernel⟩)),
  ([192, 93, 136, 196, 91], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 136, 196, 103], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 136, 196, 114], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 136, 196, 125], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 136, 196, 136], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 136, 196, 147], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 136, 196, 158], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 136, 196, 169], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 136, 196, 1], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 136, 196, 12], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 136, 196, 23], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 136, 196, 34], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 136, 196, 45], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 136, 196, 56], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 136, 196, 67], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
]
example : cases5_0.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

private def cases5_16 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 136, 196, 78], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
]
example : cases5_16.all (fun (p, t, v) => evaluate rules5 p t == v) = true := by decide +kernel

-- mwa/2011/7
private def rules6 : List (IndexedScope × PlainDate) := [
  -- mwa/2011/7/section/33/1
  (⟨[[192, 93, 147, 196, 99], [192, 93, 147, 196, 100], [192, 93, 147, 196, 101], [192, 93, 147, 196, 102], [192, 93, 147, 196, 104], [192, 93, 147, 196, 105], [192, 93, 147, 196, 106], [192, 93, 147, 196, 107], [192, 93, 147, 196, 108]], [], none, .whole⟩, ⟨2011, 7, 10, by decide +kernel⟩),
  -- wsi/2012/2656/article/2
  (⟨[[192, 93, 147, 196, 0], [192, 93, 147, 196, 91], [192, 93, 147, 196, 103], [192, 93, 147, 196, 114], [192, 93, 147, 196, 125], [192, 93, 147, 196, 136], [192, 93, 147, 196, 147], [192, 93, 147, 196, 158], [192, 93, 147, 196, 169]], [], (some [.wales]), .qualified⟩, ⟨2012, 11, 16, by decide +kernel⟩),
  -- wsi/2013/2090/article/2
  (⟨[[192, 93, 147, 196, 95], [192, 93, 147, 196, 96], [192, 93, 147, 196, 97], [192, 93, 147, 196, 98]], [], (some [.wales]), .qualified⟩, ⟨2013, 8, 22, by decide +kernel⟩),
  -- wsi/2014/1066/article/2
  (⟨[[192, 93, 147, 196, 1], [192, 93, 147, 196, 12], [192, 93, 147, 196, 23], [192, 93, 147, 196, 34], [192, 93, 147, 196, 45], [192, 93, 147, 196, 56], [192, 93, 147, 196, 78], [192, 93, 147, 196, 89], [192, 93, 147, 196, 90], [192, 93, 147, 196, 92], [192, 93, 147, 196, 94]], [], (some [.wales]), .whole⟩, ⟨2014, 4, 28, by decide +kernel⟩),
]

private def cases6_0 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 147, 196, 0], .wales, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 91], .wales, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 103], .wales, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 114], .wales, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 125], .wales, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 136], .wales, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 147], .wales, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 158], .wales, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 169], .wales, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 1], .wales, (.wholeStarted ⟨2014, 4, 28, by decide +kernel⟩)),
  ([192, 93, 147, 196, 12], .wales, (.wholeStarted ⟨2014, 4, 28, by decide +kernel⟩)),
  ([192, 93, 147, 196, 23], .wales, (.wholeStarted ⟨2014, 4, 28, by decide +kernel⟩)),
  ([192, 93, 147, 196, 34], .wales, (.wholeStarted ⟨2014, 4, 28, by decide +kernel⟩)),
  ([192, 93, 147, 196, 45], .wales, (.wholeStarted ⟨2014, 4, 28, by decide +kernel⟩)),
  ([192, 93, 147, 196, 56], .wales, (.wholeStarted ⟨2014, 4, 28, by decide +kernel⟩)),
  ([192, 93, 147, 196, 67], .wales, .noWholeAuthorityLocated),
]
example : cases6_0.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_16 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 147, 196, 78], .wales, (.wholeStarted ⟨2014, 4, 28, by decide +kernel⟩)),
  ([192, 93, 147, 196, 89], .wales, (.wholeStarted ⟨2014, 4, 28, by decide +kernel⟩)),
  ([192, 93, 147, 196, 90], .wales, (.wholeStarted ⟨2014, 4, 28, by decide +kernel⟩)),
  ([192, 93, 147, 196, 92], .wales, (.wholeStarted ⟨2014, 4, 28, by decide +kernel⟩)),
  ([192, 93, 147, 196, 94], .wales, (.wholeStarted ⟨2014, 4, 28, by decide +kernel⟩)),
  ([192, 93, 147, 196, 95], .wales, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 96], .wales, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 97], .wales, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 98], .wales, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 99], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 147, 196, 100], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 147, 196, 101], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 147, 196, 102], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 147, 196, 104], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 147, 196, 105], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 147, 196, 106], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
]
example : cases6_16.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel

private def cases6_32 : List (List Nat × Territory × StartReading) := [
  ([192, 93, 147, 196, 107], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 147, 196, 108], .wales, (.wholeStarted ⟨2011, 7, 10, by decide +kernel⟩)),
  ([192, 93, 147, 196, 0], .england, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 1], .england, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 67], .england, .noWholeAuthorityLocated),
  ([192, 93, 147, 196, 95], .england, .noWholeAuthorityLocated),
]
example : cases6_32.all (fun (p, t, v) => evaluate rules6 p t == v) = true := by decide +kernel
