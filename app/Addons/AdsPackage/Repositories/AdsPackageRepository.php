<?php
declare(strict_types=1);

namespace App\Addons\AdsPackage\Repositories;

use App\Addons\AdsPackage\Models\AdsPackage;
use App\Models\Language;
use App\Repositories\CoreRepository;
use Illuminate\Contracts\Pagination\LengthAwarePaginator;
use Illuminate\Database\Eloquent\Model;

class AdsPackageRepository extends CoreRepository
{
    protected function getModelClass(): string
    {
        return AdsPackage::class;
    }

    public function paginate(array $filter): LengthAwarePaginator
    {
        /** @var AdsPackage $model */
        $model = $this->model();

        return $model
            ->with([
                'translation' => fn($q) => $q->where('locale', $this->language),
                'category' => fn($q) => $q->select('id', 'uuid'),
                'category.translation' => fn($q) => $q->where('locale', $this->language)->select('id', 'category_id', 'locale', 'title'),
            ])
            ->when(data_get($filter, 'active'), fn($q, $v) => $q->where('active', $v))
            ->when(data_get($filter, 'search'), function ($q, $search) {
                $q->whereHas('translations', fn($q) => $q->where('title', 'like', "%$search%"));
            })
            ->orderBy(data_get($filter, 'column', 'id'), data_get($filter, 'sort', 'desc'))
            ->paginate(data_get($filter, 'perPage', 10));
    }

    public function show(AdsPackage $model): AdsPackage
    {
        return $model->load([
            'translations',
            'translation' => fn($q) => $q->where('locale', $this->language),
            'category',
            'category.translation' => fn($q) => $q->where('locale', $this->language),
        ]);
    }
}
