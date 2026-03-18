@props([
    'query'      => '',
    'city'       => '',
    'categories' => [],
    'categoryId' => '',
    'priceMin'   => '',
    'priceMax'   => '',
    'sort'       => 'new',
    'currency'   => null,
])

@php
    $symbol   = $currency?->symbol ?? 'Db';
    $position = $currency?->position ?? 'after';
    $formatPrice = fn($val) => $position === 'before'
        ? $symbol . ' ' . number_format((float) $val, 0, ',', ' ')
        : number_format((float) $val, 0, ',', ' ') . ' ' . $symbol;

    $priceValues = ['0', '50', '100', '250', '500', '1000', '2500', '5000', '10000', '20000', '50000'];
    $priceRanges = ['' => 'Qualquer'];
    foreach ($priceValues as $value) {
        $priceRanges[$value] = $formatPrice($value);
    }

    $selectedCategoryId = (string) $categoryId;
    $selectedPriceMin   = (string) $priceMin;
    $selectedPriceMax   = (string) $priceMax;
    $selectedSort       = (string) $sort;

    $categoryOptions = ['' => 'Qualquer categoria'];
    foreach ($categories as $cat) {
        $categoryOptions[(string) $cat->id] = $cat->translation?->title ?? $cat->slug;
    }

    $sortOptions = [
        'new'       => 'Mais recentes',
        'old'       => 'Mais antigos',
        'price_asc' => 'Preço: menor a maior',
        'price_desc'=> 'Preço: maior a menor',
        'views'     => 'Mais vistos',
    ];
@endphp

<form action="{{ route('search') }}" method="GET"
      class="w-full"
      x-data="{
          priceMin: '{{ $selectedPriceMin }}',
          priceMax: '{{ $selectedPriceMax }}',
      }"
      @dropdown-change="
          const n = $event.detail.name;
          const v = $event.detail.value;
          if (n === 'price_min') priceMin = v;
          if (n === 'price_max') priceMax = v;
          if ((n === 'price_min' || n === 'price_max') && (priceMin === '' || priceMax === '')) {
              priceMin = ''; priceMax = '';
          }
          $nextTick(() => $el.submit());
      ">

    <input type="hidden" name="q" value="{{ $query }}">
    <input type="hidden" name="city" value="{{ $city }}">

    <div class="bg-white rounded-2xl border border-gray-100 shadow-sm p-4 sm:p-5">
        <div class="flex flex-wrap items-end gap-4 sm:gap-5">

            {{-- Categoria --}}
            <div class="flex flex-col gap-1.5 flex-1 min-w-[160px]">
                <label class="text-xs font-semibold uppercase tracking-wide text-gray-400">Categoria</label>
                <x-dropdown
                    name="category"
                    :options="$categoryOptions"
                    :selected="$selectedCategoryId"
                    placeholder="Qualquer categoria"
                />
            </div>

            {{-- Preço --}}
            <div class="flex flex-col gap-1.5 flex-1 min-w-[200px] sm:min-w-[280px]">
                <label class="text-xs font-semibold uppercase tracking-wide text-gray-400">Preço</label>
                <div class="flex items-center gap-2">
                    <x-dropdown
                        name="price_min"
                        :options="$priceRanges"
                        :selected="$selectedPriceMin"
                        placeholder="De"
                        class="flex-1 min-w-0"
                    />
                    <span class="text-xs font-medium text-gray-300 uppercase tracking-wider shrink-0 px-1">até</span>
                    <x-dropdown
                        name="price_max"
                        :options="$priceRanges"
                        :selected="$selectedPriceMax"
                        placeholder="Até"
                        class="flex-1 min-w-0"
                    />
                </div>
            </div>

            {{-- Ordenar por --}}
            <div class="flex flex-col gap-1.5 flex-1 min-w-[160px]">
                <label class="text-xs font-semibold uppercase tracking-wide text-gray-400">Ordenar por</label>
                <x-dropdown
                    name="sort"
                    :options="$sortOptions"
                    :selected="$selectedSort"
                    placeholder="Ordenar"
                />
            </div>

        </div>
    </div>
</form>
