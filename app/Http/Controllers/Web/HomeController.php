<?php
declare(strict_types=1);

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Banner;
use App\Models\Category;
use App\Models\City;
use App\Models\Currency;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\View\View;

class HomeController extends Controller
{
    public function index(): View
    {
        $categories = Category::where('type', Category::MAIN)
            ->where('active', true)
            ->with('translation')
            ->get();

        $banners = Banner::where('active', true)
            ->with('translation')
            ->get();

        $productWith = ['translation', 'city.translations', 'area.translations'];

        $newProducts = Product::where('status', Product::PUBLISHED)
            ->where('active', true)
            ->with($productWith)
            ->latest()
            ->limit(8)
            ->get();

        $featuredProducts = Product::where('status', Product::PUBLISHED)
            ->where('active', true)
            ->with($productWith)
            ->orderByDesc('views_count')
            ->limit(8)
            ->get();

        $cities = City::active()
            ->with('translations')
            ->get()
            ->map(fn($city) => $city->translations->first()?->title)
            ->filter()
            ->values();

        return view('web.home', compact('categories', 'banners', 'newProducts', 'featuredProducts', 'cities'));
    }

    public function search(Request $request): View
    {
        $query    = $request->input('q', '');
        $cityName = $request->input('city', '');

        $cityId = null;
        if ($cityName && $cityName !== 'Todo o país') {
            $cityId = City::whereHas('translations', fn($q) => $q->where('title', $cityName))
                ->value('id');
        }

        $products = Product::where('status', Product::PUBLISHED)
            ->where('active', true)
            ->with(['translation', 'city.translations', 'area.translations'])
            ->when($query, fn($q) => $q->whereHas('translation', fn($q) => $q->where('title', 'like', "%{$query}%")))
            ->when($cityId, fn($q) => $q->where('city_id', $cityId))
            ->latest()
            ->paginate(16)
            ->withQueryString();

        $cities = City::active()
            ->with('translations')
            ->get()
            ->map(fn($city) => $city->translations->first()?->title)
            ->filter()
            ->values();

        return view('web.search', compact('products', 'query', 'cityName', 'cities'));
    }
}
