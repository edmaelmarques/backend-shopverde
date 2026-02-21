<?php
declare(strict_types=1);

namespace App\Addons\AdsPackage\Resources;

use App\Http\Resources\CategoryResource;
use App\Http\Resources\TranslationResource;
use App\Addons\AdsPackage\Models\AdsPackage;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class AdsPackageResource extends JsonResource
{
    public function toArray($request): array
    {
        /** @var AdsPackage|JsonResource $this */
        $locales = $this->relationLoaded('translations')
            ? $this->translations->pluck('locale')->toArray()
            : null;

        return [
            'id'         => $this->id,
            'active'     => (bool) $this->active,
            'count'      => $this->count,
            'time_type'  => $this->time_type,
            'time'       => $this->time,
            'price'      => (float) $this->price,
            'category_id' => $this->category_id,
            'translation' => TranslationResource::make($this->whenLoaded('translation')),
            'translations' => TranslationResource::collection($this->whenLoaded('translations')),
            'locales'    => $locales,
            'category'   => CategoryResource::make($this->whenLoaded('category')),
        ];
    }
}
