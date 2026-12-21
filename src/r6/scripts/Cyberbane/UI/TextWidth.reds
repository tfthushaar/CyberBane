// Cyberbane - How long a text is, in any language
//
// StrLen counts bytes and StrLeft cuts at one. Right for English, where a letter is one byte; a Cyrillic letter is two
// and a Chinese one three, so a translated line was shortened to a third of its column, sometimes through the middle of
// a letter, which draws as nothing. Whatever is measured or cut to fit a box asks here instead.

// How many columns a text takes: one a letter, two for a Chinese, Japanese or Korean one, which fills its whole square.
// Never more than its bytes, so a check of "does it fit" by StrLen first is always safe, and cheaper.
public func CBTextWidth(text: String) -> Int32 {
  let bytes = StrLen(text);
  let letters = UTF8StrLen(text);
  if letters <= 0 || letters >= bytes {
    return bytes;   // plain letters all the way through
  }
  // Which script, off a few letters spread through it, not every one: this is asked for each line of a page.
  let looks = Min(letters, 8);
  let two = 0;
  let three = 0;
  let i = 0;
  while i < looks {
    let size = StrLen(UTF8StrMid(text, (i * letters) / looks, 1));
    if size == 2 { two += 1; }
    if size > 2 { three += 1; }
    i += 1;
  }
  return three > two ? letters + (bytes - letters) / 2 : letters;
}

// The start of a text that fits in so many columns, whole letters only.
public func CBTextCut(text: String, columns: Int32) -> String {
  if columns <= 0 {
    return "";
  }
  if StrLen(text) <= columns {
    return text;
  }
  let letters = UTF8StrLen(text);
  if letters >= StrLen(text) {
    return StrLeft(text, columns);
  }
  let width = CBTextWidth(text);
  return width <= columns ? text : UTF8StrLeft(text, Max(1, (letters * columns) / width));
}
