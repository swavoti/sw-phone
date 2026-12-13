const KEYS = ["abc", "def", "ghi", "jkl", "mno", "pqrs", "tuv", "wxyz"];
/** The Russian letters on each key, as AOSP's dialer has them; the Russian page shows them on the keys. */
export const CYRILLIC: Record<string, string> = { "2": "АБВГ", "3": "ДЕЁЖЗ", "4": "ИЙКЛ", "5": "МНОП", "6": "РСТУ", "7": "ФХЦЧ", "8": "ШЩЪЫ", "9": "ЬЭЮЯ" };
const CYR = Object.entries(CYRILLIC).map(([d, l]) => [d, l.toLowerCase()]);
/** The Arabic letters on each key, as ETSI ES 202 130 (Table 65) and the app's T9 have them; the Arabic page shows them on the keys. */
export const ARABIC: Record<string, string> = { "2": "ب ت ث", "3": "ا ء", "4": "س ش ص ض", "5": "د ذ ر ز", "6": "ج ح خ", "7": "ن ه و ي", "8": "ف ق ك ل م", "9": "ط ظ ع غ" };
// Every letter a name can hold: ة with ت, and the alef and hamza forms (ى included) with ا.
const ARA = Object.entries({ ...ARABIC, "2": "بتثة", "3": "اأإآءؤئى" }).map(([d, l]) => [d, l.replace(/ /g, "")]);
// Harakat, the dagger alif and the tatweel carry no key.
const SKIP = /[\u0640\u064B-\u065F\u0670]/;

// Accents fold onto their base letter (é → e, ß → s, ı → i), and Cyrillic and Arabic are always searched, like the app's T9.
const digit = (ch: string) => {
  const c = ch.normalize("NFD").replace(/[̀-ͯ]/g, "").replace("ß", "s").replace("ı", "i");
  const i = KEYS.findIndex((k) => k.includes(c));
  if (i >= 0) return `${i + 2}`;
  return [...CYR, ...ARA].find(([, l]) => l.includes(ch))?.[0] ?? " ";
};

/**
 * Where typed keypad digits match a name, T9-style: at the start of any word ("32" finds "Daniel" and
 * "Emma Clarke" is found by "25"). Returns the matched letters' [start, end), or null.
 * The page's keypad demo only; the app's own search is lib/features/keypad/t9.dart.
 */
export function t9Match(name: string, digits: string): [number, number] | null {
  if (!digits) return null;
  // One code per UTF-16 unit of the name, minus Arabic marks; at[] maps it back, so the range slices the name itself.
  const at: number[] = [];
  let code = "";
  name.toLowerCase().split("").forEach((ch, i) => {
    if (SKIP.test(ch)) return;
    at.push(i);
    code += digit(ch);
  });
  for (let i = 0; i < code.length; i++) {
    if ((i === 0 || code[i - 1] === " ") && code.startsWith(digits, i)) return [at[i], at[i + digits.length - 1] + 1];
  }
  return null;
}
