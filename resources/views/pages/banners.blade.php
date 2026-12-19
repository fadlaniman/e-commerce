@extends('index')

@section('main')
<!-- Begin Page Content -->
<div class="container-fluid">

    <!-- Page Heading -->
    <h1 class="h3 mb-2 text-gray-800">Banners</h1>
    <p class="mb-4">Here is the list of available banners. You can add, edit, or delete banners as needed. Use the table below to easily manage banners data.</p>

    <!-- DataTables Example -->
    <div class="card shadow mb-4">
        <div class="card-header py-3 d-flex align-items-center justify-content-between">
            <h6 class="m-0 font-weight-bold text-primary">DataTables Of Banners</h6>
            <a class="btn btn-sm btn-primary" href="#" data-toggle="modal" data-target="#modal-create">
                Add Banner
            </a>
            <x-elements.modal id="modal-create" method="POST" action="{{ route('banners.store') }}" title="Add Banner" textButton="Save">
                <div class="row">
                    <div class="col">
                        <div class="form-group">
                            <label for="link">Link <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" id="link" name="link" required>
                        </div>
                        <div class="form-group">
                            <label for="path">Photo <span class="text-danger">*</span></label>
                            <input type="file" class="form-control-file" id="path" name="path" multiple accept="image/*" required>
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
                            <th>Photo</th>
                            <th>Link</th>
                            <th></th>
                        </tr>
                    </thead>
                    <tbody>
                        @if ($banners)
                        @foreach ($banners as $index => $banner)
                        <tr>
                            <td>{{$loop->iteration}}</td>
                            <td> <img src="{{ asset('storage/' . $banner->path) }}"
                                    width="300"
                                    height="100"
                                    class="img-thumbnail"
                                    style="height: 100px; object-fit: cover;"></td>
                            <td>
                                <a target="_blank" href="{{ $banner->link }}">{{ Str::limit($banner->link, 50) }}</a>
                            </td>
                            <td>
                                <a class="btn" data-toggle="modal" data-target="#modal-delete-{{ $banner->id }}">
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

    @foreach ($banners as $index => $banner)
    <!-- Modals -->
    <x-elements.modal id="modal-delete-{{ $banner->id }}" method="DELETE" action="{{ route('banners.destroy', $banner->id) }}" title="Confirm Delete" textButton="Delete">
        <p>Are u sure want to delete?</p>
    </x-elements.modal>
    @endforeach
</div>
<!-- /.container-fluid -->
@endsection