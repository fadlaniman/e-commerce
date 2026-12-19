<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Storage;

class ProductController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $products = Product::orderBy('created_at', 'desc')->get();
        return view('pages.products', compact('products'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        $categories = Category::orderBy('created_at', 'desc')->get();
        return view('pages.products.create', compact('categories'));
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'code' => 'required|string|max:20|unique:products',
            'name' => 'required|string|max:50',
            'description' => 'required|string|max:255',
            'stock' => 'required',
            'price' => 'required',
            'weight' => 'required',
            'category_id' => 'required',
            'images' => 'required'
        ]);
        $products = new Product();
        $products->code = $validated['code'];
        $products->name = $validated['name'];
        $products->description = $validated['description'];
        $products->stock = $validated['stock'];
        $products->price = $validated['price'];
        $products->weight = $validated['weight'];
        $products->category_id = $validated['category_id'];
        $products->save();
        if ($request->hasFile('images')) {
            foreach ($request->file('images') as $image) {
                $filename = Str::random(20) . '.' . $image->getClientOriginalExtension();
                $path = $image->storeAs('images', $filename, 'public');
                $products->image()->create([
                    'path' => $path
                ]);
            }
        }
        return redirect('products');
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        $product = Product::findOrFail($id);
        return view('pages.products', compact('product'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(string $id)
    {
        $product = Product::findOrFail($id);
        $categories = Category::all();
        return view('pages.products.edit', compact('categories', 'product'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        $validated = $request->validate([
            'code' => 'required|string|max:20|unique:products,id,' . $id,
            'name' => 'required|string|max:50',
            'description' => 'required|string|max:255',
            'stock' => 'required',
            'price' => 'required',
            'weight' => 'required',
            'category_id' => 'required',
        ]);

        $products = Product::findOrFail($id);
        $products->code = $validated['code'];
        $products->name = $validated['name'];
        $products->description = $validated['description'];
        $products->stock = $validated['stock'];
        $products->price = $validated['price'];
        $products->weight = $validated['weight'];
        $products->category_id = $validated['category_id'];
        $products->save();
        foreach ($products->image as $image) {
            Storage::delete('public/' . $image->path);
            $products->image()->delete();
        }
        if ($request->hasFile('images')) {
            foreach ($request->file('images') as $image) {
                $filename = Str::random(20) . '.' . $image->getClientOriginalExtension();
                $path = $image->storeAs('images', $filename, 'public');
                $products->image()->create([
                    'path' => $path
                ]);
            }
        }
        return redirect('products');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        $product = Product::findOrFail($id);
        foreach ($product->image as $image) {
            Storage::delete('public/' . $image->path);
        }
        $product->delete();
        return redirect('products');
    }
}
