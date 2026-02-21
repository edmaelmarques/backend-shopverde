<?php
declare(strict_types=1);

namespace App\Addons\AdsPackage\Models;

use Eloquent;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;

/**
 * @property int $id
 * @property int $ads_package_id
 * @property string $locale
 * @property string $title
 * @property string $description
 * @property string $button_text
 */
class AdsPackageTranslation extends Model
{
    protected $guarded = ['id'];

    public $timestamps = false;

    public function adsPackage(): \Illuminate\Database\Eloquent\Relations\BelongsTo
    {
        return $this->belongsTo(AdsPackage::class);
    }
}
