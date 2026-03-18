@extends('layouts.web')

@section('title', 'Pesquisa — ' . config('app.name', 'VendaVerde'))

@section('content')

{{-- SEARCH BAR --}}
<x-search-bar
    :cities="$cities"
    :query="$query"
    :city="$cityName ?: 'Todo o país'"
    :category="$categoryId"
    :price-min="$priceMin"
    :price-max="$priceMax"
    :sort="$sort"
/>

{{-- RESULTADOS --}}
<section class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10">

    {{-- Filtros --}}
    <div class="mb-6">
        <h3 class="text-sm font-semibold text-gray-900 mb-2">Filtros</h3>
        <x-search-filters
            :query="$query"
            :city="$cityName ?: 'Todo o país'"
            :categories="$categories"
            :category-id="$categoryId"
            :price-min="$priceMin"
            :price-max="$priceMax"
            :sort="$sort"
            :currency="$currency"
        />
    </div>

    {{-- Cabeçalho --}}
    <div class="flex items-center justify-between mb-6">
        <div>
            <h2 class="text-xl font-bold text-gray-900">
                @if($query || ($cityName && $cityName !== 'Todo o país'))
                    Resultados para
                    @if($query) "<span class='text-[#23e5db]'>{{ $query }}</span>"@endif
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
