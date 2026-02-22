@extends('layouts.web')

@section('title', 'Comprar e Vender — ' . config('app.name', 'VendaVerde'))

@section('content')

{{-- SEARCH BAR --}}
<section class="bg-[#f2f4f5] border-b border-gray-200 py-16 shadow-sm">
    <div class="w-[90%] mx-auto px-4 sm:px-6 lg:px-6">
        <form action="#" method="GET"
              class="flex flex-col sm:flex-row gap-2 sm:gap-0 rounded-xl sm:overflow-hidden  sm:shadow-sm"
              x-data="{ location: 'Todo o país' }">

            {{-- Campo de busca --}}
            <div class="flex py-[2px] items-center flex-1 bg-white px-4 shadow-sm rounded-xl sm:rounded-none sm:border-0 sm:border-r">
                <svg xmlns="http://www.w3.org/2000/svg" class="w-5 h-5 text-gray-400 shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-4.35-4.35M17 11A6 6 0 105 11a6 6 0 0012 0z"/>
                </svg>
                <input
                    type="text"
                    name="q"
                    placeholder="O que procuras?"
                    class="flex-1 border-0 focus:ring-0 text-sm py-6 pl-3 placeholder-gray-400 text-gray-900"
                >
            </div>

            {{-- Seletor de localização --}}
            <div class="relative flex items-center bg-white px-4 border border-gray-300 rounded-lg sm:rounded-none sm:border-0 sm:border-r sm:w-52 cursor-pointer"
                 x-data="{ open: false }" @click.outside="open = false">
                <button type="button" class="flex items-center gap-2 w-full text-sm py-3 text-gray-700" @click="open = !open">
                    <svg xmlns="http://www.w3.org/2000/svg" class="w-5 h-5 text-gray-400 shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M17.657 16.657L13.414 20.9a2 2 0 01-2.828 0l-4.243-4.243a8 8 0 1111.314 0z"/>
                        <path stroke-linecap="round" stroke-linejoin="round" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                    </svg>
                    <span x-text="location" class="truncate"></span>
                    <svg xmlns="http://www.w3.org/2000/svg" class="w-4 h-4 ml-auto text-gray-400 shrink-0 transition-transform" :class="open && 'rotate-180'" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M19 9l-7 7-7-7"/>
                    </svg>
                </button>
                <div x-show="open" x-transition class="absolute left-0 top-full mt-1 w-full bg-white border border-gray-200 rounded-lg shadow-lg z-30 py-1">
                    @foreach(['Todo o país', 'Lisboa', 'Porto', 'Braga', 'Coimbra', 'Faro', 'Setúbal', 'Aveiro'] as $city)
                        <button type="button"
                            class="w-full text-left px-4 py-2 text-sm text-gray-700 hover:bg-gray-50 transition"
                            @click="location = '{{ $city }}'; open = false">
                            {{ $city }}
                        </button>
                    @endforeach
                </div>
            </div>

            {{-- Botão pesquisar --}}
            <button type="submit"
                    class="flex items-center justify-center gap-2 bg-[#1a1a2e] hover:bg-[#23293f] text-white font-semibold text-sm px-7 py-3 rounded-lg sm:rounded-none transition">
                <svg xmlns="http://www.w3.org/2000/svg" class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-4.35-4.35M17 11A6 6 0 105 11a6 6 0 0012 0z"/>
                </svg>
                Pesquisar
            </button>
        </form>
    </div>
</section>

{{-- CATEGORIAS PRINCIPAIS --}}
@if($categories->isNotEmpty())
<section class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10">

    <h2 class="text-xl font-bold text-gray-900 text-center mb-8">Categorias Principais</h2>

    <div class="grid grid-cols-4 sm:grid-cols-6 md:grid-cols-8 lg:grid-cols-9 gap-4">
        @foreach($categories as $category)
            <a href="#"
               class="flex flex-col items-center gap-2 group">

                {{-- Círculo com imagem ou ícone fallback --}}
                <div class="w-16 h-16 rounded-full bg-gray-100 group-hover:bg-[#23e5db]/20 border-2 border-transparent group-hover:border-[#23e5db] transition-all overflow-hidden flex items-center justify-center shadow-sm">
                    @if($category->img)
                        <img
                            src="{{ $category->img }}"
                            alt="{{ $category->translation?->title ?? $category->slug }}"
                            class="w-full h-full object-cover"
                            loading="lazy"
                        >
                    @else
                        <svg xmlns="http://www.w3.org/2000/svg" class="w-7 h-7 text-gray-400" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.5">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M4 6h16M4 12h16M4 18h16"/>
                        </svg>
                    @endif
                </div>

                {{-- Nome da categoria --}}
                <span class="text-xs text-center text-gray-700 group-hover:text-[#1a1a2e] font-medium leading-tight line-clamp-2 max-w-[72px]">
                    {{ $category->translation?->title ?? $category->slug }}
                </span>

            </a>
        @endforeach
    </div>

</section>
@endif

{{-- BANNERS --}}
@if($banners->isNotEmpty())
<section class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pb-10">

    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
        @foreach($banners->take(3) as $banner)
            <a href="{{ $banner->url ?? '#' }}"
               class="block rounded-xl overflow-hidden shadow hover:shadow-md transition group">
                @if($banner->img)
                    <img
                        src="{{ $banner->img }}"
                        alt="{{ $banner->translation?->title ?? '' }}"
                        class="w-full h-40 object-cover group-hover:scale-105 transition-transform duration-300"
                        loading="lazy"
                    >
                @else
                    <div class="w-full h-40 bg-gradient-to-r from-[#1a1a2e] to-[#23e5db]/50 flex items-center justify-center">
                        <span class="text-white font-semibold text-lg">{{ $banner->translation?->title ?? 'Promoção' }}</span>
                    </div>
                @endif
            </a>
        @endforeach
    </div>

</section>
@endif

@endsection
