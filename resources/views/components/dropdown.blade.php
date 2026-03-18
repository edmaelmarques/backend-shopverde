@props([
    'name'         => '',
    'options'      => [],
    'selected'     => '',
    'placeholder'  => 'Selecionar',
    'triggerClass' => null,
])

@php
    $selectedStr = (string) $selected;
    $displayLabel = $placeholder;
    foreach ($options as $val => $label) {
        if ((string) $val === $selectedStr && $selectedStr !== '') {
            $displayLabel = $label;
            break;
        }
    }
    $optionsJson = json_encode(
        collect($options)->map(fn($label, $val) => ['value' => (string) $val, 'label' => $label])->values()->all(),
        JSON_UNESCAPED_UNICODE
    );
@endphp

<div x-data="{
        open: false,
        value: '{{ addslashes($selectedStr) }}',
        label: '{{ addslashes($displayLabel) }}',
        options: {{ $optionsJson }},
        placeholder: '{{ addslashes($placeholder) }}',
        select(opt) {
            this.value = opt.value;
            this.label = opt.label;
            this.open = false;
            this.$dispatch('dropdown-change', { name: '{{ $name }}', value: opt.value });
        },
        get isPlaceholder() { return this.value === ''; }
     }"
     @click.outside="open = false"
     {{ $attributes->class(['relative']) }}>

    @if($name)
        <input type="hidden" name="{{ $name }}" x-model="value">
    @endif

    {{-- Trigger --}}
    @php
        $defaultTrigger = 'flex items-center gap-2 w-full rounded-xl border border-gray-200 bg-white px-8 py-2.5 text-sm transition hover:border-gray-300 focus:outline-none focus:ring-2 focus:ring-brand/40 focus:border-brand';
    @endphp
    <button type="button"
            @click="open = !open"
            class="{{ $triggerClass ?? $defaultTrigger }}">
        {{ $icon ?? '' }}
        <span x-text="label" class="flex-1 text-left truncate" :class="isPlaceholder ? 'text-gray-400' : 'text-gray-800'"></span>
        <x-icons.chevron-down class="w-4 h-4 text-gray-400 shrink-0 transition-transform duration-200" x-bind:class="open && 'rotate-180'" />
    </button>

    {{-- Panel --}}
    <div x-show="open"
         x-transition:enter="transition ease-out duration-150"
         x-transition:enter-start="opacity-0 -translate-y-1"
         x-transition:enter-end="opacity-100 translate-y-0"
         x-transition:leave="transition ease-in duration-100"
         x-transition:leave-start="opacity-100 translate-y-0"
         x-transition:leave-end="opacity-0 -translate-y-1"
         class="absolute px-3 left-0 right-0 top-full mt-1.5 z-50 rounded-xl bg-white border border-gray-100 shadow-lg
                py-1 max-h-60 overflow-y-auto
                [&::-webkit-scrollbar]:w-1 [&::-webkit-scrollbar-track]:bg-transparent
                [&::-webkit-scrollbar-thumb]:bg-gray-200/60 [&::-webkit-scrollbar-thumb]:rounded-full">
        <template x-for="opt in options" :key="opt.value">
            <button type="button"
                    @click="select(opt)"
                    class="flex items-center w-full px-3.5 py-2 text-sm text-left transition"
                    :class="opt.value === value
                        ? 'bg-brand/10 text-brand-dark font-medium'
                        : 'text-gray-700 hover:bg-gray-50'">
                <span x-text="opt.label" class="flex-1 truncate"></span>
                <svg x-show="opt.value === value" class="w-4 h-4 text-brand shrink-0 ml-2" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2.5">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M5 13l4 4L19 7"/>
                </svg>
            </button>
        </template>
    </div>
</div>
