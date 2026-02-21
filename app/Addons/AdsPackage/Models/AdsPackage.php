<?php
declare(strict_types=1);

namespace App\Addons\AdsPackage\Models;

use App\Models\Category;
use Eloquent;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;

/**
 * @property int $id
 * @property int|null $category_id
 * @property bool $active
 * @property int $count
 * @property string $time_type
 * @property int $time
 * @property float $price
 * @property Category|null $category
 * @property AdsPackageTranslation|null $translation
 * @property \Illuminate\Database\Eloquent\Collection|AdsPackageTranslation[] $translations
 * @method static Builder|self active()
 */
class AdsPackage extends Model
{
    public const TYPES = ['minute', 'hour', 'day', 'month', 'year'];

    protected $guarded = ['id'];

    protected $casts = [
        'active' => 'bool',
    ];

    public function category(): BelongsTo
    {
        return $this->belongsTo(Category::class);
    }

    public function translations(): HasMany
    {
        return $this->hasMany(AdsPackageTranslation::class);
    }

    public function translation(): HasOne
    {
        return $this->hasOne(AdsPackageTranslation::class);
    }

    public function scopeActive(Builder $query): Builder
    {
        return $query->where('active', true);
    }
}
