import i18n from 'i18next';
import { initReactI18next } from 'react-i18next';
import LanguageDetector from 'i18next-browser-languagedetector';

import { DEFAULT_LOCALE, localeResources } from './registry';

// The registered locale list lives in `registry.ts` so the runtime and the
// parity tests read the same source of truth.
i18n
  .use(LanguageDetector)
  .use(initReactI18next)
  .init({
    resources: localeResources,
    fallbackLng: DEFAULT_LOCALE,
    interpolation: { escapeValue: false },
  });

export default i18n;
