import UKLaw.Legislation.FinanceTiming2010

open UKLaw UKLaw.Legislation.FinanceTiming2010
set_option maxHeartbeats 0
set_option maxRecDepth 8192

-- ukpga/2010/13
example : assent .april = ⟨2010, 4, 8, by decide +kernel⟩ := by decide +kernel
example : 
  basis .april (.sec 1) = .statutoryDefault ∧
  wholeStart .april (.sec 1) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 2) = .statutoryDefault ∧
  wholeStart .april (.sec 2) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 3) = .statutoryDefault ∧
  wholeStart .april (.sec 3) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 4) = .statutoryDefault ∧
  wholeStart .april (.sec 4) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 5) = .statutoryDefault ∧
  wholeStart .april (.sec 5) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 6) = .statutoryDefault ∧
  wholeStart .april (.sec 6) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 7) = .statutoryDefault ∧
  wholeStart .april (.sec 7) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 8) = .statutoryDefault ∧
  wholeStart .april (.sec 8) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 9) = .withheld ∧
  wholeStart .april (.sec 9) = none ∧
  basis .april (.sec 10) = .withheld ∧
  wholeStart .april (.sec 10) = none ∧
  basis .april (.sec 11) = .statutoryDefault ∧
  wholeStart .april (.sec 11) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 12) = .withheld ∧
  wholeStart .april (.sec 12) = none := by decide +kernel
example : 
  basis .april (.sec 13) = .statutoryDefault ∧
  wholeStart .april (.sec 13) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 14) = .statutoryDefault ∧
  wholeStart .april (.sec 14) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 15) = .statutoryDefault ∧
  wholeStart .april (.sec 15) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 16) = .statutoryDefault ∧
  wholeStart .april (.sec 16) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 17) = .statutoryDefault ∧
  wholeStart .april (.sec 17) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 18) = .statutoryDefault ∧
  wholeStart .april (.sec 18) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 19) = .statutoryDefault ∧
  wholeStart .april (.sec 19) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 20) = .statutoryDefault ∧
  wholeStart .april (.sec 20) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 21) = .statutoryDefault ∧
  wholeStart .april (.sec 21) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 22) = .statutoryDefault ∧
  wholeStart .april (.sec 22) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 23) = .statutoryDefault ∧
  wholeStart .april (.sec 23) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 24) = .statutoryDefault ∧
  wholeStart .april (.sec 24) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) := by decide +kernel
example : 
  basis .april (.sec 25) = .statutoryDefault ∧
  wholeStart .april (.sec 25) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 26) = .statutoryDefault ∧
  wholeStart .april (.sec 26) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 27) = .statutoryDefault ∧
  wholeStart .april (.sec 27) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 28) = .statutoryDefault ∧
  wholeStart .april (.sec 28) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 29) = .statutoryDefault ∧
  wholeStart .april (.sec 29) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 30) = .statutoryDefault ∧
  wholeStart .april (.sec 30) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 31) = .statutoryDefault ∧
  wholeStart .april (.sec 31) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 32) = .statutoryDefault ∧
  wholeStart .april (.sec 32) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 33) = .withheld ∧
  wholeStart .april (.sec 33) = none ∧
  basis .april (.sec 34) = .statutoryDefault ∧
  wholeStart .april (.sec 34) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 35) = .statutoryDefault ∧
  wholeStart .april (.sec 35) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 36) = .statutoryDefault ∧
  wholeStart .april (.sec 36) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) := by decide +kernel
example : 
  basis .april (.sec 37) = .statutoryDefault ∧
  wholeStart .april (.sec 37) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 38) = .statutoryDefault ∧
  wholeStart .april (.sec 38) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 39) = .withheld ∧
  wholeStart .april (.sec 39) = none ∧
  basis .april (.sec 40) = .statutoryDefault ∧
  wholeStart .april (.sec 40) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 41) = .statutoryDefault ∧
  wholeStart .april (.sec 41) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 42) = .statutoryDefault ∧
  wholeStart .april (.sec 42) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 43) = .statutoryDefault ∧
  wholeStart .april (.sec 43) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 44) = .statutoryDefault ∧
  wholeStart .april (.sec 44) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 45) = .statutoryDefault ∧
  wholeStart .april (.sec 45) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 46) = .statutoryDefault ∧
  wholeStart .april (.sec 46) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 47) = .statutoryDefault ∧
  wholeStart .april (.sec 47) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 48) = .statutoryDefault ∧
  wholeStart .april (.sec 48) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) := by decide +kernel
