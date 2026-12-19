@extends('index')

@section('main')
<!-- Begin Page Content -->
<div class="container-fluid">

    <!-- Page Heading -->
    <h1 class="h3 mb-2 text-gray-800">Users</h1>
    <p class="mb-4">Here is the list of available users. You can add, edit, or delete users as needed. Use the table below to easily manage user data.</p>

    <!-- DataTables Example -->
    <div class="card shadow mb-4">
        <div class="card-header py-3 d-flex align-items-center justify-content-between">
            <h6 class="m-0 font-weight-bold text-primary">DataTables Of Users</h6>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table" id="dataTable" width="100%" cellspacing="0">
                    <thead>
                        <tr>
                            <th>No</th>
                            <th>First Name</th>
                            <th>Last Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                        @if ($users)
                        @foreach ($users as $index => $user)
                        <tr>
                            <td>{{$loop->iteration}}</td>
                            <td>{{$user->firstName}}</td>
                            <td>{{$user->lastName}}</td>
                            <td>{{$user->email}}</td>
                            <td>{{$user->phone}}</td>
                            <td>
                                <a class="btn" data-toggle="modal" data-target="#modal-delete-{{ $user->id }}">
                                    <i class="fas fa-trash"></i>
                                </a>
                            </td>
                        </tr>
                        @endforeach
                        @endif
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    @foreach ($users as $index => $user)
    <!-- Modals -->
    <x-elements.modal id="modal-delete-{{ $user->id }}" method="DELETE" action="{{ route('users.destroy', $user->id) }}" title="Confirm Delete" textButton="Delete">
        <p>Are u sure want to delete <strong>{{ $user->name }}</strong> ?</p>
    </x-elements.modal>
    @endforeach

</div>
<!-- /.container-fluid -->
@endsection