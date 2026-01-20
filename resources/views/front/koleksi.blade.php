@extends('layouts.front')

@section('title', 'Koleksi Buku')

@push('styles')
<link rel="stylesheet" href="{{ asset('assets/css/koleksi.css') }}">
@endpush

@section('content')
    @include('partials.front.koleksi.header')
    @include('partials.front.koleksi.filter')
    @include('partials.front.koleksi.filterResult')
    @include('partials.front.koleksi.bookGrid')
    
    <!-- Pagination Section -->
    @if($data['books']->hasPages())
    <section class="container my-5">
        <div class="row">
            <div class="col-12">
                <nav aria-label="Page navigation">
                    <ul class="pagination justify-content-center">
                        {{-- Previous Page Link --}}
                        @if ($data['books']->onFirstPage())
                            <li class="page-item disabled">
                                <span class="page-link">
                                    <i class="fas fa-chevron-left"></i>
                                </span>
                            </li>
                        @else
                            <li class="page-item">
                                <a class="page-link" href="{{ $data['books']->previousPageUrl() }}{{ isset($filters['search']) ? '&search=' . $filters['search'] : '' }}{{ isset($filters['kategori']) ? '&kategori=' . $filters['kategori'] : '' }}" rel="prev">
                                    <i class="fas fa-chevron-left"></i>
                                </a>
                            </li>
                        @endif

                        {{-- Pagination Elements --}}
                        @php
                            $current = $data['books']->currentPage();
                            $last = $data['books']->lastPage();
                            $start = max(1, $current - 2);
                            $end = min($last, $current + 2);
                        @endphp

                        @if($start > 1)
                            <li class="page-item">
                                <a class="page-link" href="{{ $data['books']->url(1) }}{{ isset($filters['search']) ? '&search=' . $filters['search'] : '' }}{{ isset($filters['kategori']) ? '&kategori=' . $filters['kategori'] : '' }}">1</a>
                            </li>
                            @if($start > 2)
                                <li class="page-item disabled">
                                    <span class="page-link">...</span>
                                </li>
                            @endif
                        @endif

                        @for ($page = $start; $page <= $end; $page++)
                            @if ($page == $current)
                                <li class="page-item active" aria-current="page">
                                    <span class="page-link">{{ $page }}</span>
                                </li>
                            @else
                                <li class="page-item">
                                    <a class="page-link" href="{{ $data['books']->url($page) }}{{ isset($filters['search']) ? '&search=' . $filters['search'] : '' }}{{ isset($filters['kategori']) ? '&kategori=' . $filters['kategori'] : '' }}">{{ $page }}</a>
                                </li>
                            @endif
                        @endfor

                        @if($end < $last)
                            @if($end < $last - 1)
                                <li class="page-item disabled">
                                    <span class="page-link">...</span>
                                </li>
                            @endif
                            <li class="page-item">
                                <a class="page-link" href="{{ $data['books']->url($last) }}{{ isset($filters['search']) ? '&search=' . $filters['search'] : '' }}{{ isset($filters['kategori']) ? '&kategori=' . $filters['kategori'] : '' }}">{{ $last }}</a>
                            </li>
                        @endif

                        {{-- Next Page Link --}}
                        @if ($data['books']->hasMorePages())
                            <li class="page-item">
                                <a class="page-link" href="{{ $data['books']->nextPageUrl() }}{{ isset($filters['search']) ? '&search=' . $filters['search'] : '' }}{{ isset($filters['kategori']) ? '&kategori=' . $filters['kategori'] : '' }}" rel="next">
                                    <i class="fas fa-chevron-right"></i>
                                </a>
                            </li>
                        @else
                            <li class="page-item disabled">
                                <span class="page-link">
                                    <i class="fas fa-chevron-right"></i>
                                </span>
                            </li>
                        @endif
                    </ul>
                </nav>
            </div>
        </div>
    </section>
    @endif
    
    @include('components.bookDetailModal')
@endsection

@push('scripts')
<script src="{{ asset('js/book-modal.js') }}"></script>
@endpush