import UKLaw.Legislation.NorthernIrelandTiming2010
open UKLaw.Legislation.NorthernIrelandTiming2010 UKLaw.Interpretation.PrimaryCommencement
set_option maxHeartbeats 0
set_option maxRecDepth 8192

-- nia/2010/1
example : clock ⟨2010, 1, 22, by decide +kernel⟩ .byOrder = some (.delegatedAppointment) ∧ readTiming .northernIrelandAct ⟨2010, 1, 22, by decide +kernel⟩ .commencement .byAppointment = .delegatedAppointment := by decide +kernel
example : clock ⟨2010, 1, 22, by decide +kernel⟩ .statutoryDefault = some (.dated .commencement ⟨2010, 1, 22, by decide +kernel⟩) ∧ readTiming .northernIrelandAct ⟨2010, 1, 22, by decide +kernel⟩ .commencement .statutoryDefault = .dated .commencement ⟨2010, 1, 22, by decide +kernel⟩ := by decide +kernel
private def groups1 : List Group := [
  ⟨.body 1 0, .byOrder, 3⟩,
  ⟨.body 2 0, .byOrder, 1⟩,
  ⟨.body 3 0, .byOrder, 1⟩,
  ⟨.body 4 0, .byOrder, 15⟩,
  ⟨.body 5 0, .byOrder, 1⟩,
  ⟨.body 6 0, .byOrder, 1⟩,
  ⟨.body 7 0, .byOrder, 1⟩,
  ⟨.body 8 0, .byOrder, 1⟩,
  ⟨.body 9 0, .byOrder, 3⟩,
  ⟨.body 10 0, .byOrder, 3⟩,
  ⟨.body 11 0, .byOrder, 3⟩,
  ⟨.body 12 0, .byOrder, 1⟩,
  ⟨.body 13 0, .byOrder, 1⟩,
  ⟨.body 14 0, .byOrder, 3⟩,
  ⟨.body 15 0, .byOrder, 1⟩,
  ⟨.body 16 0, .byOrder, 1⟩,
  ⟨.body 17 0, .byOrder, 1⟩,
  ⟨.body 18 0, .byOrder, 7⟩,
  ⟨.body 19 0, .byOrder, 1⟩,
  ⟨.body 20 0, .byOrder, 5⟩,
  ⟨.body 21 0, .byOrder, 3⟩,
  ⟨.body 22 0, .statutoryDefault, 3⟩,
  ⟨.body 23 0, .statutoryDefault, 1⟩,
  ⟨.schedule 1 0 0, .byOrder, 1⟩,
  ⟨.schedule 2 0 0, .byOrder, 6⟩,
  ⟨.schedule 3 0 0, .byOrder, 1⟩]
example : partition 1 23 3 69 groups1 = true := by decide +kernel
-- nia/2010/2
example : clock ⟨2010, 1, 22, by decide +kernel⟩ .byOrder = some (.delegatedAppointment) ∧ readTiming .northernIrelandAct ⟨2010, 1, 22, by decide +kernel⟩ .commencement .byAppointment = .delegatedAppointment := by decide +kernel
example : clock ⟨2010, 1, 22, by decide +kernel⟩ .assent = some (.dated .commencement ⟨2010, 1, 22, by decide +kernel⟩) ∧ readTiming .northernIrelandAct ⟨2010, 1, 22, by decide +kernel⟩ .commencement (.daysFromAssent 0) = .dated .commencement ⟨2010, 1, 22, by decide +kernel⟩ := by decide +kernel
private def groups2 : List Group := [
  ⟨.body 1 0, .byOrder, 18⟩,
  ⟨.body 2 0, .byOrder, 15⟩,
  ⟨.body 3 0, .byOrder, 7⟩,
  ⟨.body 4 0, .byOrder, 20⟩,
  ⟨.body 5 0, .byOrder, 15⟩,
  ⟨.body 6 0, .byOrder, 4⟩,
  ⟨.body 7 0, .byOrder, 10⟩,
  ⟨.body 8 0, .byOrder, 6⟩,
  ⟨.body 9 0, .byOrder, 5⟩,
  ⟨.body 10 0, .byOrder, 7⟩,
  ⟨.body 11 0, .byOrder, 29⟩,
  ⟨.body 12 0, .byOrder, 31⟩,
  ⟨.body 13 0, .byOrder, 21⟩,
  ⟨.body 14 0, .byOrder, 13⟩,
  ⟨.body 15 0, .byOrder, 8⟩,
  ⟨.body 16 0, .byOrder, 28⟩,
  ⟨.body 17 0, .byOrder, 16⟩,
  ⟨.body 18 0, .byOrder, 30⟩,
  ⟨.body 19 0, .byOrder, 3⟩,
  ⟨.body 20 0, .byOrder, 8⟩,
  ⟨.body 21 0, .byOrder, 18⟩,
  ⟨.body 22 0, .byOrder, 10⟩,
  ⟨.body 23 0, .byOrder, 32⟩,
  ⟨.body 24 0, .byOrder, 10⟩,
  ⟨.body 25 0, .byOrder, 19⟩,
  ⟨.body 26 0, .byOrder, 12⟩,
  ⟨.body 27 0, .byOrder, 6⟩,
  ⟨.body 28 0, .byOrder, 12⟩,
  ⟨.body 29 0, .byOrder, 16⟩,
  ⟨.body 30 0, .byOrder, 1⟩,
  ⟨.body 31 0, .byOrder, 13⟩,
  ⟨.body 32 0, .byOrder, 9⟩,
  ⟨.body 33 0, .byOrder, 3⟩,
  ⟨.body 34 0, .byOrder, 9⟩,
  ⟨.body 35 0, .byOrder, 11⟩,
  ⟨.body 36 0, .byOrder, 16⟩,
  ⟨.body 37 0, .byOrder, 10⟩,
  ⟨.body 38 0, .byOrder, 19⟩,
  ⟨.body 39 0, .byOrder, 14⟩,
  ⟨.body 40 0, .byOrder, 17⟩,
  ⟨.body 41 0, .byOrder, 5⟩,
  ⟨.body 42 0, .byOrder, 4⟩,
  ⟨.body 43 0, .byOrder, 13⟩,
  ⟨.body 44 0, .byOrder, 1⟩,
  ⟨.body 45 0, .byOrder, 3⟩,
  ⟨.body 46 0, .byOrder, 6⟩,
  ⟨.body 47 0, .byOrder, 20⟩,
  ⟨.body 48 0, .byOrder, 10⟩,
  ⟨.body 49 0, .byOrder, 11⟩,
  ⟨.body 50 0, .byOrder, 1⟩,
  ⟨.body 51 0, .byOrder, 3⟩,
  ⟨.body 52 0, .byOrder, 3⟩,
  ⟨.body 53 0, .byOrder, 1⟩,
  ⟨.body 54 0, .assent, 1⟩,
  ⟨.body 55 0, .byOrder, 3⟩,
  ⟨.body 56 0, .byOrder, 5⟩,
  ⟨.body 57 0, .assent, 29⟩,
  ⟨.body 58 0, .assent, 7⟩,
  ⟨.body 59 0, .byOrder, 3⟩,
  ⟨.body 60 0, .assent, 11⟩,
  ⟨.body 61 0, .assent, 1⟩,
  ⟨.schedule 1 0 0, .byOrder, 59⟩,
  ⟨.schedule 2 0 0, .byOrder, 94⟩,
  ⟨.schedule 3 0 0, .byOrder, 16⟩,
  ⟨.schedule 4 0 0, .byOrder, 1⟩]
