<!DOCTYPE html>
<html lang="id">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>
        @hasSection('titleAdmin')
            @yield('titleAdmin') - Perpustakaan TBM
        @else
            Perpustakaan TBM
        @endif
    </title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    @stack('adminStyle')
</head>

<body>
    <div class="dashboard-wrapper">
        @include('partials.admin.sidebar')

        <main class="dashboard-main-content">

            @include('partials.admin.navbar')

            <div>
                @yield('content')
            </div>
        </main>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    @stack('adminScripts')
</body>

</html>
