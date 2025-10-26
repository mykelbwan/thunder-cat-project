<script lang="ts">
  import Vector from "../public/Vector.svg";
  import currency from "../public/currency.png";
  import fire from "../public/Clip path group.svg";
  import Nav from "../components/Nav.svelte";
  import { onMount, tick } from "svelte";
  import { env } from "$env/dynamic/public";

  interface GameStats {
    user_id: number;
    display_name: string;
    xp: number;
    level: number;
    taps: number;
    max_taps_per_day: number;
    tap_reset_date: number;
    last_tap: number;
  }

  const BASE_URL = `${env.PUBLIC_API_BASE_URL}/api/game`;
  let stats: GameStats;
  let coolDownMs = 100;
  let showTapTimeout = 400; //400ms of show tap interval
  let lastTapTime = Number(getLocal("last_tap", "0"));
  let refillInterval: ReturnType<typeof setInterval> | null = null;
  let showTap = false;
  let countdown = "";

  function nextRefill() {
    if (!stats?.tap_reset_date) return;
    if (refillInterval) clearInterval(refillInterval);

    refillInterval = setInterval(() => {
      const now = Date.now();
      const resetTime = new Date(String(stats.tap_reset_date)).getTime();
      const diff = resetTime - now;

      if (isNaN(diff) || diff <= 0) {
        countdown = "00:00:00";
        clearInterval(refillInterval!);
        refillInterval = null;
        return;
      }

      const hours = Math.floor(diff / 1000 / 60 / 60);
      const minutes = Math.floor((diff / 1000 / 60) % 60);
      const seconds = Math.floor((diff / 1000) % 60);

      countdown = `${pad(hours)}:${pad(minutes)}:${pad(seconds)}`;
    }, 1000);
  }

  function pad(n: number) {
    return n.toString().padStart(2, "0");
  }

  $: if (stats?.taps >= stats?.max_taps_per_day && stats?.tap_reset_date) {
    nextRefill();
  }

  onMount(async () => {
    let tg = window.Telegram?.WebApp;
    //  Wait until Telegram SDK is ready
    if (tg) {
      await tick();
      tg.ready();
      tg.expand();
    }

    const initData = getInitData();

    if (!initData) {
      // alert("This app must be opened in Telegram");
      return;
    }

    try {
      stats = await gameStats();
    } catch (e) {
      console.error("Error earn page", e);
    }
  });

  function getInitData(): string | null {
    const tg = window.Telegram?.WebApp;
    if (tg && tg.initData && tg.initData.length > 0) {
      return tg.initData;
    }
    const urlParams = new URLSearchParams(window.location.search);
    return urlParams.get("init_data") || null;
  }

  function getLocal<T = string>(key: string, fallback?: T): T {
    if (typeof window === "undefined") return fallback as T;
    return (localStorage.getItem(key) as T) || fallback!;
  }

  function setLocal(key: string, value: string) {
    if (typeof window === "undefined") return;
    localStorage.setItem(key, value);
  }

  async function handleTap() {
    const tg = window.Telegram?.WebApp;

    if (!tg) return;

    const initData = getInitData();
    const user = tg?.initDataUnsafe?.user;

    if (!user) return;
    if (stats?.taps >= stats?.max_taps_per_day) return;

    const now = Date.now();
    const resetTime = new Date(stats?.tap_reset_date).getTime();

    if (!isNaN(resetTime) && now > resetTime) {
      if (typeof window !== "undefined") {
        localStorage.removeItem("last_tap");
      }
    }

    const lastTap = stats?.last_tap || lastTapTime;
    const elapse = now - lastTap;

    if (elapse < coolDownMs) return;

    lastTapTime = now;
    setLocal("last_tap", String(now));

    showTap = true;
    setTimeout(() => (showTap = false), showTapTimeout);

    const displayName = user?.username || user?.first_name;
    const res = await fetch(`${BASE_URL}/tap`, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        "X-Telegram-Init-Data": initData || "",
      },
      body: JSON.stringify({ display_name: displayName }),
    });

    if (!res.ok) throw new Error("Failed to register tap");

    const newStats = await gameStats();
    if (newStats) stats = newStats;
    // Update local last_tap again after sync
    lastTapTime = stats?.last_tap;
    setLocal("last_tap", String(stats?.last_tap));
  }

  async function gameStats(): Promise<GameStats> {
    const initData = getInitData();
    const res = await fetch(`${BASE_URL}/stats`, {
      method: "GET",
      headers: {
        "Content-Type": "application/json",
        "X-Telegram-Init-Data": initData || "",
      },
    });

    if (!res.ok) throw new Error("Failed to get game stats");

    const json = await res.json();
    return json.player as GameStats;
  }
</script>

<div
  class="flex flex-col justify-between bg-gradient-to-b from-[#1C2936] to-[#181F26] font-[gilroy] w-[360px] h-[800px] mx-auto"
>
  <div class="flex flex-col items-center mt-8">
    <div class="font-medium text-base leading-[100%] text-[#717A84]">
      your balance
    </div>

    <div class="flex mt-[2px] gap-2 items-center">
      <img src={Vector} alt="vector" class="w-[32px] h-[32px]" />
      <span class="font-semibold text-[32px] tracking-[4%] text-[#F0F4FA]">
        {#if stats}
          {stats.xp?.toLocaleString()}
        {:else}
          <span class="font-semibold text-[32px] tracking-[4%] text-[#F0F4FA]">
            0
          </span>
        {/if}
      </span>
    </div>

    <button
      on:click={handleTap}
      disabled={Date.now() - new Date(stats?.last_tap).getTime() < coolDownMs ||
        stats?.taps >= stats?.max_taps_per_day}
      class="w-[300px] h-[300px] mt-24"
    >
      <img src={currency} alt="currency symbol" />
      {#if showTap}
        <span class="text-[#fef3c7] font-bold text-[20px] relative top-[-170px]"
          >Tap</span
        >
      {/if}
    </button>

    {#if stats?.taps >= stats?.max_taps_per_day}
      <span class="relative top-[-170px] text-white font-semibold"
        >⏳ Next refill in <span class="text-[20px]">{countdown}</span>
      </span>
    {/if}

    <div class="flex flex-col items-center text-center mt-[7rem]">
      <!-- <div
        class="flex items-center justify-center text-white text-lg font-semibold mb-2"
      >
        <span class="text-white text-lg mr-1">⏲</span>
        <span>{ms}<span class="text-[11px]">ms</span></span>
      </div> -->

      <div class="flex gap-2 text-center items-center">
        <img src={fire} alt="fire emoji" class="w-[18px] h-[18px]" />
        <div class="flex items-center mt-1">
          <span class="font-semibold text-[18px] text-white">
            {#if stats}
              {stats?.max_taps_per_day.toLocaleString()}
            {:else}
              {Number(1000).toLocaleString()}
            {/if}
          </span>
          <span class="text-white text-[18px] mx-0.5">/</span>
          <span class="font-semibold text-[18px] text-white">
            {#if stats}
              {stats?.taps?.toLocaleString()}
            {:else}
              {Number(1000).toLocaleString()}
            {/if}
          </span>
        </div>
      </div>
    </div>
  </div>

  <div class="fixed bottom-0 left-1/2 -translate-x-1/2 w-[360px]">
    <Nav />
  </div>
</div>