example : partition 2 61 4 862 groups2 = true := by decide +kernel
-- nia/2010/3
example : clock ⟨2010, 2, 12, by decide +kernel⟩ .byOrder = some (.delegatedAppointment) ∧ readTiming .northernIrelandAct ⟨2010, 2, 12, by decide +kernel⟩ .commencement .byAppointment = .delegatedAppointment := by decide +kernel
example : clock ⟨2010, 2, 12, by decide +kernel⟩ .statutoryDefault = some (.dated .commencement ⟨2010, 2, 12, by decide +kernel⟩) ∧ readTiming .northernIrelandAct ⟨2010, 2, 12, by decide +kernel⟩ .commencement .statutoryDefault = .dated .commencement ⟨2010, 2, 12, by decide +kernel⟩ := by decide +kernel
private def groups3 : List Group := [
  ⟨.body 1 0, .byOrder, 6⟩,
  ⟨.body 2 0, .byOrder, 8⟩,
  ⟨.body 3 0, .statutoryDefault, 3⟩,
  ⟨.schedule 1 0 0, .byOrder, 33⟩]
example : partition 3 3 1 50 groups3 = true := by decide +kernel
-- nia/2010/4
example : clock ⟨2010, 2, 12, by decide +kernel⟩ .byOrder = some (.delegatedAppointment) ∧ readTiming .northernIrelandAct ⟨2010, 2, 12, by decide +kernel⟩ .commencement .byAppointment = .delegatedAppointment := by decide +kernel
example : clock ⟨2010, 2, 12, by decide +kernel⟩ .nextDay = some (.dated .commencement ⟨2010, 2, 13, by decide +kernel⟩) ∧ readTiming .northernIrelandAct ⟨2010, 2, 12, by decide +kernel⟩ .commencement (.daysFromAssent 1) = .dated .commencement ⟨2010, 2, 13, by decide +kernel⟩ := by decide +kernel
private def groups4 : List Group := [
  ⟨.body 1 0, .byOrder, 1⟩,
  ⟨.body 2 0, .nextDay, 6⟩,
  ⟨.body 3 0, .byOrder, 4⟩,
  ⟨.body 4 0, .nextDay, 1⟩,
  ⟨.body 5 0, .nextDay, 3⟩,
  ⟨.body 6 0, .nextDay, 1⟩,
  ⟨.schedule 1 0 0, .byOrder, 62⟩,
  ⟨.schedule 2 0 0, .byOrder, 16⟩,
  ⟨.schedule 3 0 0, .byOrder, 1⟩]
example : partition 4 6 3 95 groups4 = true := by decide +kernel
-- nia/2010/5
example : clock ⟨2010, 3, 12, by decide +kernel⟩ .statutoryDefault = some (.dated .commencement ⟨2010, 3, 12, by decide +kernel⟩) ∧ readTiming .northernIrelandAct ⟨2010, 3, 12, by decide +kernel⟩ .commencement .statutoryDefault = .dated .commencement ⟨2010, 3, 12, by decide +kernel⟩ := by decide +kernel
private def groups5 : List Group := [
  ⟨.body 1 0, .statutoryDefault, 1⟩,
  ⟨.body 2 0, .statutoryDefault, 1⟩]
