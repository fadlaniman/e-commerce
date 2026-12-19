<?php

namespace App\Http\Controllers;

use App\Models\Order;
use App\Models\Product;
use App\Models\User;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $data = [
            'products' => Product::count(),
            'users' => User::count(),
            'orders_pending' => Order::where('status', 'pending')->count(),
            'orders_process' => Order::where('status', 'process')->count(),
            'orders_end' => Order::where('status', 'end')->count(),
            'monthlyRevenue' => $this->getMonthlyRevenueData()
        ];
        return view('pages.dashboard', compact('data'));
    }

    private function getMonthlyRevenueData()
    {
        $revenue = array_fill(1, 12, 0);
        $currentYear = now()->year;

        $monthlyData = Order::selectRaw('MONTH(created_at) as month, SUM(total_price) as total')
            ->whereYear('created_at', $currentYear)
            ->where('status', 'end')
            ->groupBy('month')
            ->pluck('total', 'month')
            ->toArray();

        foreach ($monthlyData as $month => $total) {
            $revenue[$month] = $total;
        }

        return $revenue;
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        //
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(string $id)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
    }
}
