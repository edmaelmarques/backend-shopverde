@props(['product'])

@php
    use App\Models\Currency;

    $title    = $product->translation?->title ?? $product->slug;
    $price    = $product->price;
    $city     = $product->city?->translation?->title ?? $product->city?->translations->first()?->title;
    $area     = $product->area?->translation?->title ?? $product->area?->translations->first()?->title;
    $location = collect([$city, $area])->filter()->implode(', ');
    $ago      = $product->created_at?->diffForHumans();

    $currency = Currency::currenciesList()->firstWhere('default', true);
    $symbol   = $currency?->symbol ?: ($currency?->title ?? '');
    $position = $currency?->position ?? 'after';
    $formatted = number_format($price, 0, ',', '.');
    $priceFormatted = $position === 'before' ? $symbol . ' ' . $formatted : $formatted . ' ' . $symbol;
@endphp

<a href="#" class="group flex flex-col bg-white rounded-xl overflow-hidden shadow-sm hover:shadow-md transition-shadow border border-gray-100">

    {{-- Imagem --}}
    <div class="relative h-64 bg-gray-100 overflow-hidden">
        @if($product->img)
            <img
                src="{{ $product->img }}"
                alt="{{ $title }}"
                class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                loading="lazy"
            >
        @else
            <div class="w-full h-full flex items-center justify-center">
                <svg xmlns="http://www.w3.org/2000/svg" class="w-10 h-10 text-gray-300" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                </svg>
            </div>
        @endif

        {{-- Botão favorito --}}
        <button
            type="button"
            class="absolute top-2 right-2 w-8 h-8 rounded-full bg-white/80 hover:bg-white flex items-center justify-center shadow transition"
            @click.prevent
            x-data="{ liked: false }"
            @click="liked = !liked"
            :title="liked ? 'Remover dos favoritos' : 'Adicionar aos favoritos'"
        >
            <svg xmlns="http://www.w3.org/2000/svg" class="w-4 h-4 transition" viewBox="0 0 24 24" stroke-width="1.8"
                :fill="liked ? '#23e5db' : 'none'"
                :stroke="liked ? '#23e5db' : 'currentColor'"
                :class="liked ? '' : 'text-gray-500'">
                <path stroke-linecap="round" stroke-linejoin="round" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"/>
            </svg>
        </button>
    </div>

    {{-- Conteúdo --}}
    <div class="p-6 flex flex-col gap-3 flex-1">

        {{-- Preço + data --}}
        <div class="flex items-center justify-between gap-2">
            <span class="font-bold text-gray-900 text-xl">
                @if($price > 0)
                    {{ $priceFormatted }}
                @else
                    <span class="text-gray-400 font-normal text-sm">Preço a combinar</span>
                @endif
            </span>
            @if($ago)
                <span class="text-sm text-gray-400 shrink-0">{{ $ago }}</span>
            @endif
        </div>

        {{-- Título --}}
        <p class="text-lg text-gray-800 font-semibold line-clamp-2 leading-snug">{{ $title }}</p>

        {{-- Localização --}}
        @if($location)
            <p class="text-sm text-gray-400 truncate flex items-center gap-1 mt-auto pt-2">
                <svg xmlns="http://www.w3.org/2000/svg" class="w-4 h-4 shrink-0" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M17.657 16.657L13.414 20.9a2 2 0 01-2.828 0l-4.243-4.243a8 8 0 1111.314 0z"/>
                    <path stroke-linecap="round" stroke-linejoin="round" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                </svg>
                {{ $location }}
            </p>
        @endif

    </div>
</a>
