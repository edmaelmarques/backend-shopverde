<header class="bg-white text-slate-900 sticky top-0 z-50">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between h-[75px]">

            {{-- Logo --}}
            <a href="{{ route('home') }}" class="flex items-center gap-2 shrink-0">
                @if($siteSettings->get('logo') || $siteSettings->get('favicon'))
                    <img
                        src="{{ $siteSettings->get('logo') ?? $siteSettings->get('favicon') }}"
                        alt="{{ $siteSettings->get('title', config('app.name')) }}"
                        class="h-9 w-auto object-contain"
                    >
                @else
                    <span class="text-2xl font-extrabold tracking-tight">
                        <span class="text-[#23e5db]">Venda</span><span class="text-slate-900">Verde</span>
                    </span>
                @endif
            </a>

            {{-- Nav direita --}}
            <nav class="flex items-center gap-1 sm:gap-2">

                {{-- Chat --}}
                <x-nav-link href="#" label="Chat">
                    <x-slot name="icon">
                        <x-icons.chat />
                    </x-slot>
                </x-nav-link>

                {{-- Favoritos --}}
                <x-nav-link href="#" label="Favoritos">
                    <x-slot name="icon">
                        <x-icons.heart />
                    </x-slot>
                </x-nav-link>

                {{-- Notificações --}}
                <x-nav-link href="#" :hide-label="false">
                    <x-slot name="icon">
                        <x-icons.bell />
                    </x-slot>
                </x-nav-link>

                {{-- Minha Conta --}}
                <x-nav-link href="#" label="A minha conta" class="hidden md:flex">
                    <x-slot name="icon">
                        <x-icons.user />
                    </x-slot>
                </x-nav-link>

                {{-- Anunciar --}}
                <x-nav-link href="#" variant="primary">
                    + Anunciar
                </x-nav-link>

            </nav>
        </div>
    </div>
</header>
