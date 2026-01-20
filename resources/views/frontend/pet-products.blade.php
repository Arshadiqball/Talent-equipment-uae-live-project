@extends('frontend.homepage_layouts.content')

@section('content')
      <!-- Start Page Title Area -->
    <div class="page-title-area">
        <div class="container">
            <div class="page-title-content">
                <h1>Pet Products</h1>
                <ul>
                    <li><a href="{{route('home')}}">Home</a></li>
                    <li>Pet Products</li>
                </ul>
            </div>
        </div>
    </div>
    <!-- End Page Title Area -->

    <!-- Start Products Area -->
    <div class="products-area ptb-100">
        <div class="container">

            @if(count($categories) > 0)
                <!-- Start Categories Area -->
                <div class="categories-area pb-75">
                    <div class="container">
                        <div class="section-title">
                            <h2>Shop by Categories</h2>
                        </div>
                        <div class=" @if(count($categories) > 4) categories-slides owl-carousel owl-theme @else categories-slides owl-carousel owl-theme @endif">
                            @foreach($categories as $c_key=>$category_row)
                                <div class="single-categories-box">
                                    <a href="{{route('products',['slug'=>$category_row->slug])}}" class="d-block">
                                        <img src="{{$category_row->image}}" alt="{{$category_row->name}}" />
                                        <h3>{{$category_row->name}}</h3>
                                    </a>
                                </div>
                            @endforeach
                        </div>
                    </div>
                </div>
                <!-- End Categories Area -->
            @endif
            @if(count($products['list']))
            <!-- Start Products Area -->
            <div class="products-area pb-75">
                <div class="container">
                    <div class="section-title left-title">
                        <h2>Featured products</h2>
                        <a href="{{route('products',['is_featured'=>1])}}" class="default-btn"><span>View All</span></a>
                    </div>
                    <div class="products-slides owl-carousel owl-theme">
                        @include('frontend.partials.featured_products')                
                    </div>
                </div>
            </div>
            @endif
            <!-- End Products Area -->

            <!-- Start Offer Area -->
            <!-- <div class="offer-area pb-75"> -->
            <div class="offer-area pb-0">
                <div class="container">
                    <div class="single-offer-box mb-0">
                        <a href="{{route('pet_products')}}" class="d-block">
                            <img src="{{asset('homepage')}}/assets/img/offer/offer8.jpg" alt="offer-image" />
                        </a>
                    </div>
                </div>
            </div>
            <!-- End Offer Area -->
           
        </div>
    </div>
    <!-- End Products Area -->

@endsection
@section("script")

<script type="text/javascript">
        $("#copy-link").click(function () {
            var copyText = document.getElementById("copy_link");
            $(copyText).show();
            copyText.select();
            // copyText.setSelectionRange(0, 99999)
            document.execCommand("copy");
            Swal.fire({
                position: 'top-end',
                icon: 'success',
                title: 'Link Copied to Clipboard',
                toast: true,
                showConfirmButton: false,
                timer: 1500
            })
        });
</script>

@endsection