example : 
  basis .april (.sec 49) = .statutoryDefault ∧
  wholeStart .april (.sec 49) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 50) = .statutoryDefault ∧
  wholeStart .april (.sec 50) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 51) = .statutoryDefault ∧
  wholeStart .april (.sec 51) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 52) = .statutoryDefault ∧
  wholeStart .april (.sec 52) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 53) = .statutoryDefault ∧
  wholeStart .april (.sec 53) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 54) = .statutoryDefault ∧
  wholeStart .april (.sec 54) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 55) = .statutoryDefault ∧
  wholeStart .april (.sec 55) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 56) = .statutoryDefault ∧
  wholeStart .april (.sec 56) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 57) = .statutoryDefault ∧
  wholeStart .april (.sec 57) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 58) = .withheld ∧
  wholeStart .april (.sec 58) = none ∧
  basis .april (.sec 59) = .statutoryDefault ∧
  wholeStart .april (.sec 59) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 60) = .statutoryDefault ∧
  wholeStart .april (.sec 60) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) := by decide +kernel
example : 
  basis .april (.sec 61) = .statutoryDefault ∧
  wholeStart .april (.sec 61) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 62) = .statutoryDefault ∧
  wholeStart .april (.sec 62) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 63) = .statutoryDefault ∧
  wholeStart .april (.sec 63) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 64) = .statutoryDefault ∧
  wholeStart .april (.sec 64) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 65) = .statutoryDefault ∧
  wholeStart .april (.sec 65) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 66) = .statutoryDefault ∧
  wholeStart .april (.sec 66) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 67) = .statutoryDefault ∧
  wholeStart .april (.sec 67) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 68) = .statutoryDefault ∧
  wholeStart .april (.sec 68) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 69) = .statutoryDefault ∧
  wholeStart .april (.sec 69) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sec 70) = .statutoryDefault ∧
  wholeStart .april (.sec 70) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sch 1) = .statutoryDefault ∧
  wholeStart .april (.sch 1) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sch 2) = .statutoryDefault ∧
  wholeStart .april (.sch 2) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) := by decide +kernel
example : 
  basis .april (.sch 3) = .statutoryDefault ∧
  wholeStart .april (.sch 3) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sch 4) = .statutoryDefault ∧
  wholeStart .april (.sch 4) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sch 5) = .statutoryDefault ∧
  wholeStart .april (.sch 5) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sch 6) = .withheld ∧
  wholeStart .april (.sch 6) = none ∧
  basis .april (.sch 7) = .statutoryDefault ∧
  wholeStart .april (.sch 7) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sch 8) = .statutoryDefault ∧
  wholeStart .april (.sch 8) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sch 9) = .statutoryDefault ∧
  wholeStart .april (.sch 9) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sch 10) = .withheld ∧
  wholeStart .april (.sch 10) = none ∧
  basis .april (.sch 11) = .statutoryDefault ∧
  wholeStart .april (.sch 11) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sch 12) = .withheld ∧
  wholeStart .april (.sch 12) = none ∧
  basis .april (.sch 13) = .statutoryDefault ∧
  wholeStart .april (.sch 13) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sch 14) = .statutoryDefault ∧
  wholeStart .april (.sch 14) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) := by decide +kernel
example : 
  basis .april (.sch 15) = .statutoryDefault ∧
  wholeStart .april (.sch 15) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sch 16) = .statutoryDefault ∧
  wholeStart .april (.sch 16) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sch 17) = .withheld ∧
  wholeStart .april (.sch 17) = none ∧
  basis .april (.sch 18) = .statutoryDefault ∧
  wholeStart .april (.sch 18) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sch 19) = .statutoryDefault ∧
  wholeStart .april (.sch 19) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sch 20) = .statutoryDefault ∧
  wholeStart .april (.sch 20) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 9 1) = .statutoryDefault ∧
  wholeStart .april (.sub 9 1) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 9 2) = .withheld ∧
  wholeStart .april (.sub 9 2) = none ∧
  basis .april (.sub 9 3) = .withheld ∧
  wholeStart .april (.sub 9 3) = none ∧
  basis .april (.sub 9 4) = .withheld ∧
  wholeStart .april (.sub 9 4) = none ∧
  basis .april (.sub 9 5) = .withheld ∧
  wholeStart .april (.sub 9 5) = none ∧
  basis .april (.sub 9 6) = .withheld ∧
  wholeStart .april (.sub 9 6) = none := by decide +kernel
