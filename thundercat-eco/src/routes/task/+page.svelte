<script lang="ts">
  // import WebApp from "@twa-dev/sdk";
  import currency from "../../public/currency.png";
  import CaretRight from "../../public/CaretRight.png";
  import Logo from "../../public/Logo.png";
  import Nav from "../../components/Nav.svelte";
  import { onMount } from "svelte";
  import { env } from "$env/dynamic/public";

  const BASE_URL = `${env.PUBLIC_API_BASE_URL}/api/partnership`;
  onMount(() => {
    // if (window.Telegram?.WebApp) {
    //   WebApp.ready();
    // } else if (!window.Telegram?.WebApp) {
    //   window.location.href = `${env.PUBLIC_TG_BOT_LINK}`;
    // }
  });
  interface Task {
    id: number;
    logo?: string;
    description: string;
    subtitle?: string;
    reward: number;
    link: string;
  }

  let tasks: Task[] = [
    {
      id: 1,
      logo: Logo,
      description: "Apply for Partnership",
      subtitle: "Get visibility through Thunder Cat",
      reward: 0,
      link: "#",
    },
    {
      id: 2,
      logo: "",
      description: "Refer 10 friends to Zapier",
      reward: 1000,
      link: "#",
    },
    {
      id: 3,
      logo: "",
      description: "Share Thunder Cat on Twitter",
      reward: 500,
      link: "#",
    },
  ];
</script>

<!-- Page Wrapper -->
<div
  class="relative flex flex-col w-[360px] h-[800px] bg-gradient-to-b from-[#1C2936] to-[#181F26] font-[gilroy] mx-auto overflow-hidden"
>
  <h1 class="font-[gilroy] font-light text-2xl text-center mt-[75%] text-white">
    Coming
  </h1>

  <!-- <div class="flex flex-col flex-1 overflow-y-auto pb-[90px]">
    <div class="w-full text-center mt-6">
      <p class="font-semibold text-[24px] text-white">Tasks</p>
    </div>

    <div class="flex flex-col gap-4 mt-8 items-center">
      {#each tasks as task}
        <div
          class="w-[328px] h-[72px] rounded-[10px] bg-[#99CCFF1F] backdrop-blur-[24px] flex"
        >
          <img
            src={task.logo ? task.logo : Logo}
            alt="task logo"
            class="w-[48px] h-[48px] rounded-[2px] mt-[12px] ml-[12px]"
          />
          <div class="ml-[16px] flex flex-col">
            <p class="text-white font-semibold text-[14px] mt-[14px]">
              {task.description}
            </p>

            {#if task.subtitle}
              <p
                class="text-[#A6B7C9] font-semibold text-[12px] mt-[6px] leading-[100%]"
              >
                {task.subtitle}
              </p>
            {/if}

            {#if task.reward > 0}
              <div class="flex mt-2 items-center">
                <img src={currency} alt="currency" class="w-[16px] h-[16px]" />
                <span class="text-[#A6B7C9] font-semibold text-[12px] ml-2">
                  {task.reward.toLocaleString()}
                </span>
              </div>
            {/if}
          </div>

          <a href={task.link} class="ml-auto mr-[16px] my-auto">
            <img
              src={CaretRight}
              alt=""
              class="text-[#A6B7C9] w-[6.5px] h-[11.5px]"
            />
          </a>
        </div>
      {/each}
    </div>
  </div> -->

  <div class="fixed bottom-0 left-1/2 -translate-x-1/2 w-[360px]">
    <Nav />
  </div>
</div>
