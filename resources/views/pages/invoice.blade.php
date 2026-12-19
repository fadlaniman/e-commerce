<!DOCTYPE html>
<html>

<head>
    <title>Order Report - {{ $title }}</title>
    <style>
        body {
            font-family: 'DejaVu Sans', sans-serif;
            font-size: 12px;
        }

        .header {
            text-align: center;
            margin-bottom: 20px;
            border-bottom: 1px solid #ddd;
            padding-bottom: 10px;
        }

        .header h1 {
            font-size: 18px;
            margin-bottom: 5px;
            color: #333;
        }

        .header .subtitle {
            font-size: 14px;
            color: #666;
        }

        .header .date {
            font-size: 12px;
            color: #888;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th {
            background-color: #f8f9fa;
            text-align: left;
            padding: 8px;
            border: 1px solid #dee2e6;
            font-weight: bold;
        }

        td {
            padding: 8px;
            border: 1px solid #dee2e6;
            vertical-align: top;
        }

        .text-right {
            text-align: right;
        }

        .text-center {
            text-align: center;
        }

        .badge {
            display: inline-block;
            padding: 3px 6px;
            border-radius: 3px;
            font-size: 11px;
            font-weight: bold;
        }

        .badge-pending {
            background-color: #6c757d;
            color: white;
        }

        .badge-process {
            background-color: #ffc107;
            color: #212529;
        }

        .badge-end {
            background-color: #28a745;
            color: white;
        }

        .footer {
            margin-top: 30px;
            padding-top: 10px;
            border-top: 1px solid #ddd;
            text-align: right;
            font-size: 10px;
            color: #6c757d;
        }

        .product-item {
            margin-bottom: 3px;
        }

        .product-item:last-child {
            margin-bottom: 0;
        }
    </style>
</head>

<body>
    <div class="header">
        <h1>Invoice</h1>
        <div class="date">{{ $title }}</div>
        <div class="date">Generated on: {{ now()->format('d F Y H:i') }}</div>
    </div>

    <table>
        <thead>
            <tr>
                <th width="5%">No</th>
                <th width="10%">Order Date</th>
                <th width="15%">Customer</th>
                <th width="25%">Shipping To</th>
                <th width="15%">Products</th>
                <th width="15%">Total</th>
                <th width="5%">Status</th>
            </tr>
        </thead>
        <tbody>
            @forelse($orders as $order)
            <tr>
                <td class="text-center">{{ $loop->iteration }}</td>
                <td>{{ $order->created_at->format('d/m/Y') }}</td>
                <td>
                    {{ $order->user->firstName }} {{ $order->user->lastName }}<br>
                </td>
                <td>
                    @if($order->user->user_address)
                    {{ $order->user->user_address->street }},
                    {{ $order->user->user_address->subdistrict }},
                    {{ $order->user->user_address->city }}
                    @else
                    @endif
                </td>
                <td>
                    @foreach($order->order_item as $item)
                    <div class="product-item">
                        • {{ $item->product->name}} (x{{ $item->quantity }})<br>
                    </div>
                    @endforeach
                </td>
                <td class="text-right">Rp {{ number_format($order->total_price, 0, ',', '.') }}</td>
                <td>
                    <span class="badge -{{ $order->status }}">
                        {{ ucfirst($order->status) }}
                    </span>
                </td>
            </tr>
            @empty
            <tr>
                <td colspan="7" class="text-center">No orders found for the selected period</td>
            </tr>
            @endforelse
        </tbody>
        @if($orders->isNotEmpty())
        <tfoot>
            <tr>
                <td colspan="5" class="text-right"><strong>Grand Total</strong></td>
                <td class="text-right"><strong>Rp {{ number_format($orders->sum('total_price'), 0, ',', '.') }}</strong></td>
                <td></td>
            </tr>
            <tr>
                <td colspan="5" class="text-right"><strong>Total Orders</strong></td>
                <td class="text-right"><strong>{{ $orders->count() }}</strong></td>
                <td></td>
            </tr>
        </tfoot>
        @endif
    </table>
</body>

</html>