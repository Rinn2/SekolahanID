<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Program;
use App\Models\User;
use App\Models\Gallery;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Storage;

class HomeController extends Controller
{
    public function index()
    {
        $programs = Program::active()
                            ->take(3)
                            ->orderBy('created_at', 'desc')
                            ->get();

        $stats = [
            'graduates' => 500,
            'programs' => Program::active()->count(),
            'instructors' => User::instructors()->count(),
            'satisfaction' => 95
        ];

        return view('home.index', compact('programs', 'stats'));
    }

    public function about()
    {
        return view('home.about');
    }

    public function contact()
    {
        return view('home.contact');
    }

   public function galeri()
   {
       $galleries = Gallery::with('category')
           ->where('is_active', true)
           ->orderBy('created_at', 'desc')
           ->get()
           ->groupBy(function($item) {
               return $item->category ? $item->category->name : 'Uncategorized';
           });

       $gallery_sections = [];

       foreach ($galleries as $categoryName => $categoryGalleries) {
           if ($categoryGalleries->count() > 0) {
               $categoryData = $categoryGalleries->first()->category;
               
               $gallery_sections[$categoryName] = [
                   'title' => $categoryData->name ?? $categoryName,
                   'description' => $categoryData->description ?? '',
                   'images' => $categoryGalleries->map(function ($gallery) {
                       return [
                           'id' => $gallery->id,
                           'url' => $this->getImageUrl($gallery),
                           'alt' => $gallery->title,
                           'title' => $gallery->title,
                           'description' => $gallery->description ?? ''
                       ];
                   })->toArray()
               ];
           }
       }

       return view('home.galeri', compact('gallery_sections'));
   }

   /**
    * Perbaikan fungsi getImageUrl untuk menampilkan gambar dengan benar
    */
   private function getImageUrl($gallery)
   {
       $image = $gallery->image;

       // Jika tidak ada gambar, kembalikan placeholder
       if (empty($image)) {
           return $this->getPlaceholderImage();
       }

       // Jika sudah berupa URL lengkap, kembalikan langsung
       if (filter_var($image, FILTER_VALIDATE_URL)) {
           return $image;
       }

       // Bersihkan path dari leading slash
       $image = ltrim($image, '/');
       $filename = basename($image);

       // PERBAIKAN UTAMA: Prioritaskan storage Laravel terlebih dahulu
       // 1. Cek di storage/app/public/images/galeri/
       if (Storage::disk('public')->exists("images/galeri/{$filename}")) {
           return Storage::url("images/galeri/{$filename}");
       }

       // 2. Cek di storage/app/public/ langsung
       if (Storage::disk('public')->exists($filename)) {
           return Storage::url($filename);
       }

       // 3. Cek di storage/app/public/ dengan path asli
       if (Storage::disk('public')->exists($image)) {
           return Storage::url($image);
       }

       // 4. Cek di public folder dengan berbagai kemungkinan path
       $publicPaths = [
           "storage/images/galeri/{$filename}",
           "images/galeri/{$filename}",
           "uploads/gallery/{$filename}",
           "gallery/{$filename}",
           $filename,
           $image
       ];

       foreach ($publicPaths as $path) {
           if (file_exists(public_path($path))) {
               return asset($path);
           }
       }

       // 5. Jika tidak ditemukan di mana pun, log error untuk debugging
       \Log::warning("Image not found for gallery ID {$gallery->id}: {$image}");
       
       return $this->getPlaceholderImage();
   }

   private function getPlaceholderImage()
   {
       // Cek placeholder yang tersedia
       $placeholders = [
           'images/placeholder.jpg',
           'images/placeholder.png',
           'images/no-image.jpg',
           'assets/images/placeholder.jpg'
       ];

       foreach ($placeholders as $placeholder) {
           if (file_exists(public_path($placeholder))) {
               return asset($placeholder);
           }
       }

       // Fallback ke base64 SVG placeholder
       return 'data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMzAwIiBoZWlnaHQ9IjIwMCIgdmlld0JveD0iMCAwIDMwMCAyMDAiIGZpbGw9Im5vbmUiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI+CjxyZWN0IHdpZHRoPSIzMDAiIGhlaWdodD0iMjAwIiBmaWxsPSIjRjNGNEY2Ii8+CjxwYXRoIGQ9Ik0xMjUgNzVMMTM3LjUgMTAwSDExMi41TDEyNSA3NVoiIGZpbGw9IiM5Q0E0QUYiLz4KPGNpcmNsZSBjeD0iMTc1IiBjeT0iNzUiIHI9IjEyLjUiIGZpbGw9IiM5Q0E0QUYiLz4KPHRleHQgeD0iMTUwIiB5PSIxMzAiIGZvbnQtZmFtaWx5PSJBcmlhbCIgZm9udC1zaXplPSIxNCIgZmlsbD0iIzZCNzI4MCIgdGV4dC1hbmNob3I9Im1pZGRsZSI+VGlkYWsgQWRhIEdhbWJhcjwvdGV4dD4KPC9zdmc+';
   }

    public function submitContact(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|email|max:255', 
            'phone' => 'nullable|string|max:20',
            'subject' => 'required|string|max:255',
            'message' => 'required|string|max:1000'
        ]);

        return redirect()->back()->with('success', 'Pesan Anda telah berhasil dikirim. Kami akan segera menghubungi Anda.');
    }
}