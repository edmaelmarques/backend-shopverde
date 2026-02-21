<?php
declare(strict_types=1);

namespace App\Addons\AdsPackage\Models;

use App\Models\Transaction;
use App\Models\User;
use App\Traits\Payable;
use Eloquent;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasOne;

/**
 * @property int $id
 * @property int $ads_package_id
 * @property int|null $user_id
 * @property int|null $category_id
 * @property int $count
 * @property string $time_type
 * @property int $time
 * @property float $price
 */
class UserAdsPackage extends Model
{
    use Payable;

    protected $guarded = ['id'];

    public function adsPackage(): BelongsTo
    {
        return $this->belongsTo(AdsPackage::class, 'ads_package_id');
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    public function createTransaction(array $data): Transaction
    {
        return $this->transaction()->create($data);
    }
}
