/**
 * The site language outside React (toasts from hooks and helpers).
 * LanguageProvider stores the current language under this key.
 */
export function currentLang(): "zh" | "en" {
  try {
    const v = window.localStorage.getItem("dreamplanner.lang");
    if (v === "zh" || v === "en") return v;
  } catch {
    // Storage unavailable; fall back to Chinese.
  }
  return "zh";
}

/** Pick the Chinese or English text for the current site language. */
export const tr = (zh: string, en: string) => (currentLang() === "zh" ? zh : en);
