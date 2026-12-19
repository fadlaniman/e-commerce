<?php

namespace App\Http\Controllers;

use App\Models\Order;
use Illuminate\Http\Request;
use Barryvdh\DomPDF\Facade\Pdf;
use Carbon\Carbon;

class OrderController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $orders = Order::orderBy('created_at', 'desc')->get();
        return view('pages.orders', compact('orders'));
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
        $order = Order::findOrFail($id);
        $order->status = $request->status;
        $order->save();
        return redirect('orders');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        $order = Order::findOrFail($id);
        $order->delete();
        return redirect('orders');
    }

    public function exportPDF(Request $request)
    {
        $period = $request->period;
        $startDate = $request->start_date;
        $endDate = $request->end_date;

        $query = Order::query()->with(['user', 'order_item.product'])->orderBy('created_at', 'desc');

        // Apply filters based on period
        if ($period) {
            switch ($period) {
                case 'today':
                    $query->whereDate('created_at', Carbon::today());
                    $title = "Today's Orders (" . Carbon::today()->format('d F Y') . ")";
                    break;
                case 'week':
                    $query->whereBetween('created_at', [
                        Carbon::now()->startOfWeek(),
                        Carbon::now()->endOfWeek()
                    ]);
                    $title = "This Week's Orders (" .
                        Carbon::now()->startOfWeek()->format('d F Y') . " - " .
                        Carbon::now()->endOfWeek()->format('d F Y') . ")";
                    break;
                case 'month':
                    $query->whereMonth('created_at', Carbon::now()->month)
                        ->whereYear('created_at', Carbon::now()->year);
                    $title = "This Month's Orders (" . Carbon::now()->format('F Y') . ")";
                    break;
                case 'year':
                    $query->whereYear('created_at', Carbon::now()->year);
                    $title = "This Year's Orders (" . Carbon::now()->format('Y') . ")";
                    break;
            }
        } elseif ($startDate && $endDate) {
            $query->whereBetween('created_at', [
                Carbon::parse($startDate)->startOfDay(),
                Carbon::parse($endDate)->endOfDay()
            ]);
            $title = "Orders from " .
                Carbon::parse($startDate)->format('d F Y') . " to " .
                Carbon::parse($endDate)->format('d F Y');
        } else {
            $title = 'All Orders';
        }

        $orders = $query->get();

        $pdf = Pdf::loadView('pages.invoice', [
            'orders' => $orders,
            'title' => $title
        ])->setPaper('a4', 'landscape');

        return $pdf->stream();
        // return $pdf->download('orders-export-' . now()->format('Y-m-d') . '.pdf');
    }
}
