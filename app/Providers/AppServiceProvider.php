<?php
declare(strict_types=1);

namespace App\Providers;

use App\Models\Settings;
use Illuminate\Support\Facades\View;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     *
     * @return void
     */
    public function register(): void
    {
//       if ($this->app->environment('local')) {
//           $this->app->register(\Laravel\Telescope\TelescopeServiceProvider::class);
//           $this->app->register(TelescopeServiceProvider::class);
//       }
    }

    /**
     * Bootstrap any application services.
     *
     * @return void
     */
    public function boot(): void
    {
        View::composer('partials.*', function ($view) {
            try {
                $settings = Settings::whereIn('key', ['logo', 'favicon', 'title'])
                    ->pluck('value', 'key');

                $imgHost = rtrim((string) config('app.img_host'), '/');

                foreach (['logo', 'favicon'] as $imgKey) {
                    $val = $settings->get($imgKey);

                    if (!empty($val) && !str_starts_with($val, 'http')) {
                        $settings[$imgKey] = $imgHost . '/' . ltrim($val, '/');
                    }
                }
            } catch (\Throwable) {
                $settings = collect();
            }

            $view->with('siteSettings', $settings);
        });
    }
}
