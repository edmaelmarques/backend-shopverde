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
                <x-icons.image class="w-10 h-10 text-gray-300" />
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
            <x-icons.heart
                class="w-4 h-4 transition"
                x-bind:fill="liked ? '#23e5db' : 'none'"
                x-bind:stroke="liked ? '#23e5db' : 'currentColor'"
                x-bind:class="liked ? '' : 'text-gray-500'"
            />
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
                <x-icons.location class="w-4 h-4 shrink-0" />
                {{ $location }}
            </p>
        @endif

    </div>
</a>