example : 
  basis .april (.sub 9 7) = .statutoryDefault ∧
  wholeStart .april (.sub 9 7) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 9 8) = .statutoryDefault ∧
  wholeStart .april (.sub 9 8) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 10 1) = .withheld ∧
  wholeStart .april (.sub 10 1) = none ∧
  basis .april (.sub 10 2) = .statutoryDefault ∧
  wholeStart .april (.sub 10 2) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 12 1) = .withheld ∧
  wholeStart .april (.sub 12 1) = none ∧
  basis .april (.sub 12 2) = .withheld ∧
  wholeStart .april (.sub 12 2) = none ∧
  basis .april (.sub 12 3) = .withheld ∧
  wholeStart .april (.sub 12 3) = none ∧
  basis .april (.sub 12 4) = .withheld ∧
  wholeStart .april (.sub 12 4) = none ∧
  basis .april (.sub 12 5) = .withheld ∧
  wholeStart .april (.sub 12 5) = none ∧
  basis .april (.sub 12 6) = .withheld ∧
  wholeStart .april (.sub 12 6) = none ∧
  basis .april (.sub 12 7) = .withheld ∧
  wholeStart .april (.sub 12 7) = none ∧
  basis .april (.sub 12 8) = .withheld ∧
  wholeStart .april (.sub 12 8) = none := by decide +kernel
example : 
  basis .april (.sub 12 9) = .withheld ∧
  wholeStart .april (.sub 12 9) = none ∧
  basis .april (.sub 12 10) = .withheld ∧
  wholeStart .april (.sub 12 10) = none ∧
  basis .april (.sub 12 11) = .withheld ∧
  wholeStart .april (.sub 12 11) = none ∧
  basis .april (.sub 12 12) = .statutoryDefault ∧
  wholeStart .april (.sub 12 12) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 33 1) = .withheld ∧
  wholeStart .april (.sub 33 1) = none ∧
  basis .april (.sub 33 2) = .withheld ∧
  wholeStart .april (.sub 33 2) = none ∧
  basis .april (.sub 33 3) = .withheld ∧
  wholeStart .april (.sub 33 3) = none ∧
  basis .april (.sub 33 4) = .statutoryDefault ∧
  wholeStart .april (.sub 33 4) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 39 1) = .withheld ∧
  wholeStart .april (.sub 39 1) = none ∧
  basis .april (.sub 39 2) = .withheld ∧
  wholeStart .april (.sub 39 2) = none ∧
  basis .april (.sub 39 3) = .statutoryDefault ∧
  wholeStart .april (.sub 39 3) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 39 4) = .statutoryDefault ∧
  wholeStart .april (.sub 39 4) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) := by decide +kernel
example : 
  basis .april (.sub 39 5) = .statutoryDefault ∧
  wholeStart .april (.sub 39 5) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 39 6) = .statutoryDefault ∧
  wholeStart .april (.sub 39 6) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 39 7) = .statutoryDefault ∧
  wholeStart .april (.sub 39 7) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 39 8) = .statutoryDefault ∧
  wholeStart .april (.sub 39 8) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 39 9) = .statutoryDefault ∧
  wholeStart .april (.sub 39 9) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 58 1) = .statutoryDefault ∧
  wholeStart .april (.sub 58 1) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 58 2) = .withheld ∧
  wholeStart .april (.sub 58 2) = none ∧
  basis .april (.sub 58 3) = .withheld ∧
  wholeStart .april (.sub 58 3) = none ∧
  basis .april (.sub 58 4) = .withheld ∧
  wholeStart .april (.sub 58 4) = none ∧
  basis .april (.sub 58 5) = .withheld ∧
  wholeStart .april (.sub 58 5) = none ∧
  basis .april (.sub 58 6) = .statutoryDefault ∧
  wholeStart .april (.sub 58 6) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 58 7) = .statutoryDefault ∧
  wholeStart .april (.sub 58 7) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) := by decide +kernel
example : 
  basis .april (.sub 58 8) = .statutoryDefault ∧
  wholeStart .april (.sub 58 8) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 58 9) = .statutoryDefault ∧
  wholeStart .april (.sub 58 9) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 58 10) = .statutoryDefault ∧
  wholeStart .april (.sub 58 10) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 58 11) = .statutoryDefault ∧
  wholeStart .april (.sub 58 11) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 58 12) = .statutoryDefault ∧
  wholeStart .april (.sub 58 12) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 58 13) = .statutoryDefault ∧
  wholeStart .april (.sub 58 13) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 58 14) = .statutoryDefault ∧
  wholeStart .april (.sub 58 14) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 58 15) = .statutoryDefault ∧
  wholeStart .april (.sub 58 15) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 58 16) = .statutoryDefault ∧
  wholeStart .april (.sub 58 16) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 58 17) = .statutoryDefault ∧
  wholeStart .april (.sub 58 17) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 58 18) = .statutoryDefault ∧
  wholeStart .april (.sub 58 18) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.sub 58 19) = .statutoryDefault ∧
  wholeStart .april (.sub 58 19) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) := by decide +kernel
