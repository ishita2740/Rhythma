import { describe, expect, it } from 'vitest';

import en from './locales/en.json';
import { DEFAULT_LOCALE, REGISTERED_LOCALES, localeResources } from './registry';

// A missing key does not throw — i18next falls back to the key itself, so
// the user sees a raw string like "home.flow" in the middle of the UI. That
// is invisible to tsc, to the linter, and to a build. It is only catchable
// by comparing the locale files, which is what this file does.
//
// The list of locales checked here is derived from `registry.ts`, the same
// object `i18n/index.ts` registers. Registering a locale therefore enrols it
// in every parity check automatically — adding a language to the app can no
// longer silently leave it untested.

type Json = Record<string, unknown>;

const EN = en as Json;
const EN_KEYS = flatten(EN);

// Every registered locale other than the English reference carries a
// translation and is held to strict parity with it.
const TRANSLATED_LOCALES = REGISTERED_LOCALES.filter(
  (code) => code !== DEFAULT_LOCALE,
);

const LOCALES = Object.fromEntries(
  TRANSLATED_LOCALES.map((code) => [code, localeResources[code].translation as Json]),
) as Record<string, Json>;

// Keys whose value is intentionally the same string in every locale — a brand
// name, an initialism, or a pure interpolation template with no prose to
// translate. A value matching English is only a placeholder if it is NOT one
// of these, so both the general and the strict placeholder guards share this
// list to stay in agreement.
const SHARED_WITH_ENGLISH = new Set([
  'meta.appName', // "Rhythma" — brand name
  'meta.home.title', // "Rhythma" — brand name
  'providerDashboard.mhs', // "MHS" — initialism
  'providerDashboard.cvi', // "CVI" — initialism
  'privacy.willDelete', // "{{count}} × {{label}}" — pure template
  'settings.english', // "English" — the language's own endonym, left in Latin
]);

function flatten(value: Json, prefix = ''): string[] {
  return Object.entries(value).flatMap(([key, inner]) => {
    const path = prefix ? `${prefix}.${key}` : key;
    return inner && typeof inner === 'object' && !Array.isArray(inner)
      ? flatten(inner as Json, path)
      : [path];
  });
}

function valueAt(source: Json, path: string): unknown {
  return path.split('.').reduce<unknown>(
    (node, part) =>
      node && typeof node === 'object' ? (node as Json)[part] : undefined,
    source,
  );
}