example : partition 5 2 0 2 groups5 = true := by decide +kernel
-- nia/2010/7
example : clock ⟨2010, 3, 26, by decide +kernel⟩ .byOrder = some (.delegatedAppointment) ∧ readTiming .northernIrelandAct ⟨2010, 3, 26, by decide +kernel⟩ .commencement .byAppointment = .delegatedAppointment := by decide +kernel
example : clock ⟨2010, 3, 26, by decide +kernel⟩ .nextDay = some (.dated .commencement ⟨2010, 3, 27, by decide +kernel⟩) ∧ readTiming .northernIrelandAct ⟨2010, 3, 26, by decide +kernel⟩ .commencement (.daysFromAssent 1) = .dated .commencement ⟨2010, 3, 27, by decide +kernel⟩ := by decide +kernel
example : clock ⟨2010, 3, 26, by decide +kernel⟩ .mixed = none := by decide +kernel
private def groups7 : List Group := [
  ⟨.body 1 0, .byOrder, 6⟩,
  ⟨.body 2 0, .byOrder, 12⟩,
  ⟨.body 3 0, .mixed, 1⟩,
  ⟨.body 3 1, .mixed, 1⟩,
  ⟨.body 3 2, .mixed, 8⟩,
  ⟨.body 3 3, .mixed, 1⟩,
  ⟨.body 3 4, .mixed, 1⟩,
  ⟨.body 3 5, .mixed, 3⟩,
  ⟨.body 3 6, .mixed, 3⟩,
  ⟨.body 3 7, .nextDay, 1⟩,
  ⟨.body 4 0, .byOrder, 6⟩,
  ⟨.body 5 0, .byOrder, 11⟩,
  ⟨.body 6 0, .byOrder, 13⟩,
  ⟨.body 7 0, .byOrder, 8⟩,
  ⟨.body 8 0, .byOrder, 1⟩,
  ⟨.body 9 0, .nextDay, 5⟩,
  ⟨.body 10 0, .nextDay, 20⟩,
  ⟨.body 11 0, .nextDay, 9⟩,
  ⟨.body 12 0, .nextDay, 6⟩,
  ⟨.body 13 0, .nextDay, 12⟩,
  ⟨.body 14 0, .nextDay, 4⟩,
  ⟨.body 15 0, .nextDay, 19⟩,
  ⟨.body 16 0, .nextDay, 9⟩,
  ⟨.body 17 0, .nextDay, 5⟩,
  ⟨.body 18 0, .nextDay, 3⟩,
  ⟨.body 19 0, .nextDay, 13⟩,
  ⟨.body 20 0, .nextDay, 3⟩,
  ⟨.body 21 0, .nextDay, 1⟩,
  ⟨.body 22 0, .nextDay, 15⟩,
  ⟨.body 23 0, .nextDay, 4⟩,
  ⟨.body 24 0, .nextDay, 6⟩,
  ⟨.body 25 0, .nextDay, 1⟩,
  ⟨.body 26 0, .nextDay, 6⟩,
  ⟨.body 27 0, .nextDay, 1⟩]
example : partition 7 27 0 218 groups7 = true := by decide +kernel
-- nia/2010/9
example : clock ⟨2010, 4, 13, by decide +kernel⟩ .byOrder = some (.delegatedAppointment) ∧ readTiming .northernIrelandAct ⟨2010, 4, 13, by decide +kernel⟩ .commencement .byAppointment = .delegatedAppointment := by decide +kernel
example : clock ⟨2010, 4, 13, by decide +kernel⟩ .statutoryDefault = some (.dated .commencement ⟨2010, 4, 13, by decide +kernel⟩) ∧ readTiming .northernIrelandAct ⟨2010, 4, 13, by decide +kernel⟩ .commencement .statutoryDefault = .dated .commencement ⟨2010, 4, 13, by decide +kernel⟩ := by decide +kernel
private def groups9 : List Group := [
  ⟨.body 1 0, .byOrder, 1⟩,
  ⟨.body 2 0, .byOrder, 1⟩,
  ⟨.body 3 0, .byOrder, 4⟩,
  ⟨.body 4 0, .byOrder, 7⟩,
  ⟨.body 5 0, .byOrder, 3⟩,
  ⟨.body 6 0, .byOrder, 1⟩,
  ⟨.body 7 0, .byOrder, 1⟩,
  ⟨.body 8 0, .byOrder, 1⟩,
  ⟨.body 9 0, .byOrder, 8⟩,
  ⟨.body 10 0, .byOrder, 1⟩,
  ⟨.body 11 0, .byOrder, 1⟩,
  ⟨.body 12 0, .byOrder, 1⟩,
  ⟨.body 13 0, .byOrder, 1⟩,
  ⟨.body 14 0, .byOrder, 1⟩,
  ⟨.body 15 0, .byOrder, 1⟩,
  ⟨.body 16 0, .byOrder, 1⟩,
  ⟨.body 17 0, .byOrder, 1⟩,
  ⟨.body 18 0, .statutoryDefault, 1⟩,
  ⟨.body 19 0, .statutoryDefault, 3⟩,
  ⟨.body 20 0, .statutoryDefault, 1⟩]