example : 
  basis .april (.sub 58 20) = .statutoryDefault ∧
  wholeStart .april (.sub 58 20) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.para 6 1) = .withheld ∧
  wholeStart .april (.para 6 1) = none ∧
  basis .april (.para 6 2) = .withheld ∧
  wholeStart .april (.para 6 2) = none ∧
  basis .april (.para 6 3) = .withheld ∧
  wholeStart .april (.para 6 3) = none ∧
  basis .april (.para 6 4) = .withheld ∧
  wholeStart .april (.para 6 4) = none ∧
  basis .april (.para 6 5) = .withheld ∧
  wholeStart .april (.para 6 5) = none ∧
  basis .april (.para 6 6) = .withheld ∧
  wholeStart .april (.para 6 6) = none ∧
  basis .april (.para 6 7) = .withheld ∧
  wholeStart .april (.para 6 7) = none ∧
  basis .april (.para 6 8) = .withheld ∧
  wholeStart .april (.para 6 8) = none ∧
  basis .april (.para 6 9) = .withheld ∧
  wholeStart .april (.para 6 9) = none ∧
  basis .april (.para 6 10) = .withheld ∧
  wholeStart .april (.para 6 10) = none ∧
  basis .april (.para 6 11) = .withheld ∧
  wholeStart .april (.para 6 11) = none := by decide +kernel
example : 
  basis .april (.para 6 12) = .withheld ∧
  wholeStart .april (.para 6 12) = none ∧
  basis .april (.para 6 13) = .withheld ∧
  wholeStart .april (.para 6 13) = none ∧
  basis .april (.para 6 14) = .withheld ∧
  wholeStart .april (.para 6 14) = none ∧
  basis .april (.para 6 15) = .withheld ∧
  wholeStart .april (.para 6 15) = none ∧
  basis .april (.para 6 16) = .withheld ∧
  wholeStart .april (.para 6 16) = none ∧
  basis .april (.para 6 17) = .withheld ∧
  wholeStart .april (.para 6 17) = none ∧
  basis .april (.para 6 18) = .withheld ∧
  wholeStart .april (.para 6 18) = none ∧
  basis .april (.para 6 19) = .withheld ∧
  wholeStart .april (.para 6 19) = none ∧
  basis .april (.para 6 20) = .withheld ∧
  wholeStart .april (.para 6 20) = none ∧
  basis .april (.para 6 21) = .withheld ∧
  wholeStart .april (.para 6 21) = none ∧
  basis .april (.para 6 22) = .withheld ∧
  wholeStart .april (.para 6 22) = none ∧
  basis .april (.para 6 23) = .withheld ∧
  wholeStart .april (.para 6 23) = none := by decide +kernel
example : 
  basis .april (.para 6 24) = .withheld ∧
  wholeStart .april (.para 6 24) = none ∧
  basis .april (.para 6 25) = .withheld ∧
  wholeStart .april (.para 6 25) = none ∧
  basis .april (.para 6 26) = .withheld ∧
  wholeStart .april (.para 6 26) = none ∧
  basis .april (.para 6 27) = .withheld ∧
  wholeStart .april (.para 6 27) = none ∧
  basis .april (.para 6 28) = .withheld ∧
  wholeStart .april (.para 6 28) = none ∧
  basis .april (.para 6 29) = .statutoryDefault ∧
  wholeStart .april (.para 6 29) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.para 6 30) = .withheld ∧
  wholeStart .april (.para 6 30) = none ∧
  basis .april (.para 6 31) = .withheld ∧
  wholeStart .april (.para 6 31) = none ∧
  basis .april (.para 6 32) = .withheld ∧
  wholeStart .april (.para 6 32) = none ∧
  basis .april (.para 6 33) = .statutoryDefault ∧
  wholeStart .april (.para 6 33) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.para 6 34) = .statutoryDefault ∧
  wholeStart .april (.para 6 34) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.para 6 35) = .statutoryDefault ∧
  wholeStart .april (.para 6 35) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) := by decide +kernel
