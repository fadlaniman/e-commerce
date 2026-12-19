<?php

use App\Http\Controllers\BannerController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\LoginController;
use App\Http\Controllers\OrderController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\UserController;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "web" middleware group. Make something great!
|
*/

Route::get('/', function () {
    return redirect('auth');
});

Route::get('/dashboard', function () {
    return view('pages.dashboard');
});

Route::controller(LoginController::class)->group(function () {
    Route::get('auth', 'index')->name('auth.index');
    Route::post('auth.login', 'login')->name('auth.login');
    Route::post('auth.logout', 'logout')->name('auth.logout')->middleware('auth');
});

Route::resource('products', ProductController::class)->middleware('auth');
Route::resource('categories', CategoryController::class)->middleware('auth');
Route::resource('users', UserController::class)->middleware('auth');
Route::resource('dashboard', DashboardController::class)->middleware('auth');
Route::resource('orders', OrderController::class)->middleware('auth');
Route::resource('banners', BannerController::class)->middleware('auth');


Route::get('orders.invoice', [OrderController::class, 'exportPDF'])->name('orders.invoice');
