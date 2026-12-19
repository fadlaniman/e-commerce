@extends('index')

@section('main')
<div class="container-fluid">
    <h1 class="h3 mb-2 text-gray-800">Edit Product</h1>
    <p class="mb-4">You are currently at <strong>{{ $product->name }}</strong> (SKU: {{ $product->code }}).</p>

    @if($errors->any())
    <div class="alert alert-danger">
        <ul>
            @foreach($errors->all() as $error)
            <li>{{ $error }}</li>
            @endforeach
        </ul>
    </div>
    @endif

    <div class="card shadow mb-4">
        <div class="card-header py-3">
            <h6 class="m-0 font-weight-bold text-primary">Product Edit Form</h6>
        </div>
        <div class="card-body">
            <form action="{{ route('products.update', $product->id) }}" method="POST" enctype="multipart/form-data">
                @csrf
                @method('PUT')
                <div class="row">
                    <!-- Kolom Pertama -->
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="code">Sku <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" id="code" name="code" value="{{ old('code', $product->code) }}" required>
                        </div>
                        <div class="form-group">
                            <label for="name">Name <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" id="name" name="name" value="{{ old('name', $product->name) }}" required>
                        </div>
                        <div class="form-group">
                            <label for="description">Description <span class="text-danger">*</span></label>
                            <textarea class="form-control" id="description" name="description" rows="3" required>{{ old('description', $product->description) }}</textarea>
                        </div>
                    </div>

                    <!-- Kolom Kedua -->
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="stock">Stock <span class="text-danger">*</span></label>
                            <input type="number" class="form-control" id="stock" name="stock" value="{{ old('stock', $product->stock) }}" required>
                        </div>
                        <div class="form-group">
                            <label for="price">Price <span class="text-danger">*</span></label>
                            <input type="number" class="form-control" id="price" name="price" value="{{ old('price', $product->price) }}" required>
                        </div>
                        <div class="form-group">
                            <label for="weight">Weight (grams) <span class="text-danger">*</span></label>
                            <input type="number" class="form-control" id="weight" name="weight" value="{{ old('weight', $product->weight) }}" required>
                        </div>
                        <div class="form-group">
                            <label for="category_id">Category <span class="text-danger">*</span></label>
                            <select class="form-control" id="category_id" name="category_id" required>
                                @foreach ($categories as $category)
                                <option value="{{ $category->id }}" {{ $product->category_id == $category->id ? 'selected' : '' }}>
                                    {{ $category->name }}
                                </option>
                                @endforeach
                            </select>
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-12">
                        <div class="form-group">
                            <label for="images">Images</label>
                            <input type="file" class="form-control-file" id="images" name="images[]" multiple accept="image/*" required>
                            <small class="form-text text-muted">Upload new images to replace all existing ones (Max 3 files).</small>
                            <!-- Hidden input untuk menandai penghapusan gambar lama -->
                            <input type="hidden" name="replace_images" value="1">
                        </div>

                        <!-- Current Images (hidden when new images are selected) -->
                        <div id="current-images-container" class="mb-3">
                            <div class="row">
                                @foreach($product->image as $image)
                                <div class="col-md-3 mb-3">
                                    <div class="card">
                                        <img src="{{ asset('storage/' . $image->path) }}" class="card-img-top" alt="Product Image" style="height: 150px; object-fit: cover;" width="150" height="150">
                                    </div>
                                </div>
                                @endforeach
                            </div>
                        </div>

                        <!-- Preview Area for New Images -->
                        <div id="new-images-preview" class="mb-3" style="display: none;">
                            <label>New Images Preview:</label>
                            <div id="image-preview" class="row"></div>
                        </div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-12">
                        <button type="submit" class="btn btn-primary">Save</button>
                        <a href="{{ route('products.index') }}" class="btn btn-secondary">Cancel</a>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    document.getElementById('images').addEventListener('change', function(event) {
        const preview = document.getElementById('image-preview');
        const currentImagesContainer = document.getElementById('current-images-container');
        const newImagesPreview = document.getElementById('new-images-preview');

        preview.innerHTML = '';

        const files = event.target.files;
        if (files.length > 0) {
            currentImagesContainer.style.display = 'none';
            newImagesPreview.style.display = 'block';

            if (files.length > 3) {
                alert('Maximum 3 images can be uploaded.');
                this.value = '';
                currentImagesContainer.style.display = 'block';
                newImagesPreview.style.display = 'none';
                return;
            }

            for (let i = 0; i < files.length; i++) {
                const file = files[i];
                if (!file.type.match('image.*')) continue;

                const reader = new FileReader();
                reader.onload = function(e) {
                    const col = document.createElement('div');
                    col.className = 'col-md-3 mb-3';
                    col.innerHTML = `
                        <div class="card">
                            <img src="${e.target.result}" class="card-img-top" alt="Preview" style="height: 150px; object-fit: cover;">
                            <div class="card-body p-2 text-center">
                                <small class="text-muted">${file.name}</small>
                            </div>
                        </div>
                    `;
                    preview.appendChild(col);
                };
                reader.readAsDataURL(file);
            }
        } else {
            currentImagesContainer.style.display = 'block';
            newImagesPreview.style.display = 'none';
        }
    });
</script>
@endsection