example : 
  basis .april (.para 12 1) = .withheld ∧
  wholeStart .april (.para 12 1) = none ∧
  basis .april (.para 12 2) = .statutoryDefault ∧
  wholeStart .april (.para 12 2) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.para 12 3) = .statutoryDefault ∧
  wholeStart .april (.para 12 3) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.para 12 4) = .statutoryDefault ∧
  wholeStart .april (.para 12 4) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.para 12 5) = .statutoryDefault ∧
  wholeStart .april (.para 12 5) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.para 12 6) = .withheld ∧
  wholeStart .april (.para 12 6) = none ∧
  basis .april (.para 12 7) = .statutoryDefault ∧
  wholeStart .april (.para 12 7) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.para 12 8) = .statutoryDefault ∧
  wholeStart .april (.para 12 8) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.para 12 9) = .statutoryDefault ∧
  wholeStart .april (.para 12 9) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.para 12 10) = .statutoryDefault ∧
  wholeStart .april (.para 12 10) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.para 12 11) = .statutoryDefault ∧
  wholeStart .april (.para 12 11) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.para 12 12) = .statutoryDefault ∧
  wholeStart .april (.para 12 12) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) := by decide +kernel
example : 
  basis .april (.para 12 13) = .statutoryDefault ∧
  wholeStart .april (.para 12 13) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.para 12 14) = .withheld ∧
  wholeStart .april (.para 12 14) = none ∧
  basis .april (.para 12 15) = .statutoryDefault ∧
  wholeStart .april (.para 12 15) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) ∧
  basis .april (.para 17 1) = .withheld ∧
  wholeStart .april (.para 17 1) = none ∧
  basis .april (.para 17 2) = .withheld ∧
  wholeStart .april (.para 17 2) = none ∧
  basis .april (.para 17 3) = .withheld ∧
  wholeStart .april (.para 17 3) = none ∧
  basis .april (.para 17 4) = .withheld ∧
  wholeStart .april (.para 17 4) = none ∧
  basis .april (.para 17 5) = .withheld ∧
  wholeStart .april (.para 17 5) = none ∧
  basis .april (.para 17 6) = .withheld ∧
  wholeStart .april (.para 17 6) = none ∧
  basis .april (.para 17 7) = .withheld ∧
  wholeStart .april (.para 17 7) = none ∧
  basis .april (.para 17 8) = .withheld ∧
  wholeStart .april (.para 17 8) = none ∧
  basis .april (.para 17 9) = .withheld ∧
  wholeStart .april (.para 17 9) = none := by decide +kernel
example : 
  basis .april (.para 17 10) = .withheld ∧
  wholeStart .april (.para 17 10) = none ∧
  basis .april (.para 17 11) = .statutoryDefault ∧
  wholeStart .april (.para 17 11) = some (.beginningOfDay ⟨2010, 4, 8, by decide +kernel⟩) := by decide +kernel
-- ukpga/2010/13/section/9/7
example : Effect.act .alcoholFirst = .april ∧ Effect.boundary .alcoholFirst = ⟨⟨2010, 3, 29, by decide +kernel⟩, 0⟩ := by decide +kernel
-- ukpga/2010/13/section/9/8
example : Effect.act .alcoholSecond = .april ∧ Effect.boundary .alcoholSecond = ⟨⟨2010, 6, 30, by decide +kernel⟩, 0⟩ := by decide +kernel
-- ukpga/2010/13/section/10/2
example : Effect.act .tobacco = .april ∧ Effect.boundary .tobacco = ⟨⟨2010, 3, 24, by decide +kernel⟩, 64800⟩ := by decide +kernel
-- ukpga/2010/13/section/12/12
example : Effect.act .fuel = .april ∧ Effect.boundary .fuel = ⟨⟨2010, 4, 1, by decide +kernel⟩, 0⟩ := by decide +kernel
-- ukpga/2010/13/section/33/4
example : Effect.act .remittance = .april ∧ Effect.boundary .remittance = ⟨⟨2010, 4, 6, by decide +kernel⟩, 0⟩ := by decide +kernel
-- ukpga/2010/13/schedule/6/paragraph/33/1
example : Effect.act .charityPartOne = .april ∧ Effect.boundary .charityPartOne = ⟨⟨2010, 4, 6, by decide +kernel⟩, 0⟩ := by decide +kernel
-- ukpga/2010/13/schedule/6/paragraph/35
example : Effect.act .charityPartThree = .april ∧ Effect.boundary .charityPartThree = ⟨⟨2010, 4, 6, by decide +kernel⟩, 0⟩ := by decide +kernel
-- ukpga/2010/13/schedule/12/paragraph/15/2
example : Effect.act .incomeParagraph6 = .april ∧ Effect.boundary .incomeParagraph6 = ⟨⟨2009, 4, 1, by decide +kernel⟩, 0⟩ := by decide +kernel
-- ukpga/2010/13/section/39/3/a
example : Effect.act .options = .april ∧ Effect.boundary .options = ⟨⟨2010, 9, 24, by decide +kernel⟩, 0⟩ := by decide +kernel
-- ukpga/2010/13/schedule/12/paragraph/15/4
example : Effect.act .repealsParagraph14 = .april ∧ Effect.boundary .repealsParagraph14 = ⟨⟨2010, 4, 1, by decide +kernel⟩, 0⟩ := by decide +kernel
-- ukpga/2010/31
example : assent .july = ⟨2010, 7, 27, by decide +kernel⟩ := by decide +kernel
example : 
  basis .july (.sec 1) = .statutoryDefault ∧
  wholeStart .july (.sec 1) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) ∧
  basis .july (.sec 2) = .statutoryDefault ∧
  wholeStart .july (.sec 2) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) ∧
  basis .july (.sec 3) = .statutoryDefault ∧
  wholeStart .july (.sec 3) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) ∧
  basis .july (.sec 4) = .statutoryDefault ∧
  wholeStart .july (.sec 4) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) ∧
  basis .july (.sec 5) = .statutoryDefault ∧
  wholeStart .july (.sec 5) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) ∧
  basis .july (.sec 6) = .statutoryDefault ∧
  wholeStart .july (.sec 6) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) ∧
  basis .july (.sec 7) = .statutoryDefault ∧
  wholeStart .july (.sec 7) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) ∧
  basis .july (.sec 8) = .statutoryDefault ∧
  wholeStart .july (.sec 8) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) ∧
  basis .july (.sec 9) = .statutoryDefault ∧
  wholeStart .july (.sec 9) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) ∧
  basis .july (.sec 10) = .statutoryDefault ∧
  wholeStart .july (.sec 10) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) ∧
  basis .july (.sec 11) = .statutoryDefault ∧
  wholeStart .july (.sec 11) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) ∧
  basis .july (.sch 1) = .statutoryDefault ∧
  wholeStart .july (.sch 1) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) := by decide +kernel
