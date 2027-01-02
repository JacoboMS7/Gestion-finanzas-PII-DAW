@foreach ($carteras as $cartera)
    <div>
        <a href="{{ route('carteras.movimientos', $cartera) }}">Ver movimientos de {{$cartera->nombre}}</a>
    </div>
@endforeach