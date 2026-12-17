namespace UKLaw.AnnualEditions

structure Entry where
  original : Nat
  dated : Nat
  shared : Nat
  only_original : Nat
  only_dated : Nat
  no_comparison : Nat
  distinct : Nat

private def rows : List Entry := [
  ⟨804, 815, 800, 4, 15, 0, 819⟩, -- asp/2009/1
  ⟨23, 23, 23, 0, 0, 0, 23⟩, -- asp/2009/10
  ⟨7, 2, 2, 5, 0, 0, 7⟩, -- asp/2009/11
  ⟨1295, 1524, 999, 296, 525, 0, 1820⟩, -- asp/2009/12
  ⟨60, 52, 52, 8, 0, 0, 60⟩, -- asp/2009/2
  ⟨176, 176, 176, 0, 0, 0, 176⟩, -- asp/2009/3
  ⟨29, 29, 29, 0, 0, 0, 29⟩, -- asp/2009/4
  ⟨97, 45, 45, 52, 0, 0, 97⟩, -- asp/2009/5
  ⟨1241, 1270, 1225, 16, 45, 0, 1286⟩, -- asp/2009/6
  ⟨102, 102, 102, 0, 0, 0, 102⟩, -- asp/2009/7
  ⟨48, 3, 3, 45, 0, 0, 48⟩, -- asp/2009/8
  ⟨779, 882, 779, 0, 103, 0, 882⟩, -- asp/2009/9
  ⟨215, 165, 164, 51, 1, 0, 216⟩, -- mwa/2009/1
  ⟨683, 562, 548, 135, 14, 0, 697⟩, -- mwa/2009/2
  ⟨74, 74, 74, 0, 0, 0, 74⟩, -- mwa/2009/3
  ⟨199, 298, 199, 0, 99, 0, 298⟩, -- mwa/2009/4
  ⟨183, 112, 101, 82, 11, 0, 194⟩, -- mwa/2009/5
  ⟨1051, 972, 917, 134, 55, 0, 1106⟩, -- nia/2009/1
  ⟨53, 53, 53, 0, 0, 0, 53⟩, -- nia/2009/2
  ⟨185, 184, 177, 8, 7, 0, 192⟩, -- nia/2009/3
  ⟨65, 65, 65, 0, 0, 0, 65⟩, -- nia/2009/4
  ⟨42, 11, 11, 31, 0, 0, 42⟩, -- nia/2009/5
  ⟨202, 219, 202, 0, 17, 0, 219⟩, -- nia/2009/6
  ⟨25, 10, 10, 15, 0, 0, 25⟩, -- nia/2009/7
  ⟨113, 113, 113, 0, 0, 0, 113⟩, -- nia/2009/8
  ⟨34, 36, 34, 0, 2, 0, 36⟩, -- nia/2009/9
  ⟨200, 206, 184, 16, 22, 0, 222⟩, -- ukcm/2009/1
  ⟨6, 2, 2, 4, 0, 0, 6⟩, -- ukcm/2009/2
  ⟨568, 568, 568, 0, 0, 0, 568⟩, -- ukla/2009/1
  ⟨2646, 5334, 2505, 141, 2829, 0, 5475⟩, -- ukpga/2009/1
  ⟨5640, 4973, 4423, 1217, 550, 0, 6190⟩, -- ukpga/2009/10
  ⟨713, 635, 610, 103, 25, 0, 738⟩, -- ukpga/2009/11
  ⟨552, 359, 358, 194, 1, 0, 553⟩, -- ukpga/2009/12
  ⟨419, 637, 345, 74, 292, 0, 711⟩, -- ukpga/2009/13
  ⟨5, 5, 5, 0, 0, 0, 5⟩, -- ukpga/2009/14
  ⟨50, 52, 50, 0, 2, 0, 52⟩, -- ukpga/2009/15
  ⟨27, 27, 27, 0, 0, 0, 27⟩, -- ukpga/2009/16
  ⟨40, 40, 40, 0, 0, 0, 40⟩, -- ukpga/2009/17
  ⟨152, 152, 151, 1, 1, 0, 153⟩, -- ukpga/2009/18
  ⟨46, 46, 46, 0, 0, 0, 46⟩, -- ukpga/2009/19
  ⟨157, 161, 157, 0, 4, 0, 161⟩, -- ukpga/2009/2
  ⟨2397, 3275, 1754, 643, 1521, 0, 3918⟩, -- ukpga/2009/20
  ⟨463, 434, 424, 39, 10, 0, 473⟩, -- ukpga/2009/21
  ⟨3351, 2686, 1865, 1486, 821, 0, 4172⟩, -- ukpga/2009/22
  ⟨5121, 5619, 5099, 22, 520, 0, 5641⟩, -- ukpga/2009/23
  ⟨827, 655, 655, 172, 0, 0, 827⟩, -- ukpga/2009/24
  ⟨3320, 3238, 2984, 336, 254, 0, 3574⟩, -- ukpga/2009/25
  ⟨1259, 1409, 1171, 88, 238, 0, 1497⟩, -- ukpga/2009/26
  ⟨5, 5, 5, 0, 0, 0, 5⟩, -- ukpga/2009/27
  ⟨419, 414, 414, 5, 0, 0, 419⟩, -- ukpga/2009/3
  ⟨14997, 19014, 12792, 2205, 6222, 0, 21219⟩, -- ukpga/2009/4
  ⟨10, 10, 10, 0, 0, 0, 10⟩, -- ukpga/2009/5
  ⟨26, 26, 26, 0, 0, 0, 26⟩, -- ukpga/2009/6
  ⟨576, 579, 566, 10, 13, 0, 589⟩, -- ukpga/2009/7
  ⟨278, 33, 33, 245, 0, 0, 278⟩, -- ukpga/2009/8
  ⟨21, 21, 21, 0, 0, 0, 21⟩, -- ukpga/2009/9
]

