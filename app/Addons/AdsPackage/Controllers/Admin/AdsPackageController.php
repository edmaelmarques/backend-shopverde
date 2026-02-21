<?php
declare(strict_types=1);

namespace App\Addons\AdsPackage\Controllers\Admin;

use App\Addons\AdsPackage\Models\AdsPackage;
use App\Addons\AdsPackage\Repositories\AdsPackageRepository;
use App\Addons\AdsPackage\Resources\AdsPackageResource;
use App\Addons\AdsPackage\Services\AdsPackageService;
use App\Helpers\ResponseError;
use App\Http\Controllers\API\v1\Dashboard\Admin\AdminBaseController;
use App\Http\Requests\Ads\StoreRequest;
use App\Http\Requests\FilterParamsRequest;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Resources\Json\AnonymousResourceCollection;

class AdsPackageController extends AdminBaseController
{
    public function __construct(
        private AdsPackageRepository $repository,
        private AdsPackageService $service
    ) {
        parent::__construct();
    }

    public function index(FilterParamsRequest $request): AnonymousResourceCollection
    {
        $packages = $this->repository->paginate($request->all());
        return AdsPackageResource::collection($packages);
    }

    public function store(StoreRequest $request): JsonResponse
    {
        $result = $this->service->create($request->validated());

        if (!data_get($result, 'status')) {
            return $this->onErrorResponse($result);
        }

        return $this->successResponse(
            __('errors.' . ResponseError::RECORD_WAS_SUCCESSFULLY_CREATED, locale: $this->language),
            AdsPackageResource::make(data_get($result, 'data'))
        );
    }

    public function show(int $id): JsonResponse
    {
        $package = AdsPackage::find($id);
        if (!$package) {
            return $this->onErrorResponse(['code' => ResponseError::ERROR_404, 'message' => 'Not found']);
        }
        $package = $this->repository->show($package);
        return $this->successResponse(
            __('errors.' . ResponseError::NO_ERROR, locale: $this->language),
            AdsPackageResource::make($package)
        );
    }

    public function update(StoreRequest $request, int $id): JsonResponse
    {
        $package = AdsPackage::find($id);
        if (!$package) {
            return $this->onErrorResponse(['code' => ResponseError::ERROR_404, 'message' => 'Not found']);
        }
        $result = $this->service->update($package, $request->validated());

        if (!data_get($result, 'status')) {
            return $this->onErrorResponse($result);
        }

        return $this->successResponse(
            __('errors.' . ResponseError::RECORD_WAS_SUCCESSFULLY_UPDATED, locale: $this->language),
            AdsPackageResource::make(data_get($result, 'data'))
        );
    }

    public function destroy(FilterParamsRequest $request): JsonResponse
    {
        $ids = $request->input('ids', []);
        if (empty($ids)) {
            return $this->onErrorResponse(['code' => ResponseError::ERROR_404, 'message' => 'No ids']);
        }
        $this->service->delete($ids);
        return $this->successResponse(
            __('errors.' . ResponseError::RECORD_WAS_SUCCESSFULLY_DELETED, locale: $this->language),
            []
        );
    }

    public function setActive(int $id): JsonResponse
    {
        $package = AdsPackage::find($id);
        if (!$package) {
            return $this->onErrorResponse(['code' => ResponseError::ERROR_404, 'message' => 'Not found']);
        }
        $package->update(['active' => !$package->active]);
        return $this->successResponse(
            __('errors.' . ResponseError::RECORD_WAS_SUCCESSFULLY_UPDATED, locale: $this->language),
            AdsPackageResource::make($package->fresh())
        );
    }
}
