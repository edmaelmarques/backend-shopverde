@props([
    'href'        => '#',
    'label'       => null,
    'active'      => false,
    'hideLabel'   => true,
    'variant'     => 'default',  // 'default' | 'primary'
])

@php
    $isActive  = $active || request()->url() === url($href);

    $baseClass = match($variant) {
        'primary' => 'ml-1 bg-[#23e5db] hover:bg-[#1bcec4] text-[#1a1a2e] font-bold text-sm px-4 py-2 rounded transition whitespace-nowrap',
        default   => 'flex items-center gap-1.5 px-3 py-2 rounded transition text-sm font-medium '
                     . ($isActive ? 'text-[#23e5db] bg-slate-50' : 'hover:bg-slate-100 text-slate-700'),
    };
@endphp

<a href="{{ $href }}" {{ $attributes->merge(['class' => $baseClass]) }}>
    @if(isset($icon))
        <span class="flex items-center">{{ $icon }}</span>
    @endif

    @if($label)
        <span @class(['hidden sm:inline' => $hideLabel])>{{ $label }}</span>
    @endif

    {{ $slot }}
</a>
