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
  ⟨9, 9, 9, 0, 0, 0, 9⟩, -- anaw/2012/1
  ⟨300, 295, 295, 5, 0, 0, 300⟩, -- anaw/2012/2
  ⟨167, 13, 13, 154, 0, 0, 167⟩, -- asp/2012/1
  ⟨59, 50, 50, 9, 0, 0, 59⟩, -- asp/2012/2
  ⟨245, 245, 245, 0, 0, 0, 245⟩, -- asp/2012/3
  ⟨46, 46, 46, 0, 0, 0, 46⟩, -- asp/2012/4
  ⟨1822, 1948, 1811, 11, 137, 0, 1959⟩, -- asp/2012/5
  ⟨11, 11, 11, 0, 0, 0, 11⟩, -- asp/2012/6
  ⟨32, 32, 32, 0, 0, 0, 32⟩, -- asp/2012/7
  ⟨1966, 2236, 1921, 45, 315, 0, 2281⟩, -- asp/2012/8
  ⟨916, 916, 916, 0, 0, 0, 916⟩, -- asp/2012/9
  ⟨47, 47, 47, 0, 0, 0, 47⟩, -- asp/2012/10
  ⟨48, 48, 48, 0, 0, 0, 48⟩, -- asp/2012/11
  ⟨18, 18, 18, 0, 0, 0, 18⟩, -- nia/2012/1
  ⟨44, 11, 11, 33, 0, 0, 44⟩, -- nia/2012/2
  ⟨464, 420, 418, 46, 2, 0, 466⟩, -- nia/2012/3
  ⟨31, 12, 12, 19, 0, 0, 31⟩, -- nia/2012/4
  ⟨15, 15, 15, 0, 0, 0, 15⟩, -- nia/2012/5
  ⟨17, 17, 17, 0, 0, 0, 17⟩, -- ukcm/2012/1
  ⟨27, 0, 0, 0, 0, 27, 27⟩, -- ukla/2012/1
  ⟨194, 0, 0, 0, 0, 194, 194⟩, -- ukla/2012/2
  ⟨37, 37, 37, 0, 0, 0, 37⟩, -- ukpga/2012/1
  ⟨40, 40, 40, 0, 0, 0, 40⟩, -- ukpga/2012/2
  ⟨39, 48, 39, 0, 9, 0, 48⟩, -- ukpga/2012/3
  ⟨39, 39, 39, 0, 0, 0, 39⟩, -- ukpga/2012/4
  ⟨1976, 1985, 1954, 22, 31, 0, 2007⟩, -- ukpga/2012/5
  ⟨150, 142, 142, 8, 0, 0, 150⟩, -- ukpga/2012/6
  ⟨6622, 5781, 5409, 1213, 372, 0, 6994⟩, -- ukpga/2012/7
  ⟨7, 7, 7, 0, 0, 0, 7⟩, -- ukpga/2012/8
  ⟨2246, 2352, 2201, 45, 151, 0, 2397⟩, -- ukpga/2012/9
  ⟨3903, 3746, 3265, 638, 481, 0, 4384⟩, -- ukpga/2012/10
  ⟨545, 502, 502, 43, 0, 0, 545⟩, -- ukpga/2012/11
  ⟨26, 10, 10, 16, 0, 0, 26⟩, -- ukpga/2012/12
  ⟨57, 57, 57, 0, 0, 0, 57⟩, -- ukpga/2012/13
  ⟨6435, 6416, 6185, 250, 231, 0, 6666⟩, -- ukpga/2012/14
  ⟨8, 2, 2, 6, 0, 0, 8⟩, -- ukpga/2012/15
  ⟨45, 45, 45, 0, 0, 0, 45⟩, -- ukpga/2012/16
  ⟨448, 446, 446, 2, 0, 0, 448⟩, -- ukpga/2012/17
  ⟨9, 9, 9, 0, 0, 0, 9⟩, -- ukpga/2012/18
  ⟨2323, 2314, 2304, 19, 10, 0, 2333⟩, -- ukpga/2012/19
  ⟨80, 81, 80, 0, 1, 0, 81⟩, -- ukpga/2012/20
  ⟨3253, 3315, 3207, 46, 108, 0, 3361⟩, -- ukpga/2012/21
  ⟨17, 17, 17, 0, 0, 0, 17⟩, -- ukpga/2012/22
  ⟨272, 238, 214, 58, 24, 0, 296⟩, -- ukpga/2012/23
]

private def coherent (r : Entry) : Bool :=
  r.original == r.shared + r.only_original + r.no_comparison &&
  r.dated == r.shared + r.only_dated &&
  r.distinct == r.original + r.only_dated &&
  (r.no_comparison == 0 || (r.no_comparison == r.original && r.dated == 0))

theorem eachPartition : rows.all coherent = true := by decide +kernel

theorem totalAddresses :
    rows.length = 44 ∧
    (rows.map (·.original)).sum = 35055 ∧
    (rows.map (·.dated)).sum = 34018 ∧
    (rows.map (·.shared)).sum = 32146 ∧
    (rows.map (·.only_original)).sum = 2688 ∧
    (rows.map (·.only_dated)).sum = 1872 ∧
    (rows.map (·.no_comparison)).sum = 221 ∧
    (rows.map (·.distinct)).sum = 36927 := by decide +kernel

end UKLaw.AnnualEditions
