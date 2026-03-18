@extends('layouts.web')

@section('title', 'Comprar e Vender — ' . config('app.name', 'VendaVerde'))

@section('content')

{{-- SEARCH BAR --}}
<x-search-bar :cities="$cities" />

{{-- CATEGORIAS PRINCIPAIS --}}
@if($categories->isNotEmpty())
<section class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10">

    <h2 class="text-2xl font-bold text-gray-900 text-center mb-8">Principais Categorias</h2>

    <div class="grid grid-cols-4 sm:grid-cols-6 md:grid-cols-8 lg:grid-cols-9 gap-4">
        @foreach($categories as $category)
            <a href="#"
               class="flex flex-col items-center gap-2 group">

                {{-- Círculo com imagem ou ícone fallback --}}
                <div class="w-20 h-20 rounded-full bg-gray-100 group-hover:bg-[#23e5db]/20 border-2 border-transparent group-hover:border-[#23e5db] transition-all overflow-hidden flex items-center justify-center shadow-sm">
                    @if($category->img)
                        <img
                            src="{{ $category->img }}"
                            alt="{{ $category->translation?->title ?? $category->slug }}"
                            class="w-full h-full object-cover"
                            loading="lazy"
                        >
                    @endif
                </div>

                {{-- Nome da categoria --}}
                <span class="text-sm text-center text-gray-700 group-hover:text-[#1a1a2e] font-semibold leading-tight line-clamp-4 max-w-[90px]">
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

{{-- NOVOS ANÚNCIOS --}}
@if($newProducts->isNotEmpty())
<section class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10">

    <div class="flex items-center justify-between mb-6">
        <h2 class="text-xl font-bold text-gray-900">Novos Anúncios</h2>
        <a href="#" class="text-sm font-medium text-[#23e5db] hover:underline">Ver todos</a>
    </div>

    <div class="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 gap-5 sm:gap-6">
        @foreach($newProducts as $product)
            <x-product-card :product="$product" />
        @endforeach
    </div>

</section>
@endif

{{-- ANÚNCIOS EM DESTAQUE --}}
@if($featuredProducts->isNotEmpty())
<section class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10 border-t border-gray-100">

    <div class="flex items-center justify-between mb-6">
        <h2 class="text-xl font-bold text-gray-900">Mais Vistos</h2>
        <a href="#" class="text-sm font-medium text-[#23e5db] hover:underline">Ver todos</a>
    </div>

    <div class="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 gap-5 sm:gap-6">
        @foreach($featuredProducts as $product)
            <x-product-card :product="$product" />
        @endforeach
    </div>

</section>
@endif

@endsection
