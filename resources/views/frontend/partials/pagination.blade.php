

@if ($paginator->hasPages())
<ul class="pagination justify-content-center">
      
        @if ($paginator->onFirstPage())
             <li class="page-item disabled">
                <a class="page-link" href="#" aria-label="Previous">
                    <span aria-hidden="true">&laquo;</span>
                </a>
            </li>
        @else
            <li class="page-item">
                <a class="page-link" href="{{ $paginator->previousPageUrl() }}" aria-label="Previous">
                    <span aria-hidden="true">&laquo;</span>
                </a>
            </li>
        @endif


      
        @foreach ($elements as $element)
           
            @if (is_string($element))
                <li class="page-item"><a class="page-link active" href="#">{{ $element }}</a></li>
            @endif


           
            @if (is_array($element))
                @foreach ($element as $page => $url)
                    @if ($page == $paginator->currentPage())
                        <li class="page-item disabled"><a class="page-link active" href="#">{{ $page }}</a></li>

                    @else
                        <li class="page-item"><a class="page-link" href="{{ $url }}">{{ $page }}</a></li>
                    @endif
                @endforeach
            @endif
        @endforeach


        
        @if ($paginator->hasMorePages())
            <li class="page-item">
                <a class="page-link" href="{{ $paginator->nextPageUrl() }}" aria-label="Next">
                    <span aria-hidden="true">&raquo;</span>
                </a>
            </li>
        @else
            <li class="page-item disabled">
                <a class="page-link" href="#" aria-label="Next">
                    <span aria-hidden="true">&raquo;</span>
                </a>
            </li>
        @endif
    </ul>
@endif 

<div class="col-lg-12 col-md-12">
    <div class="pagination-area">
        <div class="nav-links">
            <a href="shop-grid.html" class="previous page-numbers" title="Next Page"><i class="bx bx-chevrons-left"></i></a>
            <span class="page-numbers current">1</span>
            <a href="shop-grid.html" class="page-numbers">2</a>
            <a href="shop-grid.html" class="page-numbers">3</a>
            <a href="shop-grid.html" class="next page-numbers" title="Next Page"><i class="bx bx-chevrons-right"></i></a>
        </div>
    </div>
</div>