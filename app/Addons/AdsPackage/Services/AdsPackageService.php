<?php
declare(strict_types=1);

namespace App\Addons\AdsPackage\Services;

use App\Addons\AdsPackage\Models\AdsPackage;
use App\Helpers\ResponseError;
use App\Repositories\CoreRepository;
use App\Traits\SetTranslations;
use Illuminate\Support\Facades\DB;
use Throwable;

class AdsPackageService extends CoreRepository
{
    use SetTranslations;

    protected function getModelClass(): string
    {
        return AdsPackage::class;
    }

    public function create(array $data): array
    {
        try {
            $adsPackage = DB::transaction(function () use ($data) {
                /** @var AdsPackage $adsPackage */
                $adsPackage = $this->model()->create([
                    'category_id' => data_get($data, 'category_id'),
                    'count'       => (int) data_get($data, 'count', 0),
                    'time_type'   => (string) data_get($data, 'time_type', 'day'),
                    'time'        => (int) data_get($data, 'time', 0),
                    'price'       => (float) data_get($data, 'price', 0),
                    'active'      => (bool) data_get($data, 'active', false),
                ]);
                $this->setTranslations($adsPackage, $data);
                return $adsPackage;
            });
            return ['status' => true, 'code' => ResponseError::NO_ERROR, 'data' => $adsPackage];
        } catch (Throwable $e) {
            $this->error($e);
            return ['status' => false, 'code' => ResponseError::ERROR_501, 'message' => $e->getMessage()];
        }
    }

    public function update(AdsPackage $adsPackage, array $data): array
    {
        try {
            DB::transaction(function () use ($adsPackage, $data) {
                $adsPackage->update([
                    'category_id' => data_get($data, 'category_id'),
                    'count'       => (int) data_get($data, 'count', 0),
                    'time_type'   => (string) data_get($data, 'time_type', 'day'),
                    'time'        => (int) data_get($data, 'time', 0),
                    'price'       => (float) data_get($data, 'price', 0),
                    'active'      => (bool) data_get($data, 'active', false),
                ]);
                $this->setTranslations($adsPackage, $data);
            });
            return ['status' => true, 'code' => ResponseError::NO_ERROR, 'data' => $adsPackage->fresh()];
        } catch (Throwable $e) {
            $this->error($e);
            return ['status' => false, 'code' => ResponseError::ERROR_400, 'message' => $e->getMessage()];
        }
    }

    public function delete(array $ids = []): void
    {
        foreach ($this->model()->whereIn('id', $ids)->get() as $adsPackage) {
            $adsPackage->translations()->delete();
            $adsPackage->delete();
        }
    }
}
