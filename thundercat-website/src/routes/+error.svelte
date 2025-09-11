<script>
  import { goto } from "$app/navigation";

  function goHome() {
    goto("/");
  }

  function goPrev() {
    if (history.length > 1) {
      history.back();
    } else {
      goto("/");
    }
  }
</script>

<div
  class="flex items-center justify-center w-full min-h-[70vh] text-gray-900 my-12 px-4"
>
  <div class="flex flex-col items-center w-full gap-6 sm:gap-8 max-w-3xl">
    <h1
      class="text-6xl sm:text-9xl md:text-[10rem] font-black text-gray-400 text-center select-none"
    >
      404
    </h1>

    <p class="text-lg sm:text-2xl md:text-3xl font-semibold text-center">
      You have discovered a secret place
    </p>

    <p
      class="text-base sm:text-lg md:text-xl md:px-12 text-center text-gray-600"
    >
      Unfortunately, this is only a 404 page. You may have mistyped the address,
      or the page has been moved to another URL.
    </p>

    <!-- Buttons -->
    <div
      class="flex flex-col sm:flex-row gap-4 mt-6 w-full sm:w-auto sm:justify-center"
    >
      <button
        on:click={goPrev}
        class="px-6 py-3 text-lg font-medium rounded-lg border border-indigo-500 text-indigo-600 hover:bg-indigo-500 hover:text-white transition w-full sm:w-auto"
      >
        ← Previous Page
      </button>

      <button
        on:click={goHome}
        class="px-6 py-3 text-lg font-medium rounded-lg border border-green-500 text-green-600 hover:bg-green-500 hover:text-white transition w-full sm:w-auto"
      >
        Home Page →
      </button>
    </div>
  </div>
</div>
