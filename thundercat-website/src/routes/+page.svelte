<script lang="ts">
  import Footer from "@components/Footer.svelte";
  import VoiceIcon from "@/icons/VoiceIcon.svelte";
</script>

<div
  class="min-h-screen flex flex-col bg-gradient-to-b from-slate-950 via-slate-900 to-black text-gray-200 font-sans"
>
  <div
    class="flex flex-col items-center justify-center flex-1 text-center px-6 relative overflow-hidden"
  >
    <div
      class="absolute inset-0 bg-[radial-gradient(circle_at_top,rgba(56,189,248,0.15),transparent_70%)] pointer-events-none"
    ></div>

    <h1
      class="relative z-10 text-5xl sm:text-7xl md:text-8xl font-extrabold tracking-tight"
    >
      <span
        class="bg-clip-text text-transparent bg-gradient-to-r from-cyan-400 via-blue-500 to-indigo-500 drop-shadow-[0_0_20px_rgba(56,189,248,0.5)]"
      >
        Thunder
      </span>
      <span
        class="ml-3 bg-clip-text text-transparent bg-gradient-to-r from-purple-400 to-fuchsia-500 drop-shadow-[0_0_20px_rgba(192,132,252,0.5)]"
      >
        Cat
      </span>
    </h1>

    <p
      class="relative z-10 mt-6 text-lg sm:text-xl max-w-2xl text-gray-400 leading-relaxed"
    >
      Built on <span class="text-cyan-400 font-semibold">Electroneum v2.0</span
      >, blending
      <span class="text-fuchsia-400 font-semibold">tap-to-earn gaming</span>,
      powerful <span class="text-blue-400 font-semibold">marketing tools</span>,
      and an <span class="text-purple-400 font-semibold">ecosystem fund</span> to
      fuel early-stage innovation.
    </p>
  </div>
  <div
    class="px-6 py-20 grid gap-12 sm:grid-cols-3 bg-slate-900/40 border-t border-slate-800"
  >
    <div
      class="flex flex-col items-center text-center p-6 rounded-2xl bg-slate-800/40 hover:bg-slate-800/60 transition shadow-lg hover:shadow-cyan-500/20"
    >
      <div class="text-cyan-400 text-5xl">⚡</div>
      <h3 class="mt-4 text-xl font-semibold text-white">Tap Game</h3>
      <p class="mt-3 text-gray-400 text-sm leading-relaxed">
        Earn rewards by playing our tap-to-earn game, designed to engage and
        grow the Electroneum L1 ecosystem.
      </p>
    </div>

    <div
      class="flex flex-col items-center text-center p-6 rounded-2xl bg-slate-800/40 hover:bg-slate-800/60 transition shadow-lg hover:shadow-indigo-500/20"
    >
      <div class="text-indigo-400 text-5xl"><VoiceIcon /></div>
      <h3 class="mt-4 text-xl font-semibold text-white">Marketing Hub</h3>
      <p class="mt-3 text-gray-400 text-sm leading-relaxed">
        Drive visibility and adoption with tailored campaigns, community
        engagement, and crypto-native growth tools.
      </p>
    </div>

    <div
      class="flex flex-col items-center text-center p-6 rounded-2xl bg-slate-800/40 hover:bg-slate-800/60 transition shadow-lg hover:shadow-fuchsia-500/20"
    >
      <div class="text-fuchsia-400 text-5xl">💰</div>
      <h3 class="mt-4 text-xl font-semibold text-white">Ecosystem Fund</h3>
      <p class="mt-3 text-gray-400 text-sm leading-relaxed">
        Empower early projects with financial and technical support, building a
        stronger, more sustainable future.
      </p>
    </div>
  </div>
  <div
    class="bg-gradient-to-b from-slate-900 to-black border-t border-slate-800"
  >
    <Footer />
  </div>
</div>
