@extends('frontend.homepage_layouts.content')

@section('content')

    <!-- Start Page Title Area -->
    <div class="page-title-area">
        <div class="container">
            <div class="page-title-content">
                <h1>{{$category->name ?? 'Featured Products'}}</h1>
                <ul>
                    <li><a href="{{route('home')}}">Home</a></li>
                    <li><a href="{{route('pet_products')}}">Store</a></li>
                    <li>{{$category->name ?? 'Featured Products'}}</li>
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
                              <div class="single-categories-box @if($slug == 'all') selected_category @endif @if(empty($slug))  selected_category @endif">
                                    <a href="{{route('products',['slug'=>'all'])}}" class="d-block">
                                        <img src="{{asset('homepage')}}/assets/images/all_products.png" alt="all-products" />
                                        <h3>All Products</h3>
                                    </a>
                                </div>
                            @foreach($categories as $c_key=>$category_row)
                                <div class="single-categories-box @if($slug == $category_row->slug) selected_category @endif @if(empty($slug)) @if($category_row->slug == 'all-products') selected_category @endif @endif">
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

            <div class="patoi-grid-sorting row align-items-center">
                <div class="col-lg-6 col-md-6 result-count">
                    <div class="d-flex align-items-center">
                        {{--
                        <a href="#" data-bs-toggle="modal" data-bs-target="#productsFilterModal" class="sidebar-filter"><i class="bx bx-filter-alt"></i> Filter</a>
                            --}}
                        <p>We found <span class="count">{{count($products['list'])}}</span> products available for you</p>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6 ordering">
                    <div class="select-box">
                        <label>Sort By:</label>
                        <select name="sort" class="sort_by" onchange="changeOrder(this,{{request()->has('filter')}})">
                            <!-- <option value="">Default</option> -->
                            <!-- <option value="1">Popularity</option> -->
                            <option value="1" {{!$request->sort || $request->sort == 1 ? 'selected' : ''}}>Latest</option>
                            <option value="2" {{$request->sort == 2 ? 'selected' : ''}}>Price: low to high</option>
                            <option value="3" {{$request->sort == 3 ? 'selected' : ''}}>Price: high to low</option>
                        </select>
                    </div>
                </div>
            </div>
            <div class="row justify-content-center">
                @include('frontend.partials.products')                
            </div>
        </div>
    </div>

    <form id="filterForm" class="d-none">
        <input name="sort" id="sortById" value="">
        <input name="is_featured" id="is_featured" value="{{Request::get('is_featured') ?? 0}}">
        <input name="search_text" id="search_text" value="{{Request::get('search_text') ?? ''}}">
    </form>
    <!-- End Products Area -->
    <!-- Start Sidebar Modal Area -->
    <div class="productsFilterModal modal right fade" id="productsFilterModal" tabindex="-1" role="dialog">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                <div class="modal-body">
                    <aside class="widget-area">
                        @if(count($categories))
                        <div class="widget widget_categories">
                            <h3 class="widget-title"><span>Categories</span></h3>
                            <ul>
                                @foreach($categories as $c_key=>$category_row)
                                    <li><a href="{{route('products',['slug'=>$category_row->slug])}}">{{$category_row->name}}</a></li>
                                @endforeach
                            </ul>
                        </div>
                        @endif
                        <div class="widget widget_price_filter d-none">
                            <h3 class="widget-title"><span>Filter by Price</span></h3>
                            <div class="collection_filter_by_price">
                                <input class="js-range-of-price" type="text" data-min="0" data-max="1055" name="filter_by_price" data-step="10" />
                            </div>
                        </div>
                        {{--<div class="widget widget_patoi_posts_thumb">
                            <h3 class="widget-title"><span>Our Best Sellers</span></h3>
                            <article class="item">
                                <a href="#" class="thumb">
                                    <img src="{{asset('homepage')}}/assets/img/products/products1.jpg" alt="blog-image" />
                                </a>
                                <div class="info">
                                    <h4 class="title"><a href="#">Pet brash</a></h4>
                                    <div class="star-rating">
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                    </div>
                                    <span class="price">$150.00</span>
                                </div>
                            </article>
                            <article class="item">
                                <a href="#" class="thumb">
                                    <img src="{{asset('homepage')}}/assets/img/products/products2.jpg" alt="blog-image" />
                                </a>
                                <div class="info">
                                    <h4 class="title"><a href="#">Automatic dog blue leash</a></h4>
                                    <div class="star-rating">
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                    </div>
                                    <span class="price">$150.00</span>
                                </div>
                            </article>
                            <article class="item">
                                <a href="#" class="thumb">
                                    <img src="{{asset('homepage')}}/assets/img/products/products3.jpg" alt="blog-image" />
                                </a>
                                <div class="info">
                                    <h4 class="title"><a href="#">Cat toilet bowl</a></h4>
                                    <div class="star-rating">
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                    </div>
                                    <span class="price">$150.00</span>
                                </div>
                            </article>
                            <article class="item">
                                <a href="#" class="thumb">
                                    <img src="{{asset('homepage')}}/assets/img/products/products4.jpg" alt="blog-image" />
                                </a>
                                <div class="info">
                                    <h4 class="title"><a href="#">Bowl with rubber toy</a></h4>
                                    <div class="star-rating">
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                        <i class="bx bxs-star"></i>
                                    </div>
                                    <span class="price">$150.00</span>
                                </div>
                            </article>
                        </div>
                        <div class="widget widget_tag_cloud">
                            <h3 class="widget-title"><span>Tags</span></h3>
                            <div class="tagcloud">
                                <a href="#">Advertisment</a>
                                <a href="#">Business</a>
                                <a href="#">Life</a>
                                <a href="#">Lifestyle</a>
                                <a href="#">Fashion</a>
                                <a href="#">Ads</a>
                                <a href="#">Advertisment</a>
                            </div>
                        </div>--}}
                        @php
                            $contact = \App\Models\ContactUsSetting::first();
                            if($contact == null){
                                $contact  = new \App\Models\ContactUsSetting();
                            }
                        @endphp
                        @if($contact->facebook || $contact->twitter || $contact->instagram || $contact->youtube)
                        <div class="widget widget_follow_us">
                            <h3 class="widget-title"><span>Follow Us</span></h3>
                            <ul>
                                @if($contact->facebook)
                                <li>
                                    <a href="{{$contact->facebook}}" target="_blank"><i class="bx bxl-facebook"></i>Facebook</a>
                                </li>
                                @endif
                                @if($contact->twitter)
                                <li>
                                    <a href="{{$contact->twitter}}" target="_blank"><i class="bx bxl-twitter"></i>Twitter</a>
                                </li>
                                @endif
                                @if($contact->instagram)
                                <li>
                                    <a href="{{$contact->instagram}}" target="_blank"><i class="bx bxl-instagram"></i>Instagram</a>
                                </li>
                                @endif
                                @if($contact->youtube)
                                <li>
                                    <a href="{{$contact->youtube}}" target="_blank"><i class="bx bxl-youtube"></i>Youtube</a>
                                </li>
                                @endif
                                <!-- <li><a href="#" target="_blank">Facebook</a></li>
                                <li><a href="#" target="_blank">Twitter</a></li>
                                <li><a href="#" target="_blank">Instagram</a></li>
                                <li><a href="#" target="_blank">Pinterest</a></li>
                                <li><a href="#" target="_blank">Linkedin</a></li> -->
                            </ul>
                        </div>
                        @endif
                    </aside>
                </div>
            </div>
        </div>
    </div>
    <!-- End Sidebar Modal Area -->
@endsection
@section("script")

<script type="text/javascript">

    function changeOrder(pageDropdown, isfilter = 0) {
        let sort = '{{Request::get('sort') ?? 0}}';
        let show = $(pageDropdown).val();
        applyFilter(show, sort, isfilter);
    }
    function applyFilter(show = '', sort = 0, isfilter = 0) {
        
        // $('#showRecNo').val(show);
        $('#sortById').val(show);
        $('#filterForm').submit();
    }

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