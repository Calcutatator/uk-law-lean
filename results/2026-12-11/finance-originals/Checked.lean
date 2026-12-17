import UKLaw.Interpretation.PrimaryCommencement
open UKLaw.Interpretation.PrimaryCommencement

-- ukpga/2015/11
example : readTiming .parliamentAct ⟨2015, 3, 26, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2015, 3, 26, by decide +kernel⟩ := by decide +kernel
example : 416 + 1512 + 266 + 19 = 2213 := by decide +kernel
example : (416 + 1512) * 4 = 7712 + 0 := by decide +kernel
example : 7712 + 1204 = 8916 := by decide +kernel
-- ukpga/2015/33
example : readTiming .parliamentAct ⟨2015, 11, 18, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2015, 11, 18, by decide +kernel⟩ := by decide +kernel
example : 157 + 428 + 970 + 25 = 1580 := by decide +kernel
example : (157 + 428) * 4 = 2340 + 0 := by decide +kernel
example : 2340 + 3562 = 5902 := by decide +kernel
-- ukpga/2017/10
example : readTiming .parliamentAct ⟨2017, 4, 27, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2017, 4, 27, by decide +kernel⟩ := by decide +kernel
example : 140 + 241 + 912 + 9 = 1302 := by decide +kernel
example : (140 + 241) * 4 = 1524 + 0 := by decide +kernel
example : 1524 + 3892 = 5416 := by decide +kernel
-- ukpga/2018/3
example : readTiming .parliamentAct ⟨2018, 3, 15, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2018, 3, 15, by decide +kernel⟩ := by decide +kernel
example : 332 + 286 + 508 + 12 = 1138 := by decide +kernel
example : (286 + 508) * 4 = 3176 + 0 := by decide +kernel
example : 3176 + 1376 = 4552 := by decide +kernel
-- ukpga/2019/1
example : readTiming .parliamentAct ⟨2019, 2, 12, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2019, 2, 12, by decide +kernel⟩ := by decide +kernel
example : 510 + 2068 + 41 + 1 + 516 = 3136 := by decide +kernel
example : (510 + 2068) * 4 = 10312 + 0 := by decide +kernel
example : 10312 + 2780 = 13092 := by decide +kernel
-- ukpga/2020/14
example : readTiming .parliamentAct ⟨2020, 7, 22, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2020, 7, 22, by decide +kernel⟩ := by decide +kernel
example : 249 + 2006 + 411 + 20 = 2686 := by decide +kernel
example : (249 + 2006) * 4 = 9020 + 0 := by decide +kernel
example : 9020 + 2092 = 11112 := by decide +kernel
-- ukpga/2022/3
example : readTiming .parliamentAct ⟨2022, 2, 24, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2022, 2, 24, by decide +kernel⟩ := by decide +kernel
example : 3000 + 2 + 291 + 16 = 3309 := by decide +kernel
example : (2 + 3000) * 4 = 12008 + 0 := by decide +kernel
example : 12008 + 1272 = 13280 := by decide +kernel
-- ukpga/2024/12
example : readTiming .parliamentAct ⟨2024, 5, 24, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2024, 5, 24, by decide +kernel⟩ := by decide +kernel
example : 222 + 40 = 262 := by decide +kernel
example : (0 + 222) * 4 = 888 + 0 := by decide +kernel
example : 888 + 160 = 1048 := by decide +kernel
-- ukpga/2024/3
example : readTiming .parliamentAct ⟨2024, 2, 22, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2024, 2, 22, by decide +kernel⟩ := by decide +kernel
example : 3 + 2356 + 133 = 2492 := by decide +kernel
example : (0 + 2356) * 4 = 9424 + 0 := by decide +kernel
example : 9424 + 1000 = 10424 := by decide +kernel
-- ukpga/2025/8
example : readTiming .parliamentAct ⟨2025, 3, 20, by decide +kernel⟩ .commencement .statutoryDefault =
    .dated .commencement ⟨2025, 3, 20, by decide +kernel⟩ := by decide +kernel
example : 2340 + 347 + 8 = 2695 := by decide +kernel
example : (0 + 2340) * 4 = 9360 + 0 := by decide +kernel
example : 9360 + 1604 = 10964 := by decide +kernel
example : 7712 + 2340 + 1524 + 3176 + 10312 + 9020 + 12008 + 888 + 9424 + 9360 = 65764 := by decide +kernel