private def coherent (r : Entry) : Bool :=
  r.original == r.shared + r.only_original + r.no_comparison &&
  r.dated == r.shared + r.only_dated &&
  r.distinct == r.original + r.only_dated &&
  (r.no_comparison == 0 || (r.no_comparison == r.original && r.dated == 0))

theorem eachPartition : rows.all coherent = true := by decide +kernel

theorem totalAddresses :
    rows.length = 56 ∧
    (rows.map (·.original)).sum = 52076 ∧
    (rows.map (·.dated)).sum = 58412 ∧
    (rows.map (·.shared)).sum = 44193 ∧
    (rows.map (·.only_original)).sum = 7883 ∧
    (rows.map (·.only_dated)).sum = 14219 ∧
    (rows.map (·.no_comparison)).sum = 0 ∧
    (rows.map (·.distinct)).sum = 66295 := by decide +kernel

end UKLaw.AnnualEditions

namespace UKLaw.IdentifierEditions2009

structure Entry where
  original : Nat
  dated : Nat
  shared : Nat
  only_original : Nat
  only_dated : Nat
  no_comparison : Nat
  distinct : Nat

private def rows : List Entry := [
  ⟨804, 815, 800, 4, 15, 0, 819⟩, -- asp/2009/1
  ⟨23, 23, 23, 0, 0, 0, 23⟩, -- asp/2009/10
  ⟨7, 2, 2, 5, 0, 0, 7⟩, -- asp/2009/11
  ⟨1295, 1524, 1001, 294, 523, 0, 1818⟩, -- asp/2009/12
  ⟨60, 52, 52, 8, 0, 0, 60⟩, -- asp/2009/2
  ⟨176, 176, 176, 0, 0, 0, 176⟩, -- asp/2009/3
  ⟨29, 29, 29, 0, 0, 0, 29⟩, -- asp/2009/4
  ⟨97, 45, 45, 52, 0, 0, 97⟩, -- asp/2009/5
  ⟨1241, 1270, 1225, 16, 45, 0, 1286⟩, -- asp/2009/6
  ⟨102, 102, 102, 0, 0, 0, 102⟩, -- asp/2009/7
  ⟨48, 3, 3, 45, 0, 0, 48⟩, -- asp/2009/8
  ⟨779, 882, 779, 0, 103, 0, 882⟩, -- asp/2009/9
  ⟨215, 165, 164, 51, 1, 0, 216⟩, -- mwa/2009/1
  ⟨683, 562, 548, 135, 14, 0, 697⟩, -- mwa/2009/2
  ⟨74, 74, 74, 0, 0, 0, 74⟩, -- mwa/2009/3
  ⟨199, 298, 193, 6, 105, 0, 304⟩, -- mwa/2009/4
  ⟨183, 112, 101, 82, 11, 0, 194⟩, -- mwa/2009/5
  ⟨1052, 973, 918, 134, 55, 0, 1107⟩, -- nia/2009/1
  ⟨53, 53, 53, 0, 0, 0, 53⟩, -- nia/2009/2
  ⟨185, 184, 183, 2, 1, 0, 186⟩, -- nia/2009/3
  ⟨65, 65, 65, 0, 0, 0, 65⟩, -- nia/2009/4
  ⟨42, 11, 11, 31, 0, 0, 42⟩, -- nia/2009/5
  ⟨202, 219, 202, 0, 17, 0, 219⟩, -- nia/2009/6
  ⟨25, 10, 10, 15, 0, 0, 25⟩, -- nia/2009/7
  ⟨113, 113, 113, 0, 0, 0, 113⟩, -- nia/2009/8
  ⟨34, 36, 34, 0, 2, 0, 36⟩, -- nia/2009/9
  ⟨200, 206, 184, 16, 22, 0, 222⟩, -- ukcm/2009/1
  ⟨6, 2, 2, 4, 0, 0, 6⟩, -- ukcm/2009/2
  ⟨568, 568, 568, 0, 0, 0, 568⟩, -- ukla/2009/1
  ⟨2647, 5399, 2508, 139, 2891, 0, 5538⟩, -- ukpga/2009/1
  ⟨5640, 4977, 4423, 1217, 554, 0, 6194⟩, -- ukpga/2009/10
  ⟨713, 635, 610, 103, 25, 0, 738⟩, -- ukpga/2009/11
  ⟨552, 359, 358, 194, 1, 0, 553⟩, -- ukpga/2009/12
  ⟨419, 637, 345, 74, 292, 0, 711⟩, -- ukpga/2009/13
  ⟨5, 5, 5, 0, 0, 0, 5⟩, -- ukpga/2009/14
  ⟨50, 52, 50, 0, 2, 0, 52⟩, -- ukpga/2009/15
  ⟨27, 27, 27, 0, 0, 0, 27⟩, -- ukpga/2009/16
  ⟨40, 40, 40, 0, 0, 0, 40⟩, -- ukpga/2009/17
  ⟨152, 152, 151, 1, 1, 0, 153⟩, -- ukpga/2009/18
  ⟨46, 46, 46, 0, 0, 0, 46⟩, -- ukpga/2009/19
  ⟨157, 161, 157, 0, 4, 0, 161⟩, -- ukpga/2009/2
  ⟨2398, 3297, 1753, 645, 1544, 0, 3942⟩, -- ukpga/2009/20
  ⟨463, 434, 424, 39, 10, 0, 473⟩, -- ukpga/2009/21
  ⟨3351, 2686, 1863, 1488, 823, 0, 4174⟩, -- ukpga/2009/22
  ⟨5127, 5621, 5095, 32, 526, 0, 5653⟩, -- ukpga/2009/23
  ⟨827, 655, 655, 172, 0, 0, 827⟩, -- ukpga/2009/24
  ⟨3320, 3238, 2984, 336, 254, 0, 3574⟩, -- ukpga/2009/25
  ⟨1259, 1409, 1171, 88, 238, 0, 1497⟩, -- ukpga/2009/26
  ⟨5, 5, 5, 0, 0, 0, 5⟩, -- ukpga/2009/27
  ⟨419, 414, 414, 5, 0, 0, 419⟩, -- ukpga/2009/3
  ⟨14997, 19026, 12799, 2198, 6227, 0, 21224⟩, -- ukpga/2009/4
  ⟨10, 10, 10, 0, 0, 0, 10⟩, -- ukpga/2009/5
  ⟨26, 26, 26, 0, 0, 0, 26⟩, -- ukpga/2009/6
  ⟨576, 579, 566, 10, 13, 0, 589⟩, -- ukpga/2009/7
  ⟨278, 33, 33, 245, 0, 0, 278⟩, -- ukpga/2009/8
  ⟨186, 21, 18, 168, 3, 0, 189⟩, -- ukpga/2009/9
]

