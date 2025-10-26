<script lang="ts">
  import { onMount, tick } from "svelte";
  import { fade } from "svelte/transition";
  import Nav from "../../components/Nav.svelte";
  import vector from "../../public/Vector.svg";
  import blue_vector from "../../public/Blue-Vector.svg";
  import mascot from "../../public/profile.png";
  import { env } from "$env/dynamic/public";

  interface GetStats {
    referral_count: string;
    referral_link: string;
  }

  interface GetTotal {
    total_referral_xp: number;
    total_referrals: number;
  }

  interface Top10Ref {
    user_id: number;
    referral_name: string;
    referral_earnings: number;
  }

  const BASE_URL = `${env.PUBLIC_API_BASE_URL}/api/referral`;
  let copied = false;
  let stats: GetStats;
  let total: GetTotal;
  let top10Ref: Top10Ref[] = [];

  onMount(async () => {
    let tg = window.Telegram?.WebApp;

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
      stats = await getStats();
      total = await getTotal();
      top10Ref = await getTop10Ref();
    } catch (e) {
      console.error("Error referral page", e);
    }
  });

  // Temporary mock data for UI testing
  top10Ref = [
    { user_id: 101, referral_name: "Alice", referral_earnings: 1530 },
    { user_id: 102, referral_name: "Bob", referral_earnings: 9870 },
    { user_id: 103, referral_name: "Charlie", referral_earnings: 450 },
    { user_id: 104, referral_name: "Diana", referral_earnings: 12000 },
    { user_id: 105, referral_name: "Eve", referral_earnings: 320 },
    { user_id: 106, referral_name: "Frank", referral_earnings: 2750 },
    { user_id: 107, referral_name: "Grace", referral_earnings: 8400 },
    { user_id: 108, referral_name: "Henry", referral_earnings: 190 },
    { user_id: 109, referral_name: "Isabella", referral_earnings: 6500 },
    { user_id: 110, referral_name: "Jack", referral_earnings: 2999 },
  ];

  function getInitData(): string | null {
    const tg = window.Telegram?.WebApp;
    if (tg && tg.initData && tg.initData.length > 0) {
      return tg.initData;
    }
    const urlParams = new URLSearchParams(window.location.search);
    return urlParams.get("init_data") || null;
  }

  async function getStats(): Promise<GetStats> {
    const initData = getInitData();
    const res = await fetch(`${BASE_URL}/stats`, {
      method: "GET",
      headers: {
        "Content-Type": "application/json",
        "X-Telegram-Init-Data": initData || "",
      },
    });
    if (!res.ok) throw new Error("Failed to fetch stats");
    const json = await res.json();
    return json.data as GetStats;
  }

  async function getTotal(): Promise<GetTotal> {
    const initData = getInitData();
    const res = await fetch(`${BASE_URL}/total`, {
      method: "GET",
      headers: {
        "Content-Type": "application/json",
        "X-Telegram-Init-Data": initData || "",
      },
    });
    if (!res.ok) throw new Error("Failed to fetch total");

    const json = await res.json();
    return json.data as GetTotal;
  }

  async function getTop10Ref(): Promise<Top10Ref[]> {
    const initData = getInitData();
    const res = await fetch(`${BASE_URL}/top-referrals`, {
      method: "GET",
      headers: {
        "Content-Type": "application/json",
        "X-Telegram-Init-Data": initData || "",
      },
    });
    if (!res.ok) throw new Error("Failed to fetch top 10 ref");

    const json = await res.json();
    return json.data as Top10Ref[];
  }

  async function handleCopy() {
    await navigator.clipboard.writeText(stats.referral_link);
    copied = true;
    // Wait for DOM update, then reset message after 2s
    await tick();
    setTimeout(() => (copied = false), 2000);
  }
</script>

<div
  class="relative w-[360px] h-screen bg-gradient-to-b from-[#1C2936] from-0% to-[#181F26] to-100% font-[gilroy] mx-auto flex flex-col overflow-hidden"
