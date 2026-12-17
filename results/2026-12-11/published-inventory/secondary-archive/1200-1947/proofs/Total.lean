import UKLaw.Interpretation.PublishedInventory

private def bounds : List (String × String) := [("nisro/1922/1", "nisro/1924/112"), ("nisro/1924/113", "nisro/1925/27"), ("nisro/1925/28", "nisro/1927/102"), ("nisro/1927/105", "nisro/1928/28"), ("nisro/1928/31", "nisro/1930/104"), ("nisro/1930/105", "nisro/1931/13"), ("nisro/1931/130", "nisro/1932/57"), ("nisro/1932/58", "nisro/1934/112"), ("nisro/1934/114", "nisro/1935/148"), ("nisro/1935/15", "nisro/1936/156"), ("nisro/1936/157", "nisro/1937/16"), ("nisro/1937/17", "nisro/1938/41"), ("nisro/1938/42", "nisro/1939/3"), ("nisro/1939/33", "nisro/1940/45"), ("nisro/1940/46", "nisro/1941/197"), ("nisro/1941/198", "nisro/1942/169"), ("nisro/1942/17", "nisro/1943/120"), ("nisro/1943/121", "nisro/1944/42"), ("nisro/1944/43", "nisro/1945/60"), ("nisro/1945/61", "nisro/1946/200"), ("nisro/1946/201", "nisro/1947/139"), ("nisro/1947/14", "nisro/1947/81"), ("nisro/1947/82", "uksro/1930/1125"), ("uksro/1930/216", "uksro/1945/1099"), ("uksro/1945/1117", "uksro/1947/805")]

theorem registrationsByBatch :
    ([128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 128, 68] : List Nat).sum = 3140 ∧
    ((bounds.zip (bounds.drop 1)).all fun (a, b) => compare a.2 b.1 == .lt) = true := by decide +kernel