example : partition 9 20 0 40 groups9 = true := by decide +kernel
-- nia/2010/10
example : clock ⟨2010, 6, 28, by decide +kernel⟩ .byOrder = some (.delegatedAppointment) ∧ readTiming .northernIrelandAct ⟨2010, 6, 28, by decide +kernel⟩ .commencement .byAppointment = .delegatedAppointment := by decide +kernel
example : clock ⟨2010, 6, 28, by decide +kernel⟩ .statutoryDefault = some (.dated .commencement ⟨2010, 6, 28, by decide +kernel⟩) ∧ readTiming .northernIrelandAct ⟨2010, 6, 28, by decide +kernel⟩ .commencement .statutoryDefault = .dated .commencement ⟨2010, 6, 28, by decide +kernel⟩ := by decide +kernel
private def groups10 : List Group := [
  ⟨.body 1 0, .byOrder, 6⟩,
  ⟨.body 2 0, .byOrder, 14⟩,
  ⟨.body 3 0, .byOrder, 8⟩,
  ⟨.body 4 0, .byOrder, 3⟩,
  ⟨.body 5 0, .byOrder, 6⟩,
  ⟨.body 6 0, .byOrder, 18⟩,
  ⟨.body 7 0, .byOrder, 8⟩,
  ⟨.body 8 0, .byOrder, 8⟩,
  ⟨.body 9 0, .byOrder, 14⟩,
  ⟨.body 10 0, .byOrder, 16⟩,
  ⟨.body 11 0, .byOrder, 9⟩,
  ⟨.body 12 0, .byOrder, 14⟩,
  ⟨.body 13 0, .byOrder, 10⟩,
  ⟨.body 14 0, .byOrder, 3⟩,
  ⟨.body 15 0, .byOrder, 23⟩,
  ⟨.body 16 0, .byOrder, 6⟩,
  ⟨.body 17 0, .byOrder, 10⟩,
  ⟨.body 18 0, .byOrder, 12⟩,
  ⟨.body 19 0, .byOrder, 5⟩,
  ⟨.body 20 0, .byOrder, 9⟩,
  ⟨.body 21 0, .byOrder, 17⟩,
  ⟨.body 22 0, .byOrder, 7⟩,
  ⟨.body 23 0, .byOrder, 6⟩,
  ⟨.body 24 0, .byOrder, 16⟩,
  ⟨.body 25 0, .byOrder, 14⟩,
  ⟨.body 26 0, .byOrder, 7⟩,
  ⟨.body 27 0, .byOrder, 3⟩,
  ⟨.body 28 0, .byOrder, 3⟩,
  ⟨.body 29 0, .byOrder, 11⟩,
  ⟨.body 30 0, .byOrder, 1⟩,
  ⟨.body 31 0, .byOrder, 18⟩,
  ⟨.body 32 0, .byOrder, 15⟩,
  ⟨.body 33 0, .byOrder, 11⟩,
  ⟨.body 34 0, .byOrder, 5⟩,
  ⟨.body 35 0, .statutoryDefault, 4⟩,
  ⟨.body 36 0, .statutoryDefault, 1⟩,
  ⟨.body 37 0, .statutoryDefault, 8⟩,
  ⟨.body 38 0, .byOrder, 6⟩,
  ⟨.body 39 0, .statutoryDefault, 4⟩,
  ⟨.body 40 0, .statutoryDefault, 1⟩,
  ⟨.schedule 1 0 0, .byOrder, 40⟩,
  ⟨.schedule 2 0 0, .byOrder, 1⟩]
example : partition 10 40 2 401 groups10 = true := by decide +kernel
-- nia/2010/12
example : clock ⟨2010, 8, 2, by decide +kernel⟩ .nextDay = some (.dated .commencement ⟨2010, 8, 3, by decide +kernel⟩) ∧ readTiming .northernIrelandAct ⟨2010, 8, 2, by decide +kernel⟩ .commencement (.daysFromAssent 1) = .dated .commencement ⟨2010, 8, 3, by decide +kernel⟩ := by decide +kernel
example : clock ⟨2010, 8, 2, by decide +kernel⟩ .byOrder = some (.delegatedAppointment) ∧ readTiming .northernIrelandAct ⟨2010, 8, 2, by decide +kernel⟩ .commencement .byAppointment = .delegatedAppointment := by decide +kernel
private def groups12 : List Group := [
  ⟨.body 1 0, .nextDay, 3⟩,
  ⟨.body 2 0, .nextDay, 8⟩,
  ⟨.body 3 0, .byOrder, 1⟩,
  ⟨.body 4 0, .nextDay, 3⟩,
  ⟨.body 5 0, .nextDay, 5⟩,
  ⟨.body 6 0, .nextDay, 6⟩,
  ⟨.body 7 0, .nextDay, 3⟩,
  ⟨.body 8 0, .nextDay, 4⟩,
  ⟨.body 9 0, .nextDay, 1⟩,
  ⟨.schedule 1 0 0, .nextDay, 17⟩,
  ⟨.schedule 2 0 0, .nextDay, 1⟩]