>
  <h2
    class="w-[97px] h-[29px] text-[#FFFFFF] font-semibold text-[24px] leading-[100%] text-center ml-auto mr-auto mt-8"
  >
    Referrals
  </h2>
  <div class="flex items-center text-center w-[360px] mt-1 ml-22">
    <span
      class="w-[89px] h-[13px] text-[#407AB5] text-[11px] font-semibold leading-[100%]"
    >
      Total referrals:
    </span>
    <img src={mascot} alt="currency" class="w-[10px] h-[9px] ml-[-5px]" />
    <span
      class=" text-[#407AB5] text-[13px] mt-1 font-semibold leading-[100%] tracking-[4%] ml-0.5"
    >
      {#if stats}
        {stats.referral_count?.toLocaleString()}
      {:else}
        0
      {/if}
    </span>
  </div>
  <div class="flex items-center text-center w-[360px] mt-1 ml-24">
    <span
      class="w-[89px] h-[13px] text-[#407AB5] text-[11px] font-semibold leading-[100%]"
    >
      Referral earnings:
    </span>
    <img src={blue_vector} alt="currency" class="w-[10px] h-[9px] ml-0.5" />
    <span
      class=" text-[#407AB5] text-[13px] font-semibold leading-[100%] tracking-[4%] ml-0.5"
    >
      {#if total}
        {total.total_referral_xp?.toLocaleString()}
      {:else}
        0
      {/if}
    </span>
  </div>
  <h2
    class="text-[#FFFFFF] font-semibold text-[13px] leading-[100%] text-center mt-2 mb-[-1rem]"
  >
    Earn 5% on every referral earnings
  </h2>
  <div
    class="w-[328px] h-[137px] rounded-[10px] bg-[#99CCFF1F] backdrop-blur-[24px] ml-auto mr-auto mt-7 flex flex-col items-center"
  >
    <p
      class="w-[280px] h-[19px] text-[#FFFFFF] text-[16px] font-semibold leading-[100%] mt-4"
    >
      Your invite link:
    </p>
    <p
      class="w-[280px] h-[34px] text-[#A6B7C9] font-[figtree] font-[500] text-[14px] leading-[130%] mt-2.5 whitespace-normal break-words"
    >
      {#if stats}
        {stats.referral_link?.toLocaleString()}
      {/if}
    </p>

    <div class="mb-3.5">
      <button
        onclick={handleCopy}
        class="w-[91px] pt-[8px] pr-[16px] pb-[8px] pl-[16px] h-[32px] rounded-[8px] bg-[#056EE6] shadow-custom-1 shadow-custom-2 shadow-custom-3 shadow-custom-4 mr-48 mt-3"
      >
        {#if copied}
          <span
            transition:fade
            class="absolute -top-[22px] left-1/2 -translate-x-1/2 text-[#4BA3FB] text-[12px] font-semibold"
          >
            Copied!
          </span>
        {/if}
        <span
          class="w-[59px] h-[16px] text-[#FFFFFF] font-semibold text-[13px] text-center leading-[100%] flex text-nowrap"
        >
          Copy Link
        </span>
      </button>
    </div>
  </div>
  <h2 class="text-white text-2xl mt-10 ml-4 mb-1">Your referrals:</h2>

  <div class="flex-1 overflow-y-auto pb-[calc(7rem+16px)] scrollbar">
    {#each top10Ref as ref}
      <div
        class="w-[328px] h-[72px] mx-auto rounded-[10px] bg-[#99CCFF1F] backdrop-blur-[24px] flex mb-2.5"
      >
        <img
          src={mascot}
          alt="mascot"
          class="w-[48px] h-[48px] rounded-[2px] mt-[12px] ml-[12px]"
        />
        <div class="ml-[16px] flex flex-col">
          <p class="text-white font-semibold text-[14px] mt-[14px]">
            {ref.referral_name || `User-${ref.user_id}`}
          </p>

          <div
            class="grid grid-cols-[auto_auto_auto] items-center mt-2 gap-x-1"
          >
            <span
              class="text-[#A6B7C9] font-semibold text-[11px] whitespace-nowrap"
            >
              Referral earnings:
            </span>
            <img
              src={vector}
              alt="game currency symbol"
              class="w-[10px] h-[9px]"
            />
            <span class="text-[#A6B7C9] font-semibold text-[11px] text-right">
              {ref.referral_earnings?.toLocaleString()}
            </span>
          </div>
        </div>
      </div>
    {/each}
  </div>

  <div class="fixed bottom-0 left-1/2 -translate-x-1/2 w-[360px]"><Nav /></div>
</div>

<style>
  .scrollbar::-webkit-scrollbar {
    width: 6px;
  }
  .scrollbar::-webkit-scrollbar-track {
    background: transparent;
  }
  .scrollbar::-webkit-scrollbar-thumb {
    background-color: rgba(255, 255, 255, 0.2);
    border-radius: 9999px;
  }
  .scrollbar::-webkit-scrollbar-thumb:hover {
    background-color: rgba(255, 255, 255, 0.4);
  }

  /* Firefox */
  .scrollbar {
    scrollbar-width: thin;
    scrollbar-color: rgba(255, 255, 255, 0.2) transparent;
  }
</style>