example : 
  basis .july (.sch 2) = .statutoryDefault ∧
  wholeStart .july (.sch 2) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) ∧
  basis .july (.sch 3) = .statutoryDefault ∧
  wholeStart .july (.sch 3) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) ∧
  basis .july (.sch 4) = .statutoryDefault ∧
  wholeStart .july (.sch 4) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) ∧
  basis .july (.sch 5) = .statutoryDefault ∧
  wholeStart .july (.sch 5) = some (.beginningOfDay ⟨2010, 7, 27, by decide +kernel⟩) := by decide +kernel
-- ukpga/2010/33
example : assent .december = ⟨2010, 12, 16, by decide +kernel⟩ := by decide +kernel
example : 
  basis .december (.sec 1) = .statutoryDefault ∧
  wholeStart .december (.sec 1) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 2) = .statutoryDefault ∧
  wholeStart .december (.sec 2) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 3) = .statutoryDefault ∧
  wholeStart .december (.sec 3) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 4) = .statutoryDefault ∧
  wholeStart .december (.sec 4) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 5) = .statutoryDefault ∧
  wholeStart .december (.sec 5) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 6) = .statutoryDefault ∧
  wholeStart .december (.sec 6) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 7) = .statutoryDefault ∧
  wholeStart .december (.sec 7) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 8) = .statutoryDefault ∧
  wholeStart .december (.sec 8) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 9) = .statutoryDefault ∧
  wholeStart .december (.sec 9) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 10) = .statutoryDefault ∧
  wholeStart .december (.sec 10) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 11) = .statutoryDefault ∧
  wholeStart .december (.sec 11) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 12) = .statutoryDefault ∧
  wholeStart .december (.sec 12) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) := by decide +kernel
example : 
  basis .december (.sec 13) = .statutoryDefault ∧
  wholeStart .december (.sec 13) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 14) = .statutoryDefault ∧
  wholeStart .december (.sec 14) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 15) = .statutoryDefault ∧
  wholeStart .december (.sec 15) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 16) = .statutoryDefault ∧
  wholeStart .december (.sec 16) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 17) = .statutoryDefault ∧
  wholeStart .december (.sec 17) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 18) = .statutoryDefault ∧
  wholeStart .december (.sec 18) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 19) = .statutoryDefault ∧
  wholeStart .december (.sec 19) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 20) = .statutoryDefault ∧
  wholeStart .december (.sec 20) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 21) = .statutoryDefault ∧
  wholeStart .december (.sec 21) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 22) = .statutoryDefault ∧
  wholeStart .december (.sec 22) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 23) = .withheld ∧
  wholeStart .december (.sec 23) = none ∧
  basis .december (.sec 24) = .statutoryDefault ∧
  wholeStart .december (.sec 24) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) := by decide +kernel
