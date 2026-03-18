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
        $query     = $request->input('q', '');
        $cityName  = $request->input('city', '');
        $categoryId = $request->input('category', '');
        $priceMin  = $request->input('price_min', '');
        $priceMax  = $request->input('price_max', '');
        $sort      = $request->input('sort', 'new');

        $categoryIdFilter = is_numeric($categoryId) ? (int) $categoryId : null;
        $priceMinFilter   = is_numeric($priceMin) ? (float) $priceMin : null;
        $priceMaxFilter   = is_numeric($priceMax) ? (float) $priceMax : null;

        if ($priceMinFilter !== null && $priceMaxFilter !== null && $priceMinFilter > $priceMaxFilter) {
            [$priceMinFilter, $priceMaxFilter] = [$priceMaxFilter, $priceMinFilter];
        }

        $cityId = null;
        if ($cityName && $cityName !== 'Todo o país') {
            $cityId = City::whereHas('translations', fn($q) => $q->where('title', $cityName))
                ->value('id');
        }

        $products = Product::where('status', Product::PUBLISHED)
            ->where('active', true)
            ->with(['translation', 'city.translations', 'area.translations', 'category.translation'])
            ->when($query, fn($q) => $q->whereHas('translation', fn($q) => $q->where('title', 'like', "%{$query}%")))
            ->when($cityId, fn($q) => $q->where('city_id', $cityId))
            ->when($categoryIdFilter, function ($q) use ($categoryIdFilter) {
                $category = Category::with('children:id,parent_id')->select(['id'])->find($categoryIdFilter);
                $ids = array_merge([$categoryIdFilter], $category?->children?->pluck('id')?->toArray() ?? []);
                $q->whereIn('category_id', $ids);
            })
            ->when($priceMinFilter !== null, fn($q) => $q->where('price', '>=', $priceMinFilter))
            ->when($priceMaxFilter !== null, fn($q) => $q->where('price', '<=', $priceMaxFilter))
            ->when($sort, function ($q) use ($sort) {
                match ($sort) {
                    'old'        => $q->orderBy('created_at'),
                    'price_asc'  => $q->orderBy('price'),
                    'price_desc' => $q->orderByDesc('price'),
                    'views'      => $q->orderByDesc('views_count'),
                    default      => $q->latest(),
                };
            })
            ->paginate(16)
            ->withQueryString();

        $cities = City::active()
            ->with('translations')
            ->get()
            ->map(fn($city) => $city->translations->first()?->title)
            ->filter()
            ->values();

        $categories = Category::where('type', Category::MAIN)
            ->where('active', true)
            ->with('translation')
            ->orderBy('id')
            ->get();

        $currency = Currency::currenciesList()->firstWhere('default', true);

        return view('web.search', compact('products', 'query', 'cityName', 'cities', 'categories', 'categoryId', 'priceMin', 'priceMax', 'sort', 'currency'));
    }
}
