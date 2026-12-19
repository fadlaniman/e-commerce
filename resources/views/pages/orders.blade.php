@extends('index')

@section('main')
<!-- Begin Page Content -->
<div class="container-fluid">

    <!-- Page Heading -->
    <div class="d-sm-flex align-items-center justify-content-between mb-4">
        <h1 class="h3 mb-0 text-gray-800">Orders</h1>
        <div class="btn-group">
            <a href="#" class="d-none d-sm-inline-block btn btn-sm btn-primary shadow-sm" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false"><i
                    class="fas fa-download fa-sm text-white-50"></i> Generate Report</a>

            <div class="dropdown-menu">
                <a class="dropdown-item" target="_blank" href="{{ route('orders.invoice', ['period' => 'today']) }}">Today</a>
                <a class="dropdown-item" target="_blank" href="{{ route('orders.invoice', ['period' => 'week']) }}">This Week</a>
                <a class="dropdown-item" target="_blank" href="{{ route('orders.invoice', ['period' => 'month']) }}">This Month</a>
                <a class="dropdown-item" target="_blank" href="{{ route('orders.invoice', ['period' => 'year']) }}">This Year</a>
                <div class="dropdown-divider"></div>
                <a class="dropdown-item" href="#" data-toggle="modal" data-target="#customDateModal">Custom Range</a>
            </div>
        </div>
    </div>

    <x-elements.modal id="customDateModal" action="{{ route('orders.invoice') }}" method="GET" title="Export Custom Date Range" textButton="Export PDF">
        <div class="form-group">
            <label for="start_date">Start Date</label>
            <input type="date" class="form-control" id="start_date" name="start_date" required>
        </div>
        <div class="form-group">
            <label for="end_date">End Date</label>
            <input type="date" class="form-control" id="end_date" name="end_date" required>
        </div>
    </x-elements.modal>


    <!-- DataTables Example -->
    <div class="card shadow mb-4">
        <div class="card-header py-3 d-flex align-items-center justify-content-between">
            <h6 class="m-0 font-weight-bold text-primary">DataTables Of Orders</h6>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table" id="dataTable" width="100%" cellspacing="0">
                    <thead>
                        <tr>
                            <th>No</th>
                            <th>Date</th>
                            <th>Customer</th>
                            <th>Shipping To</th>
                            <th>Products</th>
                            <th>Total</th>
                            <th>Status</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                        @if ($orders)
                        @foreach ($orders as $index => $order)
                        <tr>
                            <td>{{$loop->iteration}}</td>
                            <td>{{ $order->created_at->format('d/m/Y') }}</td>
                            <td>{{$order->user->firstName . ' ' .$order->user->lastName}}</td>
                            <td>{{$order->user->user_address->street}}, {{ $order->user->user_address->subdistrict }}, {{ $order->user->user_address->city }}</td>
                            <td>
                                <a href="#" class="text-primary" data-toggle="modal" data-target="#orderProductsModal-{{ $order->id }}">
                                    {{$order->order_item->count()}} items <i class="fas fa-eye ml-1"></i>
                                </a>
                            </td>
                            <td>{{'Rp ' . number_format($order->total_price , 0, ',', '.') }}</td>

                            <td>
                                <form action="{{ route('orders.update', $order->id) }}" method="POST" class="d-inline">
                                    @csrf
                                    @method('PATCH')
                                    <select name="status" class="form-control form-control-sm" onchange="this.form.submit()">
                                        <option selected disabled>{{ $order->status == "end" ? "End" : ($order->status == 'process' ? 'Process' : 'Pending') }}</option>
                                        @if ($order->status == 'end')
                                        @elseif ($order->status == 'process')
                                        <option value="end">End</option>
                                        @endif
                                    </select>
                                </form>
                            </td>
                        </tr>
                        @endforeach
                        @endif
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    @foreach ($orders as $order)
    <!-- Order Products Modal -->
    <x-elements.modal id="orderProductsModal-{{ $order->id }}" method="" action="" title="Order #{{ $order->id }}" textButton="">
        <div class=" table-responsive">
            <table class="table">
                <tbody>
                    @foreach($order->order_item as $item)
                    <tr>
                        <td colspan="3">
                            <h6 class="mb-0">{{ $item->product->name }} (x{{ $item->quantity }})</h6>
                        </td>
                        <td class="text-right">{{'Rp ' . number_format($item->product->price * $item->quantity , 0, ',', '.') }}</td>
                    </tr>
                    @endforeach
                    <tr>
                        <td colspan="3">
                            <h6 class="mb-0"></h6><strong>Shipping</strong>
                        </td>
                        <td class="text-right"><strong>{{'Rp ' . number_format($order->total_price - $item->product->price * $item->quantity  , 0, ',', '.') }}</strong></td>
                    </tr>
                </tbody>
                <tfoot>
                    <tr>
                        <td colspan="3" class="text-left"><strong>Total</strong></td>
                        <td class="text-right"><strong>{{'Rp ' . number_format($order->total_price , 0, ',', '.') }}</strong></td>
                    </tr>
                </tfoot>
            </table>
        </div>
    </x-elements.modal>
    @endforeach

</div>
<!-- /.container-fluid -->
@endsection