example : partition 12 9 2 52 groups12 = true := by decide +kernel
-- nia/2010/13
example : clock ⟨2010, 8, 13, by decide +kernel⟩ .byOrder = some (.delegatedAppointment) ∧ readTiming .northernIrelandAct ⟨2010, 8, 13, by decide +kernel⟩ .commencement .byAppointment = .delegatedAppointment := by decide +kernel
example : clock ⟨2010, 8, 13, by decide +kernel⟩ .assent = some (.dated .commencement ⟨2010, 8, 13, by decide +kernel⟩) ∧ readTiming .northernIrelandAct ⟨2010, 8, 13, by decide +kernel⟩ .commencement (.daysFromAssent 0) = .dated .commencement ⟨2010, 8, 13, by decide +kernel⟩ := by decide +kernel
example : clock ⟨2010, 8, 13, by decide +kernel⟩ .mixed = none := by decide +kernel
private def groups13 : List Group := [
  ⟨.body 1 0, .assent, 6⟩,
  ⟨.body 2 0, .assent, 7⟩,
  ⟨.body 3 0, .assent, 10⟩,
  ⟨.body 4 0, .byOrder, 10⟩,
  ⟨.body 5 0, .byOrder, 8⟩,
  ⟨.body 6 0, .byOrder, 1⟩,
  ⟨.body 7 0, .byOrder, 21⟩,
  ⟨.body 8 0, .assent, 10⟩,
  ⟨.body 9 0, .byOrder, 13⟩,
  ⟨.body 10 0, .byOrder, 1⟩,
  ⟨.body 11 0, .byOrder, 7⟩,
  ⟨.body 12 0, .byOrder, 9⟩,
  ⟨.body 13 0, .byOrder, 6⟩,
  ⟨.body 14 0, .assent, 8⟩,
  ⟨.body 15 0, .byOrder, 8⟩,
  ⟨.body 16 0, .byOrder, 6⟩,
  ⟨.body 17 0, .byOrder, 1⟩,
  ⟨.body 18 0, .byOrder, 8⟩,
  ⟨.body 19 0, .assent, 5⟩,
  ⟨.body 20 0, .assent, 5⟩,
  ⟨.body 21 0, .byOrder, 1⟩,
  ⟨.body 22 0, .assent, 5⟩,
  ⟨.body 23 0, .assent, 3⟩,
  ⟨.body 24 0, .assent, 3⟩,
  ⟨.body 25 0, .byOrder, 3⟩,
  ⟨.body 26 0, .byOrder, 11⟩,
  ⟨.body 27 0, .assent, 5⟩,
  ⟨.body 28 0, .assent, 7⟩,
  ⟨.body 29 0, .assent, 10⟩,
  ⟨.body 30 0, .assent, 5⟩,
  ⟨.body 31 0, .byOrder, 4⟩,
  ⟨.body 32 0, .mixed, 1⟩,
  ⟨.body 32 1, .byOrder, 1⟩,
  ⟨.body 32 2, .byOrder, 1⟩,
  ⟨.body 32 3, .assent, 1⟩,
  ⟨.body 33 0, .assent, 6⟩,
  ⟨.body 34 0, .mixed, 1⟩,
  ⟨.body 34 1, .byOrder, 1⟩,
  ⟨.body 34 2, .assent, 5⟩,
  ⟨.body 34 3, .assent, 1⟩,
  ⟨.body 35 0, .assent, 1⟩,
  ⟨.body 36 0, .assent, 21⟩,
  ⟨.body 37 0, .assent, 1⟩,
  ⟨.schedule 1 0 0, .byOrder, 69⟩,
  ⟨.schedule 2 0 0, .byOrder, 10⟩,
  ⟨.schedule 3 0 0, .assent, 45⟩,
  ⟨.schedule 4 0 0, .mixed, 1⟩]
example : partition 13 37 4 373 groups13 = true := by decide +kernel
-- nia/2010/14
example : clock ⟨2010, 8, 13, by decide +kernel⟩ .byOrder = some (.delegatedAppointment) ∧ readTiming .northernIrelandAct ⟨2010, 8, 13, by decide +kernel⟩ .commencement .byAppointment = .delegatedAppointment := by decide +kernel
example : clock ⟨2010, 8, 13, by decide +kernel⟩ .mixed = none := by decide +kernel
example : clock ⟨2010, 8, 13, by decide +kernel⟩ .nextDay = some (.dated .commencement ⟨2010, 8, 14, by decide +kernel⟩) ∧ readTiming .northernIrelandAct ⟨2010, 8, 13, by decide +kernel⟩ .commencement (.daysFromAssent 1) = .dated .commencement ⟨2010, 8, 14, by decide +kernel⟩ := by decide +kernel
private def groups14 : List Group := [
  ⟨.body 1 0, .nextDay, 9⟩,
  ⟨.body 2 0, .nextDay, 14⟩,
  ⟨.body 3 0, .nextDay, 39⟩,
  ⟨.body 4 0, .nextDay, 1⟩,
  ⟨.body 5 0, .nextDay, 1⟩,
  ⟨.body 6 0, .byOrder, 4⟩,
  ⟨.body 7 0, .nextDay, 1⟩,
  ⟨.body 8 0, .mixed, 1⟩,
  ⟨.body 8 1, .mixed, 1⟩,
  ⟨.body 8 2, .mixed, 1⟩,
  ⟨.body 9 0, .nextDay, 7⟩,
  ⟨.body 10 0, .nextDay, 1⟩,
  ⟨.schedule 1 0 0, .byOrder, 1⟩,
  ⟨.schedule 2 0 0, .mixed, 1⟩,
  ⟨.schedule 2 1 0, .nextDay, 1⟩,
  ⟨.schedule 2 2 0, .nextDay, 1⟩,
  ⟨.schedule 2 3 0, .byOrder, 1⟩,
  ⟨.schedule 2 4 0, .byOrder, 1⟩,
  ⟨.schedule 2 5 0, .byOrder, 1⟩,
  ⟨.schedule 2 6 0, .mixed, 1⟩,
  ⟨.schedule 2 6 1, .byOrder, 1⟩,
  ⟨.schedule 2 6 2, .byOrder, 1⟩,
  ⟨.schedule 2 6 3, .nextDay, 1⟩,
  ⟨.schedule 2 6 4, .nextDay, 1⟩,
  ⟨.schedule 2 7 0, .nextDay, 3⟩,
  ⟨.schedule 3 0 0, .mixed, 1⟩]
