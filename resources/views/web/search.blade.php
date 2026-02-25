@extends('layouts.web')

@section('title', 'Pesquisa — ' . config('app.name', 'VendaVerde'))

@section('content')

{{-- SEARCH BAR --}}
<section class="bg-[#f2f4f5] py-16">
    <div class="w-[90%] mx-auto px-4 sm:px-6 lg:px-6">
        <form action="{{ route('search') }}" method="GET"
              class="flex flex-col sm:flex-row gap-2 sm:gap-0 rounded-xl sm:shadow-sm"
              x-data="{ location: '{{ addslashes($cityName ?: 'Todo o país') }}', open: false }"
              @click.outside="open = false">

            <input type="hidden" name="city" :value="location">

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
            <div class="relative flex items-center bg-white px-4 border border-gray-300 rounded-lg sm:rounded-none sm:border-0 sm:border-r sm:w-52 cursor-pointer">
                <button type="button" class="flex items-center gap-2 w-full text-sm py-3 text-gray-700" @click.stop="open = !open">
                    <x-icons.location class="w-5 h-5 text-gray-400 shrink-0" />
                    <span x-text="location" class="truncate"></span>
                    <x-icons.chevron-down class="w-4 h-4 ml-auto text-gray-400 shrink-0 transition-transform" x-bind:class="open ? 'rotate-180' : ''" />
                </button>
                <div x-show="open" x-transition @click.stop class="absolute left-0 top-full mt-1 w-56 bg-white border border-gray-200 rounded-lg shadow-lg z-50 py-1 max-h-60 overflow-y-auto [&::-webkit-scrollbar]:w-1 [&::-webkit-scrollbar-track]:bg-transparent [&::-webkit-scrollbar-thumb]:bg-gray-300 [&::-webkit-scrollbar-thumb]:rounded-full">
                    <button type="button"
                        class="w-full text-left px-4 py-2 text-sm text-gray-700 hover:bg-gray-50 transition"
                        @click="location = 'Todo o país'; open = false">
                        Todo o país
                    </button>
                    @foreach($cities as $cityName)
                        <button type="button"
                            class="w-full text-left px-4 py-2 text-sm text-gray-700 hover:bg-gray-50 transition"
                            @click="location = '{{ addslashes($cityName) }}'; open = false">
                            {{ $cityName }}
                        </button>
                    @endforeach
                </div>
            </div>

            {{-- Botão pesquisar --}}
            <button type="submit"
                    class="flex items-center justify-center gap-2 bg-[#1a1a2e] hover:bg-[#23293f] text-white font-semibold text-sm px-7 py-3 rounded-lg sm:rounded-none transition">
                <x-icons.search />
                Pesquisar
            </button>
        </form>
    </div>
</section>

{{-- RESULTADOS --}}
<section class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10">

    {{-- Cabeçalho --}}
    <div class="flex items-center justify-between mb-6">
        <div>
            <h2 class="text-xl font-bold text-gray-900">
                @if($query || ($cityName && $cityName !== 'Todo o país'))
                    Resultados para
                    @if($query) "<span class="text-[#23e5db]">{{ $query }}</span>"@endif
                    @if($cityName && $cityName !== 'Todo o país') em <span class="text-[#23e5db]">{{ $cityName }}</span>@endif
                @else
                    Todos os anúncios
                @endif
            </h2>
            <p class="text-sm text-gray-400 mt-1">{{ $products->total() }} {{ $products->total() === 1 ? 'anúncio encontrado' : 'anúncios encontrados' }}</p>
        </div>
    </div>

    {{-- Grid de resultados --}}
    @if($products->isNotEmpty())
        <div class="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 gap-5 sm:gap-6">
            @foreach($products as $product)
                <x-product-card :product="$product" />
            @endforeach
        </div>

        {{-- Paginação --}}
        @if($products->hasPages())
            <div class="mt-10">
                {{ $products->links() }}
            </div>
        @endif
    @else
        <div class="flex flex-col items-center justify-center py-24 text-center">
            <x-icons.search class="w-16 h-16 text-gray-200 mb-4" stroke-width="1" />
            <p class="text-gray-500 text-lg font-medium">Nenhum anúncio encontrado</p>
            <p class="text-gray-400 text-sm mt-1">Tenta pesquisar com outros termos ou noutra localização</p>
            <a href="{{ route('home') }}" class="mt-6 text-sm font-medium text-[#23e5db] hover:underline">Voltar à página inicial</a>
        </div>
    @endif

</section>

@endsection