describe('locale coverage', () => {
  it('every locale file on disk is registered, and every registered locale has a file', () => {
    // Files and runtime registration must be the same set: a locale file
    // that is never registered would ship nowhere, and a registration that
    // points at a missing file would break at import time. Deriving both
    // from `registry.ts` keeps the tests and the app aligned.
    const files = Object.keys(import.meta.glob('./locales/*.json'))
      .map((path) => path.split('/').pop()!.replace(/\.json$/, ''))
      .sort();

    expect(files).toEqual([...REGISTERED_LOCALES].sort());
  });

  it('English is the reference and is not empty', () => {
    expect(EN_KEYS.length).toBeGreaterThan(20);
  });

  it.each(TRANSLATED_LOCALES)('%s defines every key English defines', (code) => {
    const locale = LOCALES[code];
    const missing = EN_KEYS.filter((key) => valueAt(locale, key) === undefined);
    expect(missing, `${code} is missing: ${missing.join(', ')}`).toEqual([]);
  });

  it.each(TRANSLATED_LOCALES)('%s defines no keys English does not', (code) => {
    // An extra key is dead weight at best, and usually a typo of a real
    // one — which reads as "translated" while never being rendered.
    const locale = LOCALES[code];
    const extra = flatten(locale).filter((key) => !EN_KEYS.includes(key));
    expect(extra, `${code} has unexpected keys: ${extra.join(', ')}`).toEqual([]);
  });

  it.each(TRANSLATED_LOCALES)('%s has no empty translations', (code) => {
    const locale = LOCALES[code];
    const empty = flatten(locale).filter((key) => {
      const value = valueAt(locale, key);
      return typeof value === 'string' && value.trim() === '';
    });
    expect(empty, `${code} has empty values: ${empty.join(', ')}`).toEqual([]);
  });

  it.each(TRANSLATED_LOCALES)('%s has no TODO markers left in copy', (code) => {
    const locale = LOCALES[code];
    const unfinished = flatten(locale).filter((key) => {
      const value = valueAt(locale, key);
      return typeof value === 'string' && /\b(TODO|FIXME|XXX|TRANSLATE)\b/i.test(value);
    });
    expect(unfinished, `${code} has unfinished copy: ${unfinished.join(', ')}`).toEqual([]);
  });

  it.each(TRANSLATED_LOCALES)('%s has no English placeholder strings', (code) => {
    const locale = LOCALES[code];

    const placeholders = flatten(locale).filter((key) => {
      const enValue = valueAt(EN, key);
      const locValue = valueAt(locale, key);

      if (SHARED_WITH_ENGLISH.has(key) || typeof locValue !== 'string' || locValue !== enValue) {
        return false;
      }

      // We consider it an English placeholder if it matches English exactly
      // and contains English words (excluding short units like "4h").
      return /[a-z]{3,}/i.test(locValue);
    });

    expect(placeholders, `${code} has English placeholder strings: ${placeholders.join(', ')}`).toEqual([]);
  });

  // The original bug (issue #299) was not a *missing* key — the parity test
  // above already catches those — but a *present* key whose value was still the
  // untranslated English string. A locale that claims to be complete must not
  // ship a single value byte-identical to English, other than the handful of
  // brand names / initialisms / pure templates in SHARED_WITH_ENGLISH. This is
  // stricter than the heuristic guard above (no `[a-z]{3,}` escape hatch), so a
  // reintroduced placeholder in a finished locale fails the build rather than
  // silently passing because its filler happened to dodge a regex.
  it.each(TRANSLATED_LOCALES)(
    '%s ships no value left identical to English',
    (code) => {
      const locale = LOCALES[code];
      const untranslated = flatten(locale).filter((key) => {
        if (SHARED_WITH_ENGLISH.has(key)) return false;
        const enValue = valueAt(EN, key);
        const locValue = valueAt(locale, key);
        return (
          typeof locValue === 'string' &&
          typeof enValue === 'string' &&
          locValue === enValue
        );
      });
      expect(
        untranslated,
        `${code} still carries untranslated English at: ${untranslated.join(', ')}. ` +
          `A complete locale must translate every key (or add it to ` +
          `SHARED_WITH_ENGLISH if it is a brand name / initialism / pure template).`,
      ).toEqual([]);
    },
  );
});

describe('interpolation placeholders', () => {
  it.each(TRANSLATED_LOCALES)(
    '%s keeps the same {{placeholders}} as English',
    (code) => {
      // A dropped placeholder renders a sentence with a hole in it; an
      // invented one renders the literal "{{count}}" to the user.
      const locale = LOCALES[code];
      const mismatched: string[] = [];

      for (const key of EN_KEYS) {
        const source = valueAt(EN, key);
        const translated = valueAt(locale, key);
        if (typeof source !== 'string' || typeof translated !== 'string') continue;

        const placeholders = (text: string) =>
          [...text.matchAll(/\{\{(\w+)\}\}/g)].map((match) => match[1]).sort();

        if (placeholders(source).join() !== placeholders(translated).join()) {
          mismatched.push(key);
        }
      }

      expect(mismatched, `${code} placeholder mismatch: ${mismatched.join(', ')}`).toEqual(
        [],
      );
    },
  );
});

describe('i18n registration', () => {
  it('registers every locale from the registry and nothing else', async () => {
    const i18n = (await import('./index')).default;
    const registered = Object.keys(i18n.options.resources ?? {});
    expect([...registered].sort()).toEqual([...REGISTERED_LOCALES].sort());
  });

  it('falls back to English', async () => {
    const i18n = (await import('./index')).default;
    expect(i18n.options.fallbackLng).toContain(DEFAULT_LOCALE);
  });
});