example : partition 14 10 3 96 groups14 = true := by decide +kernel
-- nia/2010/15
example : clock ⟨2010, 12, 15, by decide +kernel⟩ .twoMonths = some (.dated .commencement ⟨2011, 2, 15, by decide +kernel⟩) ∧ readTiming .northernIrelandAct ⟨2010, 12, 15, by decide +kernel⟩ .commencement (.monthsFromAssent 2) = .dated .commencement ⟨2011, 2, 15, by decide +kernel⟩ := by decide +kernel
private def groups15 : List Group := [
  ⟨.body 1 0, .twoMonths, 3⟩,
  ⟨.body 2 0, .twoMonths, 1⟩,
  ⟨.body 3 0, .twoMonths, 5⟩,
  ⟨.body 4 0, .twoMonths, 8⟩,
  ⟨.body 5 0, .twoMonths, 22⟩,
  ⟨.body 6 0, .twoMonths, 6⟩,
  ⟨.body 7 0, .twoMonths, 5⟩,
  ⟨.body 8 0, .twoMonths, 3⟩,
  ⟨.body 9 0, .twoMonths, 6⟩,
  ⟨.schedule 1 0 0, .twoMonths, 21⟩]
example : partition 15 9 1 80 groups15 = true := by decide +kernel
-- nia/2010/16
example : clock ⟨2010, 12, 15, by decide +kernel⟩ .byOrder = some (.delegatedAppointment) ∧ readTiming .northernIrelandAct ⟨2010, 12, 15, by decide +kernel⟩ .commencement .byAppointment = .delegatedAppointment := by decide +kernel
example : clock ⟨2010, 12, 15, by decide +kernel⟩ .statutoryDefault = some (.dated .commencement ⟨2010, 12, 15, by decide +kernel⟩) ∧ readTiming .northernIrelandAct ⟨2010, 12, 15, by decide +kernel⟩ .commencement .statutoryDefault = .dated .commencement ⟨2010, 12, 15, by decide +kernel⟩ := by decide +kernel
private def groups16 : List Group := [
  ⟨.body 1 0, .byOrder, 3⟩,
  ⟨.body 2 0, .byOrder, 1⟩,
  ⟨.body 3 0, .byOrder, 1⟩,
  ⟨.body 4 0, .byOrder, 10⟩,
  ⟨.body 5 0, .statutoryDefault, 6⟩,
  ⟨.body 6 0, .byOrder, 1⟩,
  ⟨.body 7 0, .statutoryDefault, 3⟩,
  ⟨.body 8 0, .statutoryDefault, 1⟩,
  ⟨.body 9 0, .statutoryDefault, 1⟩,
  ⟨.schedule 1 0 0, .byOrder, 51⟩]
