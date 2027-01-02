<div>
    <h2>Movimientos de {{ $cartera->nombre }}</h2>
    <table border="1">
        <thead>
            <tr>
                <th>Concepto</th>
                <th>Cantidad</th>
                <th>Fecha</th>
            </tr>
        </thead>
        <tbody>
            @forelse ($movimientos as $movimiento)
                <tr>
                    <td>{{ $movimiento->concepto }}</td>
                    <td>{{ $movimiento->importe }} €</td>
                    <td>{{ $movimiento->fecha_creacion }}</td>
                </tr>
            @empty
                <tr>
                    <td colspan="3">No hay movimientos registrados en esta cartera.</td>
                </tr>
            @endforelse
        </tbody>
    </table>

    @if ($movimientos->hasPages())
        <div class="paginacion">
            <p>
                Página {{ $movimientos->currentPage() }} de {{ $movimientos->lastPage() }}
                ({{ $movimientos->total() }} movimientos en total)
            </p>

            <div>
                @if ($movimientos->onFirstPage())
                @else
                    <a href="{{ $movimientos->previousPageUrl() }}">&laquo; Anterior</a>
                @endif

                @for ($i = 1; $i <= $movimientos->lastPage(); $i++)
                    @if ($i == $movimientos->currentPage())
                        <strong>[{{ $i }}]</strong>
                    @else
                        <a href="{{ $movimientos->url($i) }}">{{ $i }}</a>
                    @endif
                @endfor

                @if ($movimientos->hasMorePages())
                    <a href="{{ $movimientos->nextPageUrl() }}">Siguiente &raquo;</a>
                @endif
            </div>
        </div>
    @endif
</div>