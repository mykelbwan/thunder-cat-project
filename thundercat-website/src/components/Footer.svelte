<script lang="ts">
  import { Footer, FooterCopyright, FooterIcon } from "flowbite-svelte";
  import { DiscordSolid, XSolid, EnvelopeSolid } from "flowbite-svelte-icons";
  import TelegramIcon from "@/icons/TelegramIcon.svelte";
</script>

<Footer
  footerType="socialmedia"
  class="bg-gradient-to-b from-slate-900 to-black border-t border-slate-800"
>
  <hr class="my-6 border-slate-700 sm:mx-auto lg:my-8" />

  <div class="sm:flex sm:items-center sm:justify-between">
    <FooterCopyright
      href="/"
      by="ThunderCat™"
      class="text-gray-400 hover:text-cyan-400 transition-colors"
    />
    <div
      class="mt-4 flex space-x-6 sm:mt-0 sm:justify-center rtl:space-x-reverse"
    >
      <FooterIcon href="#">
        <EnvelopeSolid
          class="h-6 w-6 text-gray-500 hover:text-cyan-400 transition-colors duration-200"
        />
      </FooterIcon>
      <FooterIcon href="https://discord.gg/STjfjB7fHM">
        <DiscordSolid
          class="h-6 w-6 text-gray-500 hover:text-indigo-400 transition-colors duration-200"
        />
      </FooterIcon>
      <FooterIcon href="https://x.com/Thundercat_ETN">
        <XSolid
          class="h-6 w-6 text-gray-500 hover:text-blue-400 transition-colors duration-200"
        />
      </FooterIcon>
      <FooterIcon href="https://t.me/thundercatETN">
        <TelegramIcon
          className="h-6 w-6 text-gray-500 hover:text-fuchsia-400 transition-colors duration-200"
        />
      </FooterIcon>
    </div>
  </div>
</Footer>
