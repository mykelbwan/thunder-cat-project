<script lang="ts">
  import { goto } from "$app/navigation";
  import { page } from "$app/stores";

  import earn from "../public/earn.png";
  import task from "../public/tasks.png";
  import referrals from "../public/referrals.png";
  import profile from "../public/profile.png";

  const buttons = [
    { id: "earn", label: "Earn", icon: earn, href: "/" },
    { id: "tasks", label: "Tasks", icon: task, href: "/task" },
    {
      id: "referrals",
      label: "Referrals",
      icon: referrals,
      href: "/referrals",
    },
    { id: "profile", label: "Profile", icon: profile, href: "/profile" },
  ];

  let activeTab = "earn";

  // reactively track current path
  $: currentPath = $page.url.pathname;

  // update active tab when path changes
  $: {
    const matched = buttons.find((b) => b.href === currentPath);
    if (matched) activeTab = matched.id;
  }

  function handleClick(event: MouseEvent, btn: any) {
    event.preventDefault();
    activeTab = btn.id;
    goto(btn.href);
  }
</script>

<nav
  class="flex font-[Gilroy] bg-[#1C2436] items-center justify-around h-[126px] w-[360px] gap-3 rounded-tr-2xl rounded-tl-2xl"
>
  {#each buttons as btn}
    <a
      href={btn.href}
      on:click={(e) => handleClick(e, btn)}
      class={`flex flex-col w-[72px] h-[72px] border-[1px] rounded-md items-center transition-all duration-150 ease-in-out
        ${
          activeTab === btn.id
            ? "bg-[#253556] border-[#4BA3FB]"
            : "bg-[#232E43] border-[#2A3751]"
        }`}
    >
      <img src={btn.icon} alt={btn.label} class="w-[40px] h-[40px] mt-[8px]" />
      <span
        class="text-center text-[11px] font-semibold leading-[100%] text-white mt-[5px]"
      >
        {btn.label}
      </span>
    </a>
  {/each}
</nav>
