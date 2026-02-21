<?php
declare(strict_types=1);

namespace App\Addons\AdsPackage\Models;

use App\Models\Product;
use Eloquent;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

/**
 * @property int $id
 * @property int $user_ads_package_id
 * @property int $product_id
 * @property \Carbon\Carbon|null $expired_at
 * @property int $input
 */
class ProductAdsPackage extends Model
{
    protected $guarded = ['id'];

    protected $casts = [
        'expired_at' => 'datetime',
    ];

    public function userAdsPackage(): BelongsTo
    {
        return $this->belongsTo(UserAdsPackage::class, 'user_ads_package_id');
    }

    public function product(): BelongsTo
    {
        return $this->belongsTo(Product::class);
    }
}
