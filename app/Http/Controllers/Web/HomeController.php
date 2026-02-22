<?php
declare(strict_types=1);

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\Banner;
use App\Models\Category;
use App\Models\Language;
use Illuminate\View\View;

class HomeController extends Controller
{
    public function index(): View
    {
        $locale = Language::where('default', 1)->first()?->locale ?? app()->getLocale();

        $categories = Category::where('type', Category::MAIN)
            ->where('active', true)
            ->with(['translation' => fn($q) => $q->where('locale', $locale)])
            ->get();

        $banners = Banner::where('active', true)
            ->with(['translation' => fn($q) => $q->where('locale', $locale)])
            ->get();

        return view('web.home', compact('categories', 'banners', 'locale'));
    }
}
