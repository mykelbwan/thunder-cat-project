import type { WebApp } from "@twa-dev/sdk";

// See https://svelte.dev/docs/kit/types#app.d.ts
// for information about these interfaces
declare global {
  namespace App {
    // interface Error {}
    // interface Locals {}
    // interface PageData {}
    // interface PageState {}
    // interface Platform {}
  }

  interface Window {
    Telegram?: {
      WebApp?: WebApp;
    };
  }

  // interface TelegramWebApp {
  //   initData?: string;
  //   initDataUnsafe?: { user?: any };
  //   ready?: () => void;
  //   expand?: () => void;
  // }

  // interface Window {
  //   Telegram?: {
  //     WebApp?: TelegramWebApp;
  //   };
  // }
}

export {};
