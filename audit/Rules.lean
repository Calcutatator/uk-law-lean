-- Input inventories are dated records of published XML.
-- These checks concern the extracted evidence.

def missingTargets (inventory citations : List String) : List String :=
  citations.filter fun target => !(inventory.contains target)

def omittedTargets (omissions citations : List String) : List String :=
  citations.filter omissions.contains

def nestedUnder (parent child : String) : Bool :=
  let bytes := parent.toUTF8.data.toList ++ [('/'.toNat.toUInt8)]
  child.toUTF8.data.toList.take bytes.length == bytes

def citationsUnderOmissions (omissions citations : List String) : List String :=
  citations.filter fun target =>
    omissions.any fun parent => parent == target || nestedUnder parent target

def readThrough (references : List String) (old replacement : String) : List String :=
  references.map fun target => if target == old then replacement else target

def differs (published corrected : String) : Bool :=
  published != corrected
