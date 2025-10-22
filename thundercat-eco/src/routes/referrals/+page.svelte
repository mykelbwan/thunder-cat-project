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
    total_referral: number;
  }

  interface Top10Ref {
    user_id: number;
    earnings: number;
  }

  const BASE_URL = `${env.PUBLIC_API_BASE_URL}/api/referral`;
  let copied = false;
  let stats: GetStats;
  let total: GetTotal;
  let top10Ref: Top10Ref[] = [];

  // onMount(async () => {
  //   const tg = window.Telegram?.WebApp;

  //   try {
  //     if (tg) {
  //       const user = tg?.initDataUnsafe?.user;

  //       if (!user) return;

  //       tg.ready();
  //       tg.expand();
  //     } else {
  //       console.warn("Not running inside Telegram WebApp");
  //       // if (env.PUBLIC_TG_BOT_LINK) window.location.href = env.PUBLIC_TG_BOT_LINK;
  //     }

  //     stats = await getStats();
  //     total = await getTotal();
  //     top10Ref = await getTop10Ref();
  //   } catch (e) {
  //     console.log(e);
  //   }
  // });

  onMount(async () => {
    let tg = window.Telegram?.WebApp;

    if (!tg) {
      console.warn("Mocking Telegram WebApp for local testing");
      (window as any).Telegram = {
        WebApp: {
          initData: "mock_init_data",
          initDataUnsafe: { user: { id: 123, username: "dev_user" } },
          ready: () => console.log("Mock ready()"),
          expand: () => console.log("Mock expand()"),
        },
      };
      tg = window?.Telegram?.WebApp;
    }

    try {
      (tg as any).ready();
      (tg as any).expand();

      const user = tg?.initDataUnsafe?.user;
      if (!user) {
        console.warn("No Telegram user found");
        return;
      }

      stats = await getStats();
      total = await getTotal();
      top10Ref = await getTop10Ref();
    } catch (e) {
      console.error("Error initializing Telegram WebApp:", e);
    }
  });

  function resolveInitDataHeader(): string {
    const tg = window.Telegram?.WebApp;
    const urlParams = new URLSearchParams(window.location.search);
    const initDataFromUrl = urlParams.get("init_data") || "";
    return tg?.initData || initDataFromUrl || "mock_init_data";
  }

  async function getStats(): Promise<GetStats> {
    const initData = resolveInitDataHeader();
    const res = await fetch(`${BASE_URL}/stats`, {
      method: "GET",
      headers: {
        "Content-Type": "application/json",
        "X-Telegram-Init-Data": initData || "",
      },
    });
    if (!res.ok) throw new Error("Failed to fetch stats");
    return (await res.json()) as GetStats;
  }

  async function getTotal(): Promise<GetTotal> {
    const initData = resolveInitDataHeader();
    const res = await fetch(`${BASE_URL}/total`, {
      method: "GET",
      headers: {
        "Content-Type": "application/json",
        "X-Telegram-Init-Data": initData || "",
      },
    });
    if (!res.ok) throw new Error("Failed to fetch total");
    return (await res.json()) as GetTotal;
  }

  async function getTop10Ref(): Promise<Top10Ref[]> {
    const initData = resolveInitDataHeader();
    const res = await fetch(`${BASE_URL}/top-referrals`, {
      method: "GET",
      headers: {
        "Content-Type": "application/json",
        "X-Telegram-Init-Data": initData || "",
      },
    });
    if (!res.ok) throw new Error("Failed to fetch top 10 ref");
    return (await res.json()) as Top10Ref[];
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
  class="relative w-[360px] h-[800px] bg-gradient-to-b from-[#1C2936] from-0% to-[#181F26] to-100% font-[gilroy] ml-auto mr-auto overflow-hidden"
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

  <div
    class="w-[328px] h-[137px] rounded-[10px] bg-[#99CCFF1F] backdrop-blur-[24px] ml-auto mr-auto mt-7 flex flex-col items-center"
  >
    <p
      class="w-[280px] h-[19px] text-[#FFFFFF] text-[16px] font-semibold leading-[100%] mt-4"
    >
      Your invite link:
    </p>

    <p
      class="w-[280px] h-[34px] text-[#A6B7C9] font-[figtree] font-[500] text-[14px] leading-[100%] mt-2.5"
    >
      {#if stats}
        {stats.referral_link?.toLocaleString()}
      {/if}
    </p>

    <button
      onclick={handleCopy}
      class="w-[91px] pt-[8px] pr-[16px] pb-[8px] pl-[16px] h-[32px] rounded-[8px] bg-[#056EE6] shadow-custom-1 shadow-custom-2 shadow-custom-3 shadow-custom-4 mt-2.5 mr-48"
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

  <h2 class="text-white text-2xl mt-10 ml-4 mb-1">Your referrals:</h2>

  {#each top10Ref as ref}
    <div
      class="w-[328px] h-[72px] ml-auto mr-auto rounded-[10px] bg-[#99CCFF1F] backdrop-blur-[24px] flex mb-2.5"
    >
      <img
        src={mascot}
        alt="mascot"
        class="w-[48px] h-[48px] rounded-[2px] mt-[12px] ml-[12px]"
      />
      <div class="ml-[16px] flex flex-col">
        <p
          class="text-[#FFFFFF] font-semibold text-[14px] leading-[100%] mt-[14px]"
        >
          {#if ref}
            User-{ref.user_id}
          {/if}
        </p>

        <div class="flex mt-2 text-center items-center">
          <span
            class="w-[89px] h-[13px] text-[#A6B7C9] font-semibold text-[11px] leading-[100%]"
          >
            Referral earnings:
          </span>
          <img
            src={vector}
            alt="game currency symbol"
            class="scale-[Crop] w-[10px] h-[9px]"
          />

          <span
            class="w-[46px] h-[13px] text-[#A6B7C9] font-semibold text-[11px] leading-[100%] tracking-[4%]"
          >
            {#if ref}
              {ref.earnings?.toLocaleString()}
            {/if}
          </span>
        </div>
      </div>
    </div>
  {/each}

  <div class="fixed bottom-0 left-1/2 -translate-x-1/2 w-[360px]">
    <Nav />
  </div>
</div>
