@props([
    'query'      => '',
    'city'       => 'Todo o país',
    'cities'     => [],
    'category'   => null,
    'priceMin'   => null,
    'priceMax'   => null,
    'sort'       => null,
])

@php
    $cityOptions = ['Todo o país' => 'Todo o país'];
    foreach ($cities as $c) {
        $cityOptions[$c] = $c;
    }
@endphp

<section class="py-16">
    <div class="w-[90%] mx-auto px-4 sm:px-6 lg:px-6">
        <form action="{{ route('search') }}" method="GET"
              class="flex flex-col sm:flex-row gap-2 sm:gap-0 rounded-xl sm:shadow-sm">

            @if($category !== null)<input type="hidden" name="category" value="{{ $category }}">@endif
            @if($priceMin !== null)<input type="hidden" name="price_min" value="{{ $priceMin }}">@endif
            @if($priceMax !== null)<input type="hidden" name="price_max" value="{{ $priceMax }}">@endif
            @if($sort !== null)<input type="hidden" name="sort" value="{{ $sort }}">@endif

            {{-- Campo de busca --}}
            <div class="flex py-[2px] items-center flex-1 bg-white px-4 shadow-sm rounded-xl sm:rounded-none sm:border-0 sm:border-r">
                <x-icons.search class="w-5 h-5 text-gray-400 shrink-0" />
                <input
                    type="text"
                    name="q"
                    value="{{ $query }}"
                    placeholder="O que procuras?"
                    class="flex-1 border-0 focus:ring-0 text-sm py-6 pl-3 placeholder-gray-400 text-gray-900"
                >
            </div>

            {{-- Seletor de localização --}}
            <x-dropdown
                name="city"
                :options="$cityOptions"
                :selected="$city"
                placeholder="Todo o país"
                trigger-class="flex items-center gap-2 w-full bg-white px-4 py-3 text-sm text-gray-700 transition
                               border border-gray-200 rounded-xl
                               sm:border-0 sm:border-r sm:border-gray-200 sm:rounded-none
                               hover:bg-gray-50 focus:outline-none"
                class="sm:w-52"
            >
                <x-slot name="icon">
                    <x-icons.location class="w-5 h-5 text-gray-400 shrink-0" />
                </x-slot>
            </x-dropdown>

            {{-- Botão pesquisar --}}
            <button type="submit"
                    class="flex items-center justify-center gap-2 bg-brand-dark hover:bg-[#23293f] text-white font-semibold text-sm px-7 py-3 rounded-xl sm:rounded-none transition">
                <x-icons.search />
                Pesquisar
            </button>
        </form>
    </div>
</section>
