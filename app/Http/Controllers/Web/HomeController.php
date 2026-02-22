<?php
declare(strict_types=1);

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Banner;
use App\Models\Category;
use App\Models\Product;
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

        return view('web.home', compact('categories', 'banners', 'newProducts', 'featuredProducts'));
    }
}
