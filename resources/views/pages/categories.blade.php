@extends('index')

@section('main')
<!-- Begin Page Content -->
<div class="container-fluid">

    <!-- Page Heading -->
    <h1 class="h3 mb-2 text-gray-800">Categories</h1>
    <p class="mb-4">Here is the list of available categories. You can add, edit, or delete categories as needed. Use the table below to easily manage categories data.</p>

    <!-- DataTables Example -->
    <div class="card shadow mb-4">
        <div class="card-header py-3 d-flex align-items-center justify-content-between">
            <h6 class="m-0 font-weight-bold text-primary">DataTables Of Categories</h6>
            <a class="btn btn-sm btn-primary" href="#" data-toggle="modal" data-target="#modal-create">
                Add Category
            </a>
            <x-elements.modal id="modal-create" method="POST" action="{{ route('categories.store') }}" title="Add Category" textButton="Save">
                <div class="row">
                    <div class="col">
                        <div class="form-group">
                            <label for="name">Name <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" id="name" name="name" required>
                        </div>
                    </div>
                </div>
            </x-elements.modal>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table" id="dataTable" width="100%" cellspacing="0">
                    <thead>
                        <tr>
                            <th>No</th>
                            <th>Name</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                        @if ($categories)
                        @foreach ($categories as $index => $category)
                        <tr>
                            <td>{{$loop->iteration}}</td>
                            <td>{{$category->name}}</td>
                            <td>
                                <a class="btn" data-toggle="modal" data-target="#modal-edit-{{ $category->id }}">
                                    <i class="fas fa-edit"></i>
                                </a>
                                <a class="btn" data-toggle="modal" data-target="#modal-delete-{{ $category->id }}">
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

    @foreach ($categories as $index => $category)
    <!-- Modals -->
    <x-elements.modal id="modal-edit-{{ $category->id }}" method="PUT" action="{{ route('categories.update', $category->id) }}" title="Edit Category" textButton="Save">
        <div class="row">
            <div class="col">
                <div class="form-group">
                    <label for="name">Name <span class="text-danger">*</span></label>
                    <input type="text" class="form-control" id="name" name="name" value="{{ $category->name }}" required>
                </div>
            </div>
        </div>
    </x-elements.modal>
    
    <x-elements.modal id="modal-delete-{{ $category->id }}" method="DELETE" action="{{ route('categories.destroy', $category->id) }}" title="Confirm Delete" textButton="Delete">
        <p>Are u sure want to delete <strong>{{ $category->name }}</strong> ?</p>
    </x-elements.modal>
    @endforeach
</div>
<!-- /.container-fluid -->
@endsection