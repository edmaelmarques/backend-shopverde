<?php
declare(strict_types=1);

namespace App\Traits;

trait HasImgUrl
{
    public function getImgAttribute($value): ?string
    {
        if (empty($value)) {
            return null;
        }

        if (str_starts_with($value, 'http')) {
            return $value;
        }

        return rtrim((string) config('app.img_host'), '/') . '/' . ltrim($value, '/');
    }

    public function setImgAttribute($value): void
    {
        $this->attributes['img'] = $value
            ? str_replace((string) config('app.img_host'), '', $value)
            : null;
    }
}