example : partition 16 9 1 78 groups16 = true := by decide +kernel
example : (groups1.map Group.count).sum + (groups2.map Group.count).sum + (groups3.map Group.count).sum + (groups4.map Group.count).sum + (groups5.map Group.count).sum + (groups7.map Group.count).sum + (groups9.map Group.count).sum + (groups10.map Group.count).sum + (groups12.map Group.count).sum + (groups13.map Group.count).sum + (groups14.map Group.count).sum + (groups15.map Group.count).sum + (groups16.map Group.count).sum = 2416 := by decide +kernel
example : ((groups1.filter (·.stated == .byOrder)).map Group.count).sum + ((groups2.filter (·.stated == .byOrder)).map Group.count).sum + ((groups3.filter (·.stated == .byOrder)).map Group.count).sum + ((groups4.filter (·.stated == .byOrder)).map Group.count).sum + ((groups5.filter (·.stated == .byOrder)).map Group.count).sum + ((groups7.filter (·.stated == .byOrder)).map Group.count).sum + ((groups9.filter (·.stated == .byOrder)).map Group.count).sum + ((groups10.filter (·.stated == .byOrder)).map Group.count).sum + ((groups12.filter (·.stated == .byOrder)).map Group.count).sum + ((groups13.filter (·.stated == .byOrder)).map Group.count).sum + ((groups14.filter (·.stated == .byOrder)).map Group.count).sum + ((groups15.filter (·.stated == .byOrder)).map Group.count).sum + ((groups16.filter (·.stated == .byOrder)).map Group.count).sum = 1762 := by decide +kernel
example : ((groups1.filter (·.stated == .statutoryDefault)).map Group.count).sum + ((groups2.filter (·.stated == .statutoryDefault)).map Group.count).sum + ((groups3.filter (·.stated == .statutoryDefault)).map Group.count).sum + ((groups4.filter (·.stated == .statutoryDefault)).map Group.count).sum + ((groups5.filter (·.stated == .statutoryDefault)).map Group.count).sum + ((groups7.filter (·.stated == .statutoryDefault)).map Group.count).sum + ((groups9.filter (·.stated == .statutoryDefault)).map Group.count).sum + ((groups10.filter (·.stated == .statutoryDefault)).map Group.count).sum + ((groups12.filter (·.stated == .statutoryDefault)).map Group.count).sum + ((groups13.filter (·.stated == .statutoryDefault)).map Group.count).sum + ((groups14.filter (·.stated == .statutoryDefault)).map Group.count).sum + ((groups15.filter (·.stated == .statutoryDefault)).map Group.count).sum + ((groups16.filter (·.stated == .statutoryDefault)).map Group.count).sum = 43 := by decide +kernel
example : ((groups1.filter (·.stated == .assent)).map Group.count).sum + ((groups2.filter (·.stated == .assent)).map Group.count).sum + ((groups3.filter (·.stated == .assent)).map Group.count).sum + ((groups4.filter (·.stated == .assent)).map Group.count).sum + ((groups5.filter (·.stated == .assent)).map Group.count).sum + ((groups7.filter (·.stated == .assent)).map Group.count).sum + ((groups9.filter (·.stated == .assent)).map Group.count).sum + ((groups10.filter (·.stated == .assent)).map Group.count).sum + ((groups12.filter (·.stated == .assent)).map Group.count).sum + ((groups13.filter (·.stated == .assent)).map Group.count).sum + ((groups14.filter (·.stated == .assent)).map Group.count).sum + ((groups15.filter (·.stated == .assent)).map Group.count).sum + ((groups16.filter (·.stated == .assent)).map Group.count).sum = 219 := by decide +kernel
example : ((groups1.filter (·.stated == .nextDay)).map Group.count).sum + ((groups2.filter (·.stated == .nextDay)).map Group.count).sum + ((groups3.filter (·.stated == .nextDay)).map Group.count).sum + ((groups4.filter (·.stated == .nextDay)).map Group.count).sum + ((groups5.filter (·.stated == .nextDay)).map Group.count).sum + ((groups7.filter (·.stated == .nextDay)).map Group.count).sum + ((groups9.filter (·.stated == .nextDay)).map Group.count).sum + ((groups10.filter (·.stated == .nextDay)).map Group.count).sum + ((groups12.filter (·.stated == .nextDay)).map Group.count).sum + ((groups13.filter (·.stated == .nextDay)).map Group.count).sum + ((groups14.filter (·.stated == .nextDay)).map Group.count).sum + ((groups15.filter (·.stated == .nextDay)).map Group.count).sum + ((groups16.filter (·.stated == .nextDay)).map Group.count).sum = 285 := by decide +kernel
example : ((groups1.filter (·.stated == .mixed)).map Group.count).sum + ((groups2.filter (·.stated == .mixed)).map Group.count).sum + ((groups3.filter (·.stated == .mixed)).map Group.count).sum + ((groups4.filter (·.stated == .mixed)).map Group.count).sum + ((groups5.filter (·.stated == .mixed)).map Group.count).sum + ((groups7.filter (·.stated == .mixed)).map Group.count).sum + ((groups9.filter (·.stated == .mixed)).map Group.count).sum + ((groups10.filter (·.stated == .mixed)).map Group.count).sum + ((groups12.filter (·.stated == .mixed)).map Group.count).sum + ((groups13.filter (·.stated == .mixed)).map Group.count).sum + ((groups14.filter (·.stated == .mixed)).map Group.count).sum + ((groups15.filter (·.stated == .mixed)).map Group.count).sum + ((groups16.filter (·.stated == .mixed)).map Group.count).sum = 27 := by decide +kernel
example : ((groups1.filter (·.stated == .twoMonths)).map Group.count).sum + ((groups2.filter (·.stated == .twoMonths)).map Group.count).sum + ((groups3.filter (·.stated == .twoMonths)).map Group.count).sum + ((groups4.filter (·.stated == .twoMonths)).map Group.count).sum + ((groups5.filter (·.stated == .twoMonths)).map Group.count).sum + ((groups7.filter (·.stated == .twoMonths)).map Group.count).sum + ((groups9.filter (·.stated == .twoMonths)).map Group.count).sum + ((groups10.filter (·.stated == .twoMonths)).map Group.count).sum + ((groups12.filter (·.stated == .twoMonths)).map Group.count).sum + ((groups13.filter (·.stated == .twoMonths)).map Group.count).sum + ((groups14.filter (·.stated == .twoMonths)).map Group.count).sum + ((groups15.filter (·.stated == .twoMonths)).map Group.count).sum + ((groups16.filter (·.stated == .twoMonths)).map Group.count).sum = 80 := by decide +kernel
example : certification true = .nextDay ∧ certification false = .byOrder := by decide +kernel
example : affirmative .established .established = .established ∧ affirmative .established .ruledOut = .ruledOut := by decide +kernel
example : affirmative .unverified .established = .unverified ∧ affirmative .ruledOut .established = .ruledOut := by decide +kernel
example : jointExercise .established .established .ruledOut = .ruledOut := by decide +kernel
example : jointExercise .established .established .established = .established := by decide +kernel
example : roadsLink 2 1 0 = .nextDay := by decide +kernel
example : roadsLink 2 2 0 = .nextDay := by decide +kernel
example : roadsLink 2 3 0 = .byOrder := by decide +kernel
example : roadsLink 2 4 0 = .byOrder := by decide +kernel
example : roadsLink 2 5 0 = .nextDay := by decide +kernel
example : roadsLink 2 6 0 = .nextDay := by decide +kernel
example : roadsLink 2 7 0 = .nextDay := by decide +kernel
example : roadsLink 2 8 0 = .nextDay := by decide +kernel
example : roadsLink 2 9 0 = .nextDay := by decide +kernel
example : roadsLink 2 10 0 = .byOrder := by decide +kernel
example : roadsLink 1 0 0 = .mixed := by decide +kernel
example : roadsLink 1 1 0 = .nextDay := by decide +kernel
example : roadsLink 1 2 0 = .nextDay := by decide +kernel
example : roadsLink 1 3 0 = .byOrder := by decide +kernel
example : roadsLink 1 4 0 = .byOrder := by decide +kernel
example : roadsLink 1 5 0 = .byOrder := by decide +kernel
example : roadsLink 1 6 0 = .mixed := by decide +kernel
example : roadsLink 1 6 1 = .byOrder := by decide +kernel
example : roadsLink 1 6 2 = .byOrder := by decide +kernel
example : roadsLink 1 6 3 = .nextDay := by decide +kernel
example : roadsLink 1 6 4 = .nextDay := by decide +kernel
example : roadsLink 1 7 0 = .nextDay := by decide +kernel
example : welfareAssent = ⟨2010, 8, 13, by decide +kernel⟩ ∧ relevantDate = ⟨2010, 8, 14, by decide +kernel⟩ := by decide +kernel
example : welfareEntry 1 0 = .assent ∧ welfareEffect 1 0 = some relevantDate := by decide +kernel
example : welfareEntry 2 0 = .assent ∧ welfareEffect 2 0 = some relevantDate := by decide +kernel
example : welfareEntry 3 0 = .assent ∧ welfareEffect 3 0 = some relevantDate := by decide +kernel
example : welfareEntry 4 88 = .byOrder ∧ welfareEffect 4 88 = none := by decide +kernel
example : welfareEntry 4 89 = .byOrder ∧ welfareEffect 4 89 = none := by decide +kernel
example : welfareEntry 4 90 = .assent ∧ welfareEffect 4 90 = some relevantDate := by decide +kernel
example : welfareEntry 4 91 = .byOrder ∧ welfareEffect 4 91 = none := by decide +kernel
example : welfareEntry 4 92 = .byOrder ∧ welfareEffect 4 92 = none := by decide +kernel
example : welfareEntry 5 0 = .assent ∧ welfareEffect 5 0 = some relevantDate := by decide +kernel
example : welfareEntry 6 0 = .assent ∧ welfareEffect 6 0 = some relevantDate := by decide +kernel
example : welfareEntry 7 0 = .byOrder ∧ welfareEffect 7 0 = none := by decide +kernel
example : welfareEntry 8 7 = .assent ∧ welfareEffect 8 7 = some relevantDate := by decide +kernel
example : welfareEntry 8 10 = .byOrder ∧ welfareEffect 8 10 = none := by decide +kernel
example : welfareEntry 9 0 = .assent ∧ welfareEffect 9 0 = some relevantDate := by decide +kernel
example : welfareEntry 10 0 = .assent ∧ welfareEffect 10 0 = some relevantDate := by decide +kernel
example : welfareEntry 11 0 = .assent ∧ welfareEffect 11 0 = some relevantDate := by decide +kernel
example : welfareEntry 12 0 = .assent ∧ welfareEffect 12 0 = some relevantDate := by decide +kernel
example : welfareEntry 13 0 = .assent ∧ welfareEffect 13 0 = some relevantDate := by decide +kernel
example : welfareEntry 14 0 = .byOrder ∧ welfareEffect 14 0 = none := by decide +kernel
example : welfareEntry 15 0 = .byOrder ∧ welfareEffect 15 0 = none := by decide +kernel
example : welfareEntry 16 0 = .byOrder ∧ welfareEffect 16 0 = none := by decide +kernel
example : welfareEntry 4 0 = .mixed ∧ welfareEntry 8 0 = .mixed := by decide +kernel
example : maternitySaving welfareAssent relevantDate ∧ ¬ maternitySaving relevantDate relevantDate := by decide +kernel
example : ¬ maternitySaving welfareAssent welfareAssent := by decide +kernel
example : carerSaving relevantDate .established .established (some carerCutoff) = .established := by decide +kernel
example : carerSaving relevantDate .established .established (some relevantDate) = .ruledOut := by decide +kernel
example : carerSaving relevantDate .established .established none = .unverified := by decide +kernel
example : carerSaving carerCutoff .established .established none = .ruledOut := by decide +kernel
example : carerSaving relevantDate .ruledOut .established none = .ruledOut := by decide +kernel
example : preservedBy34 .unverified = .unverified := by decide +kernel
private def begins : Std.Time.PlainDate := ⟨2011, 2, 15, by decide +kernel⟩
example : paymentExcluded begins (begins.addDays (-1)) none := by decide +kernel
example : paymentExcluded begins begins (some (begins.addDays (-1))) := by decide +kernel
example : ¬ paymentExcluded begins begins (some begins) ∧ ¬ paymentExcluded begins begins none := by decide +kernel
