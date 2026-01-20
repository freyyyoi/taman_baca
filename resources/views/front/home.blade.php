@extends('layouts.front')

@section('title', 'Beranda')

@push('styles')
<link rel="stylesheet" href="{{ asset('assets/css/home.css') }}">
@endpush

@section('content')
    @if (session('success_modal'))
        <div class="modal fade" id="successModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header bg-success text-white">
                        <h5 class="modal-title">
                            <i class="fas fa-check-circle me-2"></i>Berhasil Meminjam
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>

                    <div class="modal-body text-center py-4">
                        <div class="mb-3">
                            <div style="width: 80px; height: 80px; background: #d1e7dd; border-radius: 50%; display: inline-flex; align-items: center; justify-content: center;">
                                <i class="fas fa-book-reader fa-3x text-success"></i>
                            </div>
                        </div>
                        
                        <h5 class="fw-bold text-success mb-3">Permintaan Terkirim!</h5>
                        
                        <p class="mb-0 text-muted px-3">
                            {!! session('success_modal') !!}
                        </p>
                    </div>

                    <div class="modal-footer justify-content-center border-0 pb-4">
                        <button type="button" class="btn btn-success px-5 rounded-pill" data-bs-dismiss="modal">
                            OK, Siap!
                        </button>
                    </div>
                </div>
            </div>
        </div>
    @endif
    @include('partials.front.beranda.hero')
    @include('partials.front.beranda.stats')
    @include('partials.front.beranda.newBooks')
    @include('partials.front.beranda.popularBooks')
    @include('partials.front.beranda.quickLinks')

    @include('components.bookDetailModal')
@endsection

@push('scripts')
    <script src="{{ asset('js/book-modal.js') }}"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            var successModalEl = document.getElementById('successModal');
            if (successModalEl) {
                var modal = new bootstrap.Modal(successModalEl);
                modal.show();
            }
        });
    </script>
@endpush