example : 
  basis .december (.sec 25) = .statutoryDefault ∧
  wholeStart .december (.sec 25) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 26) = .statutoryDefault ∧
  wholeStart .december (.sec 26) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 27) = .statutoryDefault ∧
  wholeStart .december (.sec 27) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 28) = .statutoryDefault ∧
  wholeStart .december (.sec 28) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 29) = .statutoryDefault ∧
  wholeStart .december (.sec 29) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 30) = .statutoryDefault ∧
  wholeStart .december (.sec 30) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 31) = .statutoryDefault ∧
  wholeStart .december (.sec 31) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 32) = .statutoryDefault ∧
  wholeStart .december (.sec 32) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sec 33) = .statutoryDefault ∧
  wholeStart .december (.sec 33) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sch 1) = .statutoryDefault ∧
  wholeStart .december (.sch 1) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sch 2) = .withheld ∧
  wholeStart .december (.sch 2) = none ∧
  basis .december (.sch 3) = .statutoryDefault ∧
  wholeStart .december (.sch 3) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) := by decide +kernel
example : 
  basis .december (.sch 4) = .statutoryDefault ∧
  wholeStart .december (.sch 4) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sch 5) = .statutoryDefault ∧
  wholeStart .december (.sch 5) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sch 6) = .statutoryDefault ∧
  wholeStart .december (.sch 6) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sch 7) = .statutoryDefault ∧
  wholeStart .december (.sch 7) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sch 8) = .withheld ∧
  wholeStart .december (.sch 8) = none ∧
  basis .december (.sch 9) = .withheld ∧
  wholeStart .december (.sch 9) = none ∧
  basis .december (.sch 10) = .withheld ∧
  wholeStart .december (.sch 10) = none ∧
  basis .december (.sch 11) = .withheld ∧
  wholeStart .december (.sch 11) = none ∧
  basis .december (.sch 12) = .statutoryDefault ∧
  wholeStart .december (.sch 12) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.sch 13) = .withheld ∧
  wholeStart .december (.sch 13) = none ∧
  basis .december (.sch 14) = .withheld ∧
  wholeStart .december (.sch 14) = none ∧
  basis .december (.para 2 1) = .statutoryDefault ∧
  wholeStart .december (.para 2 1) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) := by decide +kernel
example : 
  basis .december (.para 2 2) = .statutoryDefault ∧
  wholeStart .december (.para 2 2) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.para 2 3) = .statutoryDefault ∧
  wholeStart .december (.para 2 3) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.para 2 4) = .statutoryDefault ∧
  wholeStart .december (.para 2 4) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.para 2 5) = .statutoryDefault ∧
  wholeStart .december (.para 2 5) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.para 2 6) = .withheld ∧
  wholeStart .december (.para 2 6) = none ∧
  basis .december (.para 2 7) = .withheld ∧
  wholeStart .december (.para 2 7) = none ∧
  basis .december (.para 2 8) = .statutoryDefault ∧
  wholeStart .december (.para 2 8) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.para 8 1) = .withheld ∧
  wholeStart .december (.para 8 1) = none ∧
  basis .december (.para 8 2) = .statutoryDefault ∧
  wholeStart .december (.para 8 2) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.para 8 3) = .enactedClause ∧
  wholeStart .december (.para 8 3) = some (.beginningOfDay ⟨2011, 1, 1, by decide +kernel⟩) ∧
  basis .december (.para 8 4) = .withheld ∧
  wholeStart .december (.para 8 4) = none ∧
  basis .december (.limb 8 1 1) = .statutoryDefault ∧
  wholeStart .december (.limb 8 1 1) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) := by decide +kernel
example : 
  basis .december (.limb 8 1 2) = .withheld ∧
  wholeStart .december (.limb 8 1 2) = none ∧
  basis .december (.limb 8 1 3) = .statutoryDefault ∧
  wholeStart .december (.limb 8 1 3) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.limb 8 1 4) = .withheld ∧
  wholeStart .december (.limb 8 1 4) = none ∧
  basis .december (.limb 8 1 5) = .statutoryDefault ∧
  wholeStart .december (.limb 8 1 5) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.limb 8 1 6) = .statutoryDefault ∧
  wholeStart .december (.limb 8 1 6) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.limb 8 1 7) = .withheld ∧
  wholeStart .december (.limb 8 1 7) = none ∧
  basis .december (.limb 8 1 8) = .statutoryDefault ∧
  wholeStart .december (.limb 8 1 8) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.limb 8 1 9) = .statutoryDefault ∧
  wholeStart .december (.limb 8 1 9) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.para 14 1) = .withheld ∧
  wholeStart .december (.para 14 1) = none ∧
  basis .december (.para 14 2) = .withheld ∧
  wholeStart .december (.para 14 2) = none ∧
  basis .december (.para 14 3) = .statutoryDefault ∧
  wholeStart .december (.para 14 3) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.limb 14 1 1) = .statutoryDefault ∧
  wholeStart .december (.limb 14 1 1) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) := by decide +kernel