private def coherent (r : Entry) : Bool :=
  r.original == r.shared + r.only_original + r.no_comparison &&
  r.dated == r.shared + r.only_dated &&
  r.distinct == r.original + r.only_dated &&
  (r.no_comparison == 0 || (r.no_comparison == r.original && r.dated == 0))

theorem eachPartition : rows.all coherent = true := by decide +kernel

theorem totalAddresses :
    rows.length = 56 ∧
    (rows.map (·.original)).sum = 52250 ∧
    (rows.map (·.dated)).sum = 58518 ∧
    (rows.map (·.shared)).sum = 44196 ∧
    (rows.map (·.only_original)).sum = 8054 ∧
    (rows.map (·.only_dated)).sum = 14322 ∧
    (rows.map (·.no_comparison)).sum = 0 ∧
    (rows.map (·.distinct)).sum = 66572 := by decide +kernel

end UKLaw.IdentifierEditions2009

namespace UKLaw.EditionIdentity2009

-- asp/2009/1
example : 0 ≤ 800 := by decide +kernel
example : 804 + 0 = 804 ∧ 804 + 0 + 0 = 804 := by decide +kernel
example : 815 + 0 = 815 ∧ 815 + 0 + 0 = 815 := by decide +kernel
-- asp/2009/10
example : 0 ≤ 23 := by decide +kernel
example : 23 + 0 = 23 ∧ 23 + 0 + 0 = 23 := by decide +kernel
example : 23 + 0 = 23 ∧ 23 + 0 + 0 = 23 := by decide +kernel
-- asp/2009/11
example : 0 ≤ 2 := by decide +kernel
example : 7 + 0 = 7 ∧ 7 + 0 + 0 = 7 := by decide +kernel
example : 2 + 0 = 2 ∧ 2 + 0 + 0 = 2 := by decide +kernel
-- asp/2009/12
example : 0 ≤ 999 := by decide +kernel
example : 1295 + 0 = 1295 ∧ 1295 + 0 + 0 = 1295 := by decide +kernel
example : 1524 + 0 = 1524 ∧ 1524 + 0 + 0 = 1524 := by decide +kernel
-- asp/2009/2
example : 0 ≤ 52 := by decide +kernel
example : 60 + 0 = 60 ∧ 60 + 0 + 0 = 60 := by decide +kernel
example : 52 + 0 = 52 ∧ 52 + 0 + 0 = 52 := by decide +kernel
-- asp/2009/3
example : 0 ≤ 176 := by decide +kernel
example : 176 + 0 = 176 ∧ 176 + 0 + 0 = 176 := by decide +kernel
example : 176 + 0 = 176 ∧ 176 + 0 + 0 = 176 := by decide +kernel
-- asp/2009/4
example : 0 ≤ 29 := by decide +kernel
example : 29 + 0 = 29 ∧ 29 + 0 + 0 = 29 := by decide +kernel
example : 29 + 0 = 29 ∧ 29 + 0 + 0 = 29 := by decide +kernel
-- asp/2009/5
example : 0 ≤ 45 := by decide +kernel
example : 97 + 0 = 97 ∧ 97 + 0 + 0 = 97 := by decide +kernel
example : 45 + 0 = 45 ∧ 45 + 0 + 0 = 45 := by decide +kernel
-- asp/2009/6
example : 0 ≤ 1225 := by decide +kernel
example : 1241 + 0 = 1241 ∧ 1241 + 0 + 0 = 1241 := by decide +kernel
example : 1270 + 0 = 1270 ∧ 1270 + 0 + 0 = 1270 := by decide +kernel
-- asp/2009/7
example : 0 ≤ 102 := by decide +kernel
example : 102 + 0 = 102 ∧ 102 + 0 + 0 = 102 := by decide +kernel
example : 102 + 0 = 102 ∧ 102 + 0 + 0 = 102 := by decide +kernel
-- asp/2009/8
example : 0 ≤ 3 := by decide +kernel
example : 48 + 0 = 48 ∧ 48 + 0 + 0 = 48 := by decide +kernel
example : 3 + 0 = 3 ∧ 3 + 0 + 0 = 3 := by decide +kernel
-- asp/2009/9
example : 0 ≤ 779 := by decide +kernel
example : 779 + 0 = 779 ∧ 779 + 0 + 0 = 779 := by decide +kernel
example : 882 + 0 = 882 ∧ 882 + 0 + 0 = 882 := by decide +kernel
-- mwa/2009/1
example : 0 ≤ 164 := by decide +kernel
example : 215 + 0 = 215 ∧ 215 + 0 + 0 = 215 := by decide +kernel
example : 165 + 0 = 165 ∧ 165 + 0 + 0 = 165 := by decide +kernel
example : 215 + 0 = 215 ∧ 215 + 0 + 0 = 215 := by decide +kernel
example : 168 + 0 = 168 ∧ 168 + 0 + 0 = 168 := by decide +kernel
example : 165 + 0 = 165 ∧ 165 + 3 = 168 ∧ 19 ≤ 165 := by decide +kernel
-- mwa/2009/2
example : 0 ≤ 548 := by decide +kernel
example : 683 + 0 = 683 ∧ 683 + 0 + 0 = 683 := by decide +kernel
example : 562 + 0 = 562 ∧ 562 + 0 + 0 = 562 := by decide +kernel
example : 683 + 0 = 683 ∧ 683 + 0 + 0 = 683 := by decide +kernel
example : 562 + 0 = 562 ∧ 562 + 0 + 0 = 562 := by decide +kernel
example : 562 + 0 = 562 ∧ 562 + 0 = 562 ∧ 9 ≤ 562 := by decide +kernel
-- mwa/2009/3
example : 0 ≤ 74 := by decide +kernel
example : 74 + 0 = 74 ∧ 74 + 0 + 0 = 74 := by decide +kernel
example : 74 + 0 = 74 ∧ 74 + 0 + 0 = 74 := by decide +kernel
example : 74 + 0 = 74 ∧ 74 + 0 + 0 = 74 := by decide +kernel
example : 74 + 0 = 74 ∧ 74 + 0 + 0 = 74 := by decide +kernel
example : 74 + 0 = 74 ∧ 74 + 0 = 74 ∧ 0 ≤ 74 := by decide +kernel
-- mwa/2009/4
example : 6 ≤ 199 := by decide +kernel
example : 199 + 0 = 199 ∧ 199 + 0 + 0 = 199 := by decide +kernel
example : 298 + 0 = 298 ∧ 298 + 0 + 0 = 298 := by decide +kernel
example : 199 + 0 = 199 ∧ 199 + 0 + 0 = 199 := by decide +kernel
example : 298 + 0 = 298 ∧ 298 + 0 + 0 = 298 := by decide +kernel
example : 298 + 0 = 298 ∧ 298 + 0 = 298 ∧ 0 ≤ 298 := by decide +kernel
-- mwa/2009/5
example : 0 ≤ 101 := by decide +kernel
example : 183 + 0 = 183 ∧ 183 + 0 + 0 = 183 := by decide +kernel
example : 112 + 0 = 112 ∧ 112 + 0 + 0 = 112 := by decide +kernel
example : 183 + 0 = 183 ∧ 183 + 0 + 0 = 183 := by decide +kernel
example : 112 + 0 = 112 ∧ 112 + 0 + 0 = 112 := by decide +kernel
example : 112 + 0 = 112 ∧ 112 + 0 = 112 ∧ 0 ≤ 112 := by decide +kernel
-- nia/2009/1
example : 0 ≤ 917 := by decide +kernel
example : 1051 + 1 = 1052 ∧ 1052 + 0 + 0 = 1052 := by decide +kernel
example : 972 + 1 = 973 ∧ 973 + 0 + 0 = 973 := by decide +kernel
-- nia/2009/2
example : 0 ≤ 53 := by decide +kernel
example : 53 + 0 = 53 ∧ 53 + 0 + 0 = 53 := by decide +kernel
example : 53 + 0 = 53 ∧ 53 + 0 + 0 = 53 := by decide +kernel
-- nia/2009/3
example : 0 ≤ 177 := by decide +kernel
example : 185 + 0 = 185 ∧ 185 + 0 + 0 = 185 := by decide +kernel
example : 184 + 0 = 184 ∧ 184 + 0 + 0 = 184 := by decide +kernel
-- nia/2009/4
example : 0 ≤ 65 := by decide +kernel
example : 65 + 0 = 65 ∧ 65 + 0 + 0 = 65 := by decide +kernel
example : 65 + 0 = 65 ∧ 65 + 0 + 0 = 65 := by decide +kernel
-- nia/2009/5
example : 0 ≤ 11 := by decide +kernel
example : 42 + 0 = 42 ∧ 42 + 0 + 0 = 42 := by decide +kernel
example : 11 + 0 = 11 ∧ 11 + 0 + 0 = 11 := by decide +kernel
-- nia/2009/6
example : 0 ≤ 202 := by decide +kernel
example : 202 + 0 = 202 ∧ 202 + 0 + 0 = 202 := by decide +kernel
example : 219 + 0 = 219 ∧ 219 + 0 + 0 = 219 := by decide +kernel
-- nia/2009/7
example : 0 ≤ 10 := by decide +kernel
example : 25 + 0 = 25 ∧ 25 + 0 + 0 = 25 := by decide +kernel
example : 10 + 0 = 10 ∧ 10 + 0 + 0 = 10 := by decide +kernel
-- nia/2009/8
example : 0 ≤ 113 := by decide +kernel
example : 113 + 0 = 113 ∧ 113 + 0 + 0 = 113 := by decide +kernel
example : 113 + 0 = 113 ∧ 113 + 0 + 0 = 113 := by decide +kernel
-- nia/2009/9
example : 0 ≤ 34 := by decide +kernel
example : 34 + 0 = 34 ∧ 34 + 0 + 0 = 34 := by decide +kernel
example : 36 + 0 = 36 ∧ 36 + 0 + 0 = 36 := by decide +kernel
-- ukcm/2009/1
example : 0 ≤ 184 := by decide +kernel
example : 200 + 0 = 200 ∧ 200 + 0 + 0 = 200 := by decide +kernel
example : 206 + 0 = 206 ∧ 206 + 0 + 0 = 206 := by decide +kernel
-- ukcm/2009/2
example : 0 ≤ 2 := by decide +kernel
example : 6 + 0 = 6 ∧ 6 + 0 + 0 = 6 := by decide +kernel
example : 2 + 0 = 2 ∧ 2 + 0 + 0 = 2 := by decide +kernel
-- ukla/2009/1
example : 0 ≤ 568 := by decide +kernel
example : 568 + 0 = 568 ∧ 568 + 0 + 0 = 568 := by decide +kernel
example : 568 + 0 = 568 ∧ 568 + 0 + 0 = 568 := by decide +kernel
-- ukpga/2009/1
example : 0 ≤ 2505 := by decide +kernel
example : 2646 + 1 = 2647 ∧ 2647 + 0 + 0 = 2647 := by decide +kernel
example : 5334 + 65 = 5399 ∧ 5399 + 0 + 0 = 5399 := by decide +kernel
-- ukpga/2009/10
example : 2 ≤ 4423 := by decide +kernel
example : 5640 + 0 = 5640 ∧ 5640 + 0 + 0 = 5640 := by decide +kernel
example : 4973 + 4 = 4977 ∧ 4977 + 0 + 0 = 4977 := by decide +kernel
-- ukpga/2009/11
example : 0 ≤ 610 := by decide +kernel
example : 713 + 0 = 713 ∧ 713 + 0 + 0 = 713 := by decide +kernel
example : 635 + 0 = 635 ∧ 635 + 0 + 0 = 635 := by decide +kernel
-- ukpga/2009/12
example : 0 ≤ 358 := by decide +kernel
example : 552 + 0 = 552 ∧ 552 + 0 + 0 = 552 := by decide +kernel
example : 359 + 0 = 359 ∧ 359 + 0 + 0 = 359 := by decide +kernel
-- ukpga/2009/13
example : 0 ≤ 345 := by decide +kernel
example : 419 + 0 = 419 ∧ 419 + 0 + 0 = 419 := by decide +kernel
example : 637 + 0 = 637 ∧ 637 + 0 + 0 = 637 := by decide +kernel
-- ukpga/2009/14
example : 0 ≤ 5 := by decide +kernel
example : 5 + 0 = 5 ∧ 5 + 0 + 0 = 5 := by decide +kernel
example : 5 + 0 = 5 ∧ 5 + 0 + 0 = 5 := by decide +kernel
-- ukpga/2009/15
example : 0 ≤ 50 := by decide +kernel
example : 50 + 0 = 50 ∧ 50 + 0 + 0 = 50 := by decide +kernel
example : 52 + 0 = 52 ∧ 52 + 0 + 0 = 52 := by decide +kernel
-- ukpga/2009/16
example : 0 ≤ 27 := by decide +kernel
example : 27 + 0 = 27 ∧ 27 + 0 + 0 = 27 := by decide +kernel
example : 27 + 0 = 27 ∧ 27 + 0 + 0 = 27 := by decide +kernel
-- ukpga/2009/17
example : 0 ≤ 40 := by decide +kernel
example : 40 + 0 = 40 ∧ 40 + 0 + 0 = 40 := by decide +kernel
example : 40 + 0 = 40 ∧ 40 + 0 + 0 = 40 := by decide +kernel
-- ukpga/2009/18
example : 0 ≤ 151 := by decide +kernel
example : 152 + 0 = 152 ∧ 152 + 0 + 0 = 152 := by decide +kernel
example : 152 + 0 = 152 ∧ 152 + 0 + 0 = 152 := by decide +kernel
-- ukpga/2009/19
example : 0 ≤ 46 := by decide +kernel
example : 46 + 0 = 46 ∧ 46 + 0 + 0 = 46 := by decide +kernel
example : 46 + 0 = 46 ∧ 46 + 0 + 0 = 46 := by decide +kernel
-- ukpga/2009/2
example : 0 ≤ 157 := by decide +kernel
example : 157 + 0 = 157 ∧ 157 + 0 + 0 = 157 := by decide +kernel
example : 161 + 5 = 166 ∧ 161 + 0 + 5 = 166 := by decide +kernel
-- ukpga/2009/20
example : 9 ≤ 1754 := by decide +kernel
example : 2397 + 1 = 2398 ∧ 2398 + 0 + 0 = 2398 := by decide +kernel
example : 3275 + 27 = 3302 ∧ 3297 + 0 + 5 = 3302 := by decide +kernel
-- ukpga/2009/21
example : 0 ≤ 424 := by decide +kernel
example : 463 + 0 = 463 ∧ 463 + 0 + 0 = 463 := by decide +kernel
example : 434 + 0 = 434 ∧ 434 + 0 + 0 = 434 := by decide +kernel
-- ukpga/2009/22
example : 2 ≤ 1865 := by decide +kernel
example : 3351 + 0 = 3351 ∧ 3351 + 0 + 0 = 3351 := by decide +kernel
example : 2686 + 0 = 2686 ∧ 2686 + 0 + 0 = 2686 := by decide +kernel
-- ukpga/2009/23
example : 6 ≤ 5099 := by decide +kernel
example : 5121 + 6 = 5127 ∧ 5127 + 0 + 0 = 5127 := by decide +kernel
example : 5619 + 6 = 5625 ∧ 5621 + 0 + 4 = 5625 := by decide +kernel
-- ukpga/2009/24
example : 0 ≤ 655 := by decide +kernel
example : 827 + 0 = 827 ∧ 827 + 0 + 0 = 827 := by decide +kernel
example : 655 + 0 = 655 ∧ 655 + 0 + 0 = 655 := by decide +kernel
-- ukpga/2009/25
example : 0 ≤ 2984 := by decide +kernel
example : 3320 + 0 = 3320 ∧ 3320 + 0 + 0 = 3320 := by decide +kernel
example : 3238 + 0 = 3238 ∧ 3238 + 0 + 0 = 3238 := by decide +kernel
-- ukpga/2009/26
example : 0 ≤ 1171 := by decide +kernel
example : 1259 + 0 = 1259 ∧ 1259 + 0 + 0 = 1259 := by decide +kernel
example : 1409 + 0 = 1409 ∧ 1409 + 0 + 0 = 1409 := by decide +kernel
-- ukpga/2009/27
example : 0 ≤ 5 := by decide +kernel
example : 5 + 0 = 5 ∧ 5 + 0 + 0 = 5 := by decide +kernel
example : 5 + 0 = 5 ∧ 5 + 0 + 0 = 5 := by decide +kernel
-- ukpga/2009/3
example : 0 ≤ 414 := by decide +kernel
example : 419 + 0 = 419 ∧ 419 + 0 + 0 = 419 := by decide +kernel
example : 414 + 0 = 414 ∧ 414 + 0 + 0 = 414 := by decide +kernel
-- ukpga/2009/4
example : 3 ≤ 12792 := by decide +kernel
example : 14997 + 0 = 14997 ∧ 14997 + 0 + 0 = 14997 := by decide +kernel
example : 19014 + 12 = 19026 ∧ 19026 + 0 + 0 = 19026 := by decide +kernel
-- ukpga/2009/5
example : 0 ≤ 10 := by decide +kernel
example : 10 + 0 = 10 ∧ 10 + 0 + 0 = 10 := by decide +kernel
example : 10 + 0 = 10 ∧ 10 + 0 + 0 = 10 := by decide +kernel
-- ukpga/2009/6
example : 0 ≤ 26 := by decide +kernel
example : 26 + 0 = 26 ∧ 26 + 0 + 0 = 26 := by decide +kernel
example : 26 + 0 = 26 ∧ 26 + 0 + 0 = 26 := by decide +kernel
-- ukpga/2009/7
example : 0 ≤ 566 := by decide +kernel
example : 576 + 0 = 576 ∧ 576 + 0 + 0 = 576 := by decide +kernel
example : 579 + 0 = 579 ∧ 579 + 0 + 0 = 579 := by decide +kernel
-- ukpga/2009/8
example : 0 ≤ 33 := by decide +kernel
example : 278 + 0 = 278 ∧ 278 + 0 + 0 = 278 := by decide +kernel
example : 33 + 0 = 33 ∧ 33 + 0 + 0 = 33 := by decide +kernel
-- ukpga/2009/9
example : 3 ≤ 21 := by decide +kernel
example : 21 + 165 = 186 ∧ 186 + 0 + 0 = 186 := by decide +kernel
example : 21 + 165 = 186 ∧ 21 + 0 + 165 = 186 := by decide +kernel

end UKLaw.EditionIdentity2009
