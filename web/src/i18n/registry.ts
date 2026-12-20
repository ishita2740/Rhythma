import en from './locales/en.json';
import gu from './locales/gu.json';
import hi from './locales/hi.json';
import kn from './locales/kn.json';
import ml from './locales/ml.json';
import mr from './locales/mr.json';
import ta from './locales/ta.json';
import te from './locales/te.json';
import bn from './locales/bn.json';
import as from './locales/as.json';
import ks from './locales/ks.json';
import mai from './locales/mai.json';
import ne from './locales/ne.json';
import or from './locales/or.json';
import sat from './locales/sat.json';
import sd from './locales/sd.json';
import ur from './locales/ur.json';

/**
 * Single source of truth for which locales the web app ships.
 *
 * `i18n/index.ts` registers exactly these resources, and the locale parity
 * tests read the same object, so adding a locale here enrols it in both the
 * runtime and the checks — there is no second list to keep in sync.
 *
 * Matches the Flutter app's supported locales.
 */
export const DEFAULT_LOCALE = 'en';

export const localeResources = {
  en: { translation: en },
  gu: { translation: gu },
  hi: { translation: hi },
  kn: { translation: kn },
  ml: { translation: ml },
  mr: { translation: mr },
  ta: { translation: ta },
  te: { translation: te },
  bn: { translation: bn },
  as: { translation: as },
  ks: { translation: ks },
  mai: { translation: mai },
  ne: { translation: ne },
  or: { translation: or },
  sat: { translation: sat },
  sd: { translation: sd },
  ur: { translation: ur },
} as const;

export type LocaleCode = keyof typeof localeResources;

/** Every locale the web app registers, English included. */
export const REGISTERED_LOCALES = Object.keys(localeResources) as LocaleCode[];
