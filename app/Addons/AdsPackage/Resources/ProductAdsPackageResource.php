<?php
declare(strict_types=1);

namespace App\Addons\AdsPackage\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class ProductAdsPackageResource extends JsonResource
{
    /**
     * Transform the resource into an array.
     *
     * @param Request $request
     * @return array
     */
    public function toArray($request): array
    {
        return [
            'id'          => $this->when($this->id, $this->id),
            'product_id'   => $this->when($this->product_id, $this->product_id),
            'expired_at'   => $this->when($this->expired_at, $this->expired_at?->format('Y-m-d H:i:s') . 'Z'),
            'user_ads_package' => $this->whenLoaded('userAdsPackage', fn() => [
                'id'              => $this->userAdsPackage?->id,
                'ads_package_id'  => $this->userAdsPackage?->ads_package_id,
                'count'           => $this->userAdsPackage?->count,
                'ads_package'     => $this->when(
                    $this->relationLoaded('userAdsPackage') && $this->userAdsPackage?->relationLoaded('adsPackage'),
                    fn() => [
                        'id'           => $this->userAdsPackage?->adsPackage?->id,
                        'translation'  => $this->userAdsPackage?->adsPackage?->translation ? [
                            'id'     => $this->userAdsPackage->adsPackage->translation->id ?? null,
                            'locale' => $this->userAdsPackage->adsPackage->translation->locale ?? null,
                            'title'  => $this->userAdsPackage->adsPackage->translation->title ?? null,
                        ] : null,
                    ]
                ),
            ]),
        ];
    }
}
