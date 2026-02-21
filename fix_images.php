<?php

use Illuminate\Support\Facades\DB;

require __DIR__ . '/vendor/autoload.php';

$app = require_once __DIR__ . '/bootstrap/app.php';

$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);

$kernel->bootstrap();

echo "Updating galleries...\n";
$affected = DB::table('galleries')->update(['path' => DB::raw("REPLACE(path, 'https://backend.test/', 'http://192.168.1.161:8000/')")]);
echo "Updated galleries: $affected\n";

// Verificar e atualizar users se necessário
$affectedUsers = DB::table('users')->whereNotNull('img')->update(['img' => DB::raw("REPLACE(img, 'https://backend.test/', 'http://192.168.1.161:8000/')")]);
echo "Updated users: $affectedUsers\n";

// Verificar e atualizar products se necessário
$affectedProducts = DB::table('products')->whereNotNull('img')->update(['img' => DB::raw("REPLACE(img, 'https://backend.test/', 'http://192.168.1.161:8000/')")]);
echo "Updated products: $affectedProducts\n";
