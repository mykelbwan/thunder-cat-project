<script lang="ts">
  import Vector from "../public/Vector.svg";
  import currency from "../public/currency.png";
  import fire from "../public/Clip path group.svg";
  import Nav from "../components/Nav.svelte";
  import { onMount, tick } from "svelte";
  import { env } from "$env/dynamic/public";

  interface GameStats {
    total_xp: number;
    total_taps: number;
  }

  const BASE_URL = `${env.PUBLIC_API_BASE_URL}/api/game`;
  let stats: GameStats;

  onMount(async () => {
    let tg = window.Telegram?.WebApp;

    //  Wait until Telegram SDK is ready
    if (tg) {
      await tick();
      tg.ready();
      tg.expand();
    }

    const initData = getInitData();
    console.log("Init data present?", !!initData);

    if (!initData) {
      alert("This app must be opened in Telegram");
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

  async function handleTap() {
    if (stats.total_taps > 0) {
      const tg = window.Telegram?.WebApp;

      if (!tg) return;

      const initData = getInitData();
      const user = tg?.initDataUnsafe?.user;

      if (!user) return;

      const displayName = user?.username || user?.first_name;

      const res = await fetch(`${BASE_URL}/tap`, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "X-Telegram-Init-Data": initData || "",
        },
        body: JSON.stringify({ display_name: displayName }),
      });

      if (res.ok) await gameStats();
    }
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
    return (await res.json()) as GameStats;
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
          {stats.total_xp?.toLocaleString()}
        {:else}
          <span class="font-semibold text-[32px] tracking-[4%] text-[#F0F4FA]">
            0
          </span>
        {/if}
      </span>
    </div>

    <button
      on:click={handleTap}
      disabled={stats?.total_taps == 0}
      class="w-[300px] h-[300px] mt-24"
    >
      <img src={currency} alt="currency symbol" />
    </button>

    <div class="flex gap-2 mt-28 text-center items-center">
      <img src={fire} alt="fire emoji" class="w-[18px] h-[18px]" />
      <div class="flex items-center mt-1">
        <span class="font-semibold text-[18px] text-white">
          {env.PUBLIC_MAX_TAPS_PER_DAY?.toLocaleString()}
        </span>
        <span class="text-white text-[18px] mx-0.5">/</span>
        <span class="font-semibold text-[18px] text-white">
          {#if stats}
            {stats.total_taps?.toLocaleString()}
          {:else}
            1000
          {/if}
        </span>
      </div>
    </div>
  </div>

  <div class="fixed bottom-0 left-1/2 -translate-x-1/2 w-[360px]">
    <Nav />
  </div>
</div>
