import UKLaw.Legislation.ReviewedAppointments2014

open Std.Time UKLaw.Legislation.ReviewedAppointments2014

namespace UKLaw.CheckedAppointments2014

theorem boundary001 : ⟨2014, 4, 1, by decide +kernel⟩ = (⟨2014, 4, 1, by decide +kernel⟩ : PlainDate) := by decide +kernel
theorem boundary002 : onOrAfter ⟨2014, 4, 1, by decide +kernel⟩ ⟨2014, 10, 29, by decide +kernel⟩ = false := by decide +kernel
theorem boundary003 : ⟨2015, 4, 1, by decide +kernel⟩ = (⟨2015, 4, 1, by decide +kernel⟩ : PlainDate) := by decide +kernel
theorem boundary004 : onOrAfter ⟨2015, 4, 1, by decide +kernel⟩ ⟨2015, 10, 2, by decide +kernel⟩ = false := by decide +kernel
theorem boundary005 : filmRule ⟨2014, 4, 1, by decide +kernel⟩ ⟨2015, 4, 1, by decide +kernel⟩ (.completed ⟨2014, 3, 31, by decide +kernel⟩) = some .before2014Changes := by decide +kernel
theorem boundary006 : filmRule ⟨2014, 4, 1, by decide +kernel⟩ ⟨2015, 4, 1, by decide +kernel⟩ (.completed ⟨2014, 4, 1, by decide +kernel⟩) = some .section32Both := by decide +kernel
theorem boundary007 : filmRule ⟨2014, 4, 1, by decide +kernel⟩ ⟨2015, 4, 1, by decide +kernel⟩ (.completed ⟨2015, 3, 31, by decide +kernel⟩) = some .section32Both := by decide +kernel
theorem boundary008 : filmRule ⟨2014, 4, 1, by decide +kernel⟩ ⟨2015, 4, 1, by decide +kernel⟩ (.completed ⟨2015, 4, 1, by decide +kernel⟩) = some .section32TwoAnd2015Changes := by decide +kernel
theorem boundary009 : filmRule ⟨2014, 4, 1, by decide +kernel⟩ ⟨2015, 4, 1, by decide +kernel⟩ .incomplete = some .section32TwoAnd2015Changes := by decide +kernel
theorem boundary010 : filmRule ⟨2014, 4, 1, by decide +kernel⟩ ⟨2015, 4, 1, by decide +kernel⟩ .unknown = none := by decide +kernel
theorem boundary011 : section18Order ⟨2015, 4, 6, by decide +kernel⟩ ⟨2015, 4, 5, by decide +kernel⟩ 1 = false := by decide +kernel
theorem boundary012 : section18Order ⟨2015, 4, 6, by decide +kernel⟩ ⟨2015, 4, 6, by decide +kernel⟩ 1 = false := by decide +kernel
theorem boundary013 : section18Order ⟨2015, 4, 6, by decide +kernel⟩ ⟨2015, 4, 5, by decide +kernel⟩ 2 = false := by decide +kernel
theorem boundary014 : section18Order ⟨2015, 4, 6, by decide +kernel⟩ ⟨2015, 4, 6, by decide +kernel⟩ 2 = true := by decide +kernel
theorem boundary015 : section18Order ⟨2015, 4, 6, by decide +kernel⟩ ⟨2015, 4, 5, by decide +kernel⟩ 3 = false := by decide +kernel
theorem boundary016 : section18Order ⟨2015, 4, 6, by decide +kernel⟩ ⟨2015, 4, 6, by decide +kernel⟩ 3 = true := by decide +kernel
theorem boundary017 : section18Order ⟨2015, 4, 6, by decide +kernel⟩ ⟨2015, 4, 5, by decide +kernel⟩ 4 = false := by decide +kernel
theorem boundary018 : section18Order ⟨2015, 4, 6, by decide +kernel⟩ ⟨2015, 4, 6, by decide +kernel⟩ 4 = true := by decide +kernel
theorem boundary019 : section18Order ⟨2015, 4, 6, by decide +kernel⟩ ⟨2015, 4, 5, by decide +kernel⟩ 5 = false := by decide +kernel
theorem boundary020 : section18Order ⟨2015, 4, 6, by decide +kernel⟩ ⟨2015, 4, 6, by decide +kernel⟩ 5 = false := by decide +kernel
theorem boundary021 : scottishOffence ⟨2021, 2, 10, by decide +kernel⟩ ⟨2021, 2, 9, by decide +kernel⟩ ⟨2021, 2, 10, by decide +kernel⟩ = some false := by decide +kernel
theorem boundary022 : scottishOffence ⟨2021, 2, 10, by decide +kernel⟩ ⟨2021, 2, 10, by decide +kernel⟩ ⟨2021, 2, 10, by decide +kernel⟩ = some true := by decide +kernel
theorem boundary023 : scottishOffence ⟨2021, 2, 10, by decide +kernel⟩ ⟨2021, 2, 10, by decide +kernel⟩ ⟨2021, 2, 9, by decide +kernel⟩ = none := by decide +kernel
theorem boundary024 : tobaccoOffences ⟨2016, 7, 1, by decide +kernel⟩ [some ⟨2016, 7, 1, by decide +kernel⟩, some ⟨2016, 6, 30, by decide +kernel⟩] = some false := by decide +kernel
theorem boundary025 : tobaccoOffences ⟨2016, 7, 1, by decide +kernel⟩ [some ⟨2016, 7, 1, by decide +kernel⟩, none] = none := by decide +kernel
theorem boundary026 : tobaccoOffences ⟨2016, 7, 1, by decide +kernel⟩ [some ⟨2016, 7, 1, by decide +kernel⟩] = some true := by decide +kernel
theorem boundary027 : tobaccoOffences ⟨2016, 7, 1, by decide +kernel⟩ [some ⟨2016, 7, 1, by decide +kernel⟩, some ⟨2016, 6, 30, by decide +kernel⟩] = some false := by decide +kernel
theorem boundary028 : tobaccoOffences ⟨2016, 7, 1, by decide +kernel⟩ [some ⟨2016, 7, 1, by decide +kernel⟩, none] = none := by decide +kernel
theorem boundary029 : tobaccoOffences ⟨2016, 7, 1, by decide +kernel⟩ [some ⟨2016, 7, 1, by decide +kernel⟩] = some true := by decide +kernel
theorem boundary030 : onOrAfter ⟨2016, 4, 5, by decide +kernel⟩ ⟨2016, 4, 6, by decide +kernel⟩ = false := by decide +kernel
theorem boundary031 : onOrAfter ⟨2016, 4, 6, by decide +kernel⟩ ⟨2016, 4, 6, by decide +kernel⟩ = true := by decide +kernel
theorem boundary032 : onOrAfter ⟨2016, 4, 5, by decide +kernel⟩ ⟨2016, 4, 6, by decide +kernel⟩ = false := by decide +kernel
theorem boundary033 : onOrAfter ⟨2016, 4, 6, by decide +kernel⟩ ⟨2016, 4, 6, by decide +kernel⟩ = true := by decide +kernel
theorem boundary034 : onOrAfter ⟨2016, 4, 5, by decide +kernel⟩ ⟨2016, 4, 6, by decide +kernel⟩ = false := by decide +kernel
theorem boundary035 : onOrAfter ⟨2016, 4, 6, by decide +kernel⟩ ⟨2016, 4, 6, by decide +kernel⟩ = true := by decide +kernel
theorem boundary036 : onOrAfter ⟨2016, 6, 30, by decide +kernel⟩ ⟨2016, 7, 1, by decide +kernel⟩ = false := by decide +kernel
theorem boundary037 : onOrAfter ⟨2016, 7, 1, by decide +kernel⟩ ⟨2016, 7, 1, by decide +kernel⟩ = true := by decide +kernel
theorem boundary038 : onOrAfter ⟨2016, 4, 5, by decide +kernel⟩ ⟨2016, 4, 6, by decide +kernel⟩ = false := by decide +kernel
theorem boundary039 : onOrAfter ⟨2016, 4, 6, by decide +kernel⟩ ⟨2016, 4, 6, by decide +kernel⟩ = true := by decide +kernel
theorem boundary040 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .england 2 = none := by decide +kernel
theorem boundary041 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .england 3 = some ⟨2015, 4, 15, by decide +kernel⟩ := by decide +kernel
theorem boundary042 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .england 4 = some ⟨2015, 4, 15, by decide +kernel⟩ := by decide +kernel
theorem boundary043 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .england 5 = some ⟨2015, 4, 15, by decide +kernel⟩ := by decide +kernel
theorem boundary044 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .england 6 = some ⟨2015, 4, 15, by decide +kernel⟩ := by decide +kernel
theorem boundary045 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .england 7 = none := by decide +kernel
theorem boundary046 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .wales 2 = none := by decide +kernel
theorem boundary047 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .wales 3 = some ⟨2015, 4, 15, by decide +kernel⟩ := by decide +kernel
theorem boundary048 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .wales 4 = some ⟨2015, 4, 15, by decide +kernel⟩ := by decide +kernel
theorem boundary049 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .wales 5 = some ⟨2015, 4, 15, by decide +kernel⟩ := by decide +kernel
theorem boundary050 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .wales 6 = some ⟨2015, 4, 15, by decide +kernel⟩ := by decide +kernel
theorem boundary051 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .wales 7 = none := by decide +kernel
theorem boundary052 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .scotland 2 = none := by decide +kernel
theorem boundary053 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .scotland 3 = some ⟨2021, 9, 17, by decide +kernel⟩ := by decide +kernel
theorem boundary054 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .scotland 4 = some ⟨2021, 9, 17, by decide +kernel⟩ := by decide +kernel
theorem boundary055 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .scotland 5 = some ⟨2021, 9, 17, by decide +kernel⟩ := by decide +kernel
theorem boundary056 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .scotland 6 = some ⟨2021, 9, 17, by decide +kernel⟩ := by decide +kernel
theorem boundary057 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .scotland 7 = none := by decide +kernel
theorem boundary058 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .northernIreland 2 = none := by decide +kernel
theorem boundary059 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .northernIreland 3 = some ⟨2015, 4, 15, by decide +kernel⟩ := by decide +kernel
theorem boundary060 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .northernIreland 4 = some ⟨2015, 4, 15, by decide +kernel⟩ := by decide +kernel
theorem boundary061 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .northernIreland 5 = some ⟨2015, 4, 15, by decide +kernel⟩ := by decide +kernel
theorem boundary062 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .northernIreland 6 = some ⟨2015, 4, 15, by decide +kernel⟩ := by decide +kernel
theorem boundary063 : paragraph113Day ⟨2015, 4, 15, by decide +kernel⟩ ⟨2021, 9, 17, by decide +kernel⟩ .northernIreland 7 = none := by decide +kernel
theorem boundary064 : ⟨2014, 12, 12, by decide +kernel⟩ = (⟨2014, 12, 12, by decide +kernel⟩ : PlainDate) := by decide +kernel
theorem boundary065 : onOrAfter ⟨2016, 3, 31, by decide +kernel⟩ ⟨2016, 4, 1, by decide +kernel⟩ = false := by decide +kernel
theorem boundary066 : onOrAfter ⟨2016, 4, 1, by decide +kernel⟩ ⟨2016, 4, 1, by decide +kernel⟩ = true := by decide +kernel

end UKLaw.CheckedAppointments2014