example : 
  basis .december (.limb 14 1 2) = .withheld ∧
  wholeStart .december (.limb 14 1 2) = none ∧
  basis .december (.limb 14 1 3) = .withheld ∧
  wholeStart .december (.limb 14 1 3) = none ∧
  basis .december (.limb 14 1 4) = .statutoryDefault ∧
  wholeStart .december (.limb 14 1 4) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.limb 14 2 1) = .statutoryDefault ∧
  wholeStart .december (.limb 14 2 1) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) ∧
  basis .december (.limb 14 2 2) = .withheld ∧
  wholeStart .december (.limb 14 2 2) = none ∧
  basis .december (.limb 14 2 3) = .withheld ∧
  wholeStart .december (.limb 14 2 3) = none ∧
  basis .december (.limb 14 2 4) = .statutoryDefault ∧
  wholeStart .december (.limb 14 2 4) = some (.beginningOfDay ⟨2010, 12, 16, by decide +kernel⟩) := by decide +kernel
-- ukpga/2010/33/section/23/2
example : Effect.act .cigarettes = .december ∧ Effect.boundary .cigarettes = ⟨⟨2011, 1, 1, by decide +kernel⟩, 0⟩ := by decide +kernel
-- ukpga/2010/33/schedule/8/paragraph/1/8
example : Effect.act .vatSpecified = .december ∧ Effect.boundary .vatSpecified = ⟨⟨2011, 1, 1, by decide +kernel⟩, 0⟩ := by decide +kernel
-- ukpga/2010/33/schedule/14/paragraph/1/4
example : Effect.act .asbestosSettlements = .december ∧ Effect.boundary .asbestosSettlements = ⟨⟨2006, 4, 6, by decide +kernel⟩, 0⟩ := by decide +kernel
-- ukpga/2010/33/schedule/14/paragraph/2/4
example : Effect.act .asbestosSettlements = .december ∧ Effect.boundary .asbestosSettlements = ⟨⟨2006, 4, 6, by decide +kernel⟩, 0⟩ := by decide +kernel
example : boundaryReached .tobacco (.beginningOfDay (assent .april)) ⟨⟨2010, 3, 24, by decide +kernel⟩, 64799⟩ = false := by decide +kernel
example : boundaryReached .tobacco (.beginningOfDay (assent .april)) ⟨⟨2010, 3, 24, by decide +kernel⟩, 64800⟩ = true := by decide +kernel
example : boundaryReached .tobacco (Effect.boundary .tobacco) (Effect.boundary .tobacco) = false := by decide +kernel
example : charityDefinitionBarrier .established .ruledOut = .established := by decide +kernel
example : charityDefinitionBarrier .established .unverified = .unverified := by decide +kernel
example : charityDefinitionBarrier .established .established = .ruledOut := by decide +kernel
example : assent .july = ⟨2010, 7, 27, by decide +kernel⟩ := by decide +kernel
example : premiumFilter none = .unverified := by decide +kernel
example : premiumFilter (some ⟨2011, 1, 3, by decide +kernel⟩) = .ruledOut := by decide +kernel
example : premiumFilter (some ⟨2011, 1, 4, by decide +kernel⟩) = .established := by decide +kernel
example : vatExclusion .ruledOut .unverified = .unverified := by decide +kernel
example : vatExclusion .ruledOut .established = .established := by decide +kernel
example : commencementDay = ⟨2011, 4, 6, by decide +kernel⟩ := by decide +kernel
example : investmentFilter (some commencementDay) (some commencementDay) .ruledOut = .established := by decide +kernel
example : investmentFilter (some commencementDay) (some commencementDay) .unverified = .unverified := by decide +kernel
example : investmentFilter (some commencementDay) (some ⟨2011, 4, 5, by decide +kernel⟩) .ruledOut = .ruledOut := by decide +kernel
example : investmentFilter none (some commencementDay) .ruledOut = .unverified := by decide +kernel
example : 1223 + 353 + 618 = 2194 := by decide +kernel
example : 257 + 0 + 186 = 443 := by decide +kernel
example : 1480 + 353 + 804 = 2637 := by decide +kernel
example : 2194 + 443 = 2637 := by decide +kernel
