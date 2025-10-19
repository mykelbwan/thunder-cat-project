<script lang="ts">
  // import WebApp from "@twa-dev/sdk";
  import { onMount } from "svelte";
  import Nav from "../../components/Nav.svelte";
  import RadiantBG from "../../components/RadiantBG.svelte";
  import { env } from "$env/dynamic/public";

  const BASE_URL = `${env.PUBLIC_API_BASE_URL}`;

  onMount(() => {
    // if (window.Telegram?.WebApp) {
    //   WebApp.ready();
    // } else if (!window.Telegram?.WebApp) {
    //   window.location.href = `${env.PUBLIC_TG_BOT_LINK}`;
    // }
  });
</script>

<div
  class="w-[360px] h-[800px] bg-gradient-to-b from-[#1C2936] to-[#181F26] ml-auto mr-auto flex flex-col items-center"
>
  <!-- <RadiantBG /> -->
  <h1 class="font-[gilroy] font-light text-2xl text-center mt-[75%] text-white">
    Coming
  </h1>

  <div class="fixed bottom-0 left-1/2 -translate-x-1/2 w-[360px] z-20">
    <Nav />
  </div>
</div>
