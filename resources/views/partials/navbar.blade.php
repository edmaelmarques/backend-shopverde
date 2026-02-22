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
                        <span class="text-[#23e5db]">{{ Str::before($siteSettings->get('title', 'Venda'), 'verde') ?: 'Venda' }}</span><span class="text-slate-900">Verde</span>
                    </span>
                @endif
            </a>

            {{-- Nav direita --}}
            <nav class="flex items-center gap-1 sm:gap-3">

                {{-- Chat --}}
                <a href="#" class="flex items-center gap-1.5 px-3 py-2 rounded hover:bg-slate-100 transition text-sm font-medium">
                    <svg xmlns="http://www.w3.org/2000/svg" class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.77 9.77 0 01-4-.84L3 20l1.09-3.27A7.96 7.96 0 013 12c0-4.418 4.03-8 9-8s9 3.582 9 8z"/>
                    </svg>
                    <span class="hidden sm:inline">Chat</span>
                </a>

                {{-- Favoritos --}}
                <a href="#" class="flex items-center gap-1.5 px-3 py-2 rounded hover:bg-slate-100 transition text-sm font-medium">
                    <svg xmlns="http://www.w3.org/2000/svg" class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z"/>
                    </svg>
                    <span class="hidden sm:inline">Favoritos</span>
                </a>

                {{-- Notificações --}}
                <a href="#" class="relative flex items-center px-3 py-2 rounded hover:bg-slate-100 transition">
                    <svg xmlns="http://www.w3.org/2000/svg" class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M15 17h5l-1.405-1.405A2.032 2.032 0 0118 14.158V11a6 6 0 00-5-5.917V4a1 1 0 10-2 0v1.083A6 6 0 006 11v3.159c0 .538-.214 1.055-.595 1.437L4 17h5m6 0v1a3 3 0 11-6 0v-1m6 0H9"/>
                    </svg>
                </a>

                {{-- Minha Conta --}}
                <a href="#" class="hidden md:flex items-center gap-1.5 px-3 py-2 rounded hover:bg-slate-100 transition text-sm font-medium">
                    <svg xmlns="http://www.w3.org/2000/svg" class="w-5 h-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
                    </svg>
                    A minha conta
                </a>

                {{-- Anunciar --}}
                <a href="#" class="ml-1 bg-[#23e5db] hover:bg-[#1bcec4] text-[#1a1a2e] font-bold text-sm px-4 py-2 rounded transition whitespace-nowrap">
                    + Anunciar
                </a>

            </nav>
        </div>
    </div>
</header>
