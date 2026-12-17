namespace UKLaw.Interpretation.HistoricalRuleTables

structure Entry where
  number : String
  title : String
  italic : Bool
  notes : List String
deriving DecidableEq, Repr

inductive EditorialReading where
  | spent | expired | revocationRecorded | local
  | italicWithoutClassifiedEnding | noClassifiedEnding | unmatchedNumber | yearMissing
deriving DecidableEq, Repr

private def space (char : Char) : Bool :=
  char == ' ' || char == '\t' || char == '\n' || char == '\r'

private def trim (text : List Char) : List Char :=
  ((text.dropWhile space).reverse.dropWhile space).reverse

private def normalizeNote (note : String) : List Char :=
  let text := match trim note.toList with
    | '-' :: body => trim body
    | body => body
  text.map Char.toLower

/-- Read the publisher's annotation. A revocation label records an editorial
    observation whose scope, operative date and savings require the legal source. -/
def annotate (entry : Entry) : EditorialReading :=
  let notes := entry.notes.map normalizeNote
  if notes.contains "spent".toList then .spent
  else if notes.contains "expired".toList then .expired
  else if notes.any (fun note => note == "rev.".toList || note.take 5 == "rev. ".toList) then
    .revocationRecorded
  else if entry.title.toList.map Char.toLower == "local".toList then .local
  else if entry.italic then .italicWithoutClassifiedEnding
  else .noClassifiedEnding

def observe (rows : Option (List Entry)) (number : String) : EditorialReading :=
  match rows with
  | none => .yearMissing
  | some rows =>
    match rows.find? (·.number == number) with
    | none => .unmatchedNumber
    | some row => annotate row

def readings (rows : Option (List Entry)) (numbers : List String) : List EditorialReading :=
  numbers.map (observe rows)

def strictlyIncreasing (numbers : List String) : Bool :=
  (numbers.zip numbers.tail).all fun (a, b) => compare a b == .lt

private def seekNumber (number : String) : List Entry → EditorialReading × List Entry
  | [] => (.unmatchedNumber, [])
  | entry :: rest =>
    match compare entry.number number with
    | .lt => seekNumber number rest
    | .eq => (annotate entry, rest)
    | .gt => (.unmatchedNumber, entry :: rest)

private def mergeReadings (entries : List Entry) : List String → List EditorialReading
  | [] => []
  | number :: remaining =>
    let (reading, rest) := seekNumber number entries
    reading :: mergeReadings rest remaining

/-- In both inputs the rule numbers must be in strictly increasing order. -/
def orderedReadings (rows : Option (List Entry)) (numbers : List String) : List EditorialReading :=
  match rows with
  | none => numbers.map fun _ => .yearMissing
  | some entries => mergeReadings entries numbers

theorem omittedTableDoesNotReadAsUnmatchedNumber (number : String) :
    observe none number = .yearMissing := rfl

theorem provisionSpecificNoteIsNotAnItemRevocation :
    annotate ⟨"9", "Kiers Special Regs", false, ["Regs. 17-20 rev. - 1993 No. 37"]⟩ =
      .noClassifiedEnding := by decide +kernel

end UKLaw.Interpretation.HistoricalRuleTables
