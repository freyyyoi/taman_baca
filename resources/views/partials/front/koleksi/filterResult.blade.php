<section class="container my-4">
    <div class="results-info">
        <div class="row align-items-center">

            <div class="col-md-6">
                <h6 class="mb-0">
                    @if($data['books']->count() > 0)
                        Menampilkan {{ $data['books']->firstItem() }} - {{ $data['books']->lastItem() }} dari {{ $data['total_buku'] }} buku
                    @else
                        Menampilkan 0 dari {{ $data['total_buku'] }} buku
                    @endif
                </h6>
                
                @if($data['books']->hasPages())
                    <small class="text-muted">
                        Halaman {{ $data['books']->currentPage() }} dari {{ $data['books']->lastPage() }}
                        
                        @if(isset($filters['kategori']) && $filters['kategori'] != '')
                            | Kategori: {{ $categories->where('id_kategori', $filters['kategori'])->first()->nama_kategori ?? 'Semua' }}
                        @endif
                    </small>
                @endif
            </div>

            <div class="col-md-6 text-md-end">
                <small>
                    @if (!empty($filters['search']))
                        Hasil pencarian untuk:
                        "<strong>{{ $filters['search'] }}</strong>"
                    @endif
                    
                    @if((!empty($filters['search']) || !empty($filters['kategori'])) && $data['books']->hasPages())
                        <br>
                        <a href="{{ url('/koleksi') }}" class="btn btn-sm btn-outline-secondary mt-2">
                            <i class="fas fa-times me-1"></i> Hapus Filter
                        </a>
                    @endif
                </small>
            </div>

        </div>
    </div>
</section>