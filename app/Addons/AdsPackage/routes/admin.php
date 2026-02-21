<?php

use App\Addons\AdsPackage\Controllers\Admin\AdsPackageController;
use Illuminate\Support\Facades\Route;

Route::get('ads-packages', [AdsPackageController::class, 'index']);
Route::post('ads-packages', [AdsPackageController::class, 'store']);
Route::get('ads-packages/{id}', [AdsPackageController::class, 'show']);
Route::put('ads-packages/{id}', [AdsPackageController::class, 'update']);
Route::delete('ads-packages/delete', [AdsPackageController::class, 'destroy']);
Route::get('ads-package/{id}/active', [AdsPackageController::class, 'setActive']);
