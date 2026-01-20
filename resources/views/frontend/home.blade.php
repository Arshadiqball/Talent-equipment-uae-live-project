@extends('frontend.homepage_layouts.content')

@section('content')
  <!-- End Search Overlay -->
  @if(count($services) > 0)
    <div class="services-main-sec pt-50 pb-50">
        <div class="container">
            <div class="section-title">
                <h2>Services We Offer</h2>
            </div> 
            <div class="row">
                @foreach($services as $s_key=>$service_row)
                  @php
                  $url = route('user.services',$service_row->slug);
                  $class = 'boarding-services';
                  if($service_row->slug == 'boarding-services'){
                    $class = 'boarding-services';
                  }
                  if($service_row->slug == 'pet-products'){
                    $url = route('products');
                    $class = 'pet-products';
                  }
                  if($service_row->slug == 'day-care-reservations'){
                    $class = 'dc-reservation';
                  }
                  if($service_row->slug == 'doggy-playtime'){
                    $url = route('user.doggy_playtime');
                    $class = 'doggy-playtime';
                  }
                  if($service_row->slug == 'veterinary'){
                    {{$class = 'boarding-services'; }}
                    $class = 'veterinary';
                    $url = route('user.service_veterinary');
                  }
                  if($service_row->slug == 'pets-grooming'){
                    $class = 'pet-grooming';
                  }
                  if($service_row->slug == 'store'){
                    $url = route('products');
                    $class = 'pet-products';
                  }

                  @endphp
                  <!-- boarding-services.html
                  day-care-reservation.html
                  day-care-reservation.html
                  veterinary.html
                  pet-products.html
                  grooming-service.html -->
                  <div class="col-xl-4 col-lg-4 col-sm-12">
                      <div class="services-box-wrap {{$class}} position-relative">
                          <h4>{{$service_row->name}}</h4>
                          <a href="{{$url}}" class="link_overlay"></a>
                          <img src="{{$service_row->image}}" alt="{{$service_row->name}}" />
                      </div>
                  </div>
                @endforeach
            </div>
        </div>
    </div>
  @endif

{{--
  @if(count($banners) > 0)
  <!-- Start Main Banner Area -->
  <div class="main-banner-area">
      <div class="container-fluid">
          <div class="row align-items-center">
              <div class="col-lg-6 col-md-12">
                  <div class="main-banner-content">
                      <span class="sub-title">Welcome to hop</span>
                      <h1>We provide best pet products</h1>
                      <p>Save 20% off your first order</p>
                      <a href="#" class="default-btn"><span>Shop Now</span></a>
                  </div>
              </div>
              <div class="col-lg-6 col-md-12">
                  <div class="main-banner-image">
                    @foreach($banners as $b_key=>$banner_row)
                      <img src="{{$banner_row->banner_image}}" alt="banner-image" />
                    @endforeach
                  </div>
              </div>
          </div>
      </div>
  </div>
  @endif
--}}
  <!-- Start Main Banner Area -->
  <div class="main-banner-area">
      <div class="container-fluid">
          <div class="row align-items-center">
              <div class="col-lg-6 col-md-12">
                  <div class="main-banner-content">
                      <span class="sub-title">Welcome to hop</span>
                      <h1>We provide best pet products</h1>
                      <p>Save 20% off your first order</p>
                      <a href="{{route('products')}}" class="default-btn"><span>Shop Now</span></a>
                  </div>
              </div>
              <div class="col-lg-6 col-md-12">
                  <div class="main-banner-image">
                      <img src="{{asset('homepage')}}/assets/img/banner/banner1.png" alt="banner-image" />
                      <img src="{{asset('homepage')}}/assets/img/banner/banner2.png" alt="banner-image" />
                      <img src="{{asset('homepage')}}/assets/img/banner/banner3.png" alt="banner-image" />
                  </div>
              </div>
          </div>
      </div>
  </div>
  <!-- End Main Banner Area -->
  <!-- Start Offer Area -->
  <div class="offer-area pt-75 pb-75">
      <div class="container">
          <div class="row justify-content-center">
            @foreach($webbanners as $key => $value)
              <div class="col-lg-4 col-md-6">
                  <div class="single-offer-box">
                      <a href="{{$value->url}}" class="d-block">
                          <img src="{{asset($value->banner_image)}}" alt="offer-image" />
                      </a>
                  </div>
              </div>
              @endforeach
            
          </div>
      </div>
  </div>
  <!-- End Offer Area -->

  <!-- Start Categories Area -->
  <div class="categories-area pb-75" style="display: none;">
      <div class="container">
          <div class="section-title">
              <h2>Shop by Categories</h2>
          </div>
          <div class="categories-slides owl-carousel owl-theme">
              <div class="single-categories-box">
                  <a href="#" class="d-block">
                      <img src="{{asset('homepage')}}/assets/img/categories/categories1.jpg" alt="categories-image" />
                      <h3>Dog food</h3>
                  </a>
              </div>
              <div class="single-categories-box">
                  <a href="#" class="d-block">
                      <img src="{{asset('homepage')}}/assets/img/categories/categories2.jpg" alt="categories-image" />
                      <h3>Cat food</h3>
                  </a>
              </div>
              <div class="single-categories-box">
                  <a href="#" class="d-block">
                      <img src="{{asset('homepage')}}/assets/img/categories/categories3.jpg" alt="categories-image" />
                      <h3>Pet accessories</h3>
                  </a>
              </div>
              <div class="single-categories-box">
                  <a href="#" class="d-block">
                      <img src="{{asset('homepage')}}/assets/img/categories/categories4.jpg" alt="categories-image" />
                      <h3>Dry food</h3>
                  </a>
              </div>
              <div class="single-categories-box">
                  <a href="#" class="d-block">
                      <img src="{{asset('homepage')}}/assets/img/categories/categories5.jpg" alt="categories-image" />
                      <h3>Pet toys</h3>
                  </a>
              </div>
              <div class="single-categories-box">
                  <a href="#" class="d-block">
                      <img src="{{asset('homepage')}}/assets/img/categories/categories6.jpg" alt="categories-image" />
                      <h3>Cat toys</h3>
                  </a>
              </div>
          </div>
      </div>
  </div>
  <!-- End Categories Area -->

  <!-- Start Categories Area -->
  <div class="categories-area pb-75" style="display: none;">
      <div class="container">
          <div class="section-title">
              <h2>Popular Services</h2>
          </div>
          <div class="categories-slides owl-carousel owl-theme">
              <div class="single-categories-box">
                  <a href="#" class="d-block">
                      <img src="{{asset('homepage')}}/assets/img/categories/about_img_1.jpg" alt="categories-image" />
                      <h3>Veterinary</h3>
                  </a>
              </div>
              <div class="single-categories-box">
                  <a href="#" class="d-block">
                      <img src="{{asset('homepage')}}/assets/img/categories/pet_products.jpg" alt="categories-image" />
                      <h3>Pet Products</h3>
                  </a>
              </div>
              <div class="single-categories-box">
                  <a href="#" class="d-block">
                      <img src="{{asset('homepage')}}/assets/img/categories/grooming.jpg" alt="categories-image" />
                      <h3>Pets Grooming</h3>
                  </a>
              </div>
              <div class="single-categories-box">
                  <a href="#" class="d-block">
                      <img src="{{asset('homepage')}}/assets/img/categories/boarding.jpg" alt="categories-image" />
                      <h3>Boarding Services</h3>
                  </a>
              </div>
              <div class="single-categories-box">
                  <a href="#" class="d-block">
                      <img src="{{asset('homepage')}}/assets/img/categories/day_care.jpg" alt="categories-image" />
                      <h3>Day Care Reservations</h3>
                  </a>
              </div>
              <div class="single-categories-box">
                  <a href="#" class="d-block">
                      <img src="{{asset('homepage')}}/assets/img/categories/playtime.jpg" alt="categories-image" />
                      <h3>Doggy playtime</h3>
                  </a>
              </div>
          </div>
      </div>
  </div>
  <!-- End Categories Area -->

  <!-- Start Products Area -->
  <div class="products-area pb-75" style="display: none;">
      <div class="container">
          <div class="section-title">
              <h2>New Arrivals</h2>
          </div>
          <div class="row justify-content-center">
              <div class="col-lg-3 col-md-6 col-sm-6">
                  <div class="single-products-box">
                      <div class="image">
                          <a href="#" class="d-block">
                              <img src="{{asset('homepage')}}/assets/img/products/products1.jpg" alt="products-image" />
                          </a>
                          <ul class="products-button">
                              <li>
                                  <a href="#"><i class="bx bx-cart-alt"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-heart"></i></a>
                              </li>
                              <li>
                                  <a href="#" data-bs-toggle="modal" data-bs-target="#productsQuickView"><i class="bx bx-show"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-link-alt"></i></a>
                              </li>
                          </ul>
                      </div>
                      <div class="content">
                          <h3><a href="#">Pet brash</a></h3>
                          <div class="price">
                              <span class="new-price">$35.00</span>
                          </div>
                          <div class="rating">
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                          </div>
                      </div>
                  </div>
              </div>
              <div class="col-lg-3 col-md-6 col-sm-6">
                  <div class="single-products-box">
                      <div class="image">
                          <a href="#" class="d-block">
                              <img src="{{asset('homepage')}}/assets/img/products/products2.jpg" alt="products-image" />
                          </a>
                          <span class="hot">Hot!</span>
                          <ul class="products-button">
                              <li>
                                  <a href="#"><i class="bx bx-cart-alt"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-heart"></i></a>
                              </li>
                              <li>
                                  <a href="#" data-bs-toggle="modal" data-bs-target="#productsQuickView"><i class="bx bx-show"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-link-alt"></i></a>
                              </li>
                          </ul>
                      </div>
                      <div class="content">
                          <h3><a href="#">Automatic dog blue leash</a></h3>
                          <div class="price">
                              <span class="new-price">$75.00</span>
                          </div>
                          <div class="rating">
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star-half"></i>
                          </div>
                      </div>
                  </div>
              </div>
              <div class="col-lg-3 col-md-6 col-sm-6">
                  <div class="single-products-box">
                      <div class="image">
                          <a href="#" class="d-block">
                              <img src="{{asset('homepage')}}/assets/img/products/products3.jpg" alt="products-image" />
                          </a>
                          <ul class="products-button">
                              <li>
                                  <a href="#"><i class="bx bx-cart-alt"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-heart"></i></a>
                              </li>
                              <li>
                                  <a href="#" data-bs-toggle="modal" data-bs-target="#productsQuickView"><i class="bx bx-show"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-link-alt"></i></a>
                              </li>
                          </ul>
                      </div>
                      <div class="content">
                          <h3><a href="#">Cat toilet bowl</a></h3>
                          <div class="price">
                              <span class="new-price">$49.00</span>
                              <span class="old-price">$55.00</span>
                          </div>
                          <div class="rating">
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bx-star"></i>
                          </div>
                      </div>
                  </div>
              </div>
              <div class="col-lg-3 col-md-6 col-sm-6">
                  <div class="single-products-box">
                      <div class="image">
                          <a href="#" class="d-block">
                              <img src="{{asset('homepage')}}/assets/img/products/products4.jpg" alt="products-image" />
                          </a>
                          <span class="on-sale">On Sale!</span>
                          <ul class="products-button">
                              <li>
                                  <a href="#"><i class="bx bx-cart-alt"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-heart"></i></a>
                              </li>
                              <li>
                                  <a href="#" data-bs-toggle="modal" data-bs-target="#productsQuickView"><i class="bx bx-show"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-link-alt"></i></a>
                              </li>
                          </ul>
                      </div>
                      <div class="content">
                          <h3><a href="#">Bowl with rubber toy</a></h3>
                          <div class="price">
                              <span class="new-price">$60.00</span>
                          </div>
                          <div class="rating">
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                          </div>
                      </div>
                  </div>
              </div>
              <div class="col-lg-3 col-md-6 col-sm-6">
                  <div class="single-products-box">
                      <div class="image">
                          <a href="#" class="d-block">
                              <img src="{{asset('homepage')}}/assets/img/products/products5.jpg" alt="products-image" />
                          </a>
                          <span class="on-sale">On Sale!</span>
                          <ul class="products-button">
                              <li>
                                  <a href="#"><i class="bx bx-cart-alt"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-heart"></i></a>
                              </li>
                              <li>
                                  <a href="#" data-bs-toggle="modal" data-bs-target="#productsQuickView"><i class="bx bx-show"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-link-alt"></i></a>
                              </li>
                          </ul>
                      </div>
                      <div class="content">
                          <h3><a href="#">Stack pet collars</a></h3>
                          <div class="price">
                              <span class="new-price">$99.00</span>
                          </div>
                          <div class="rating">
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                          </div>
                      </div>
                  </div>
              </div>
              <div class="col-lg-3 col-md-6 col-sm-6">
                  <div class="single-products-box">
                      <div class="image">
                          <a href="#" class="d-block">
                              <img src="{{asset('homepage')}}/assets/img/products/products6.jpg" alt="products-image" />
                          </a>
                          <ul class="products-button">
                              <li>
                                  <a href="#"><i class="bx bx-cart-alt"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-heart"></i></a>
                              </li>
                              <li>
                                  <a href="#" data-bs-toggle="modal" data-bs-target="#productsQuickView"><i class="bx bx-show"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-link-alt"></i></a>
                              </li>
                          </ul>
                      </div>
                      <div class="content">
                          <h3><a href="#">Dog toy</a></h3>
                          <div class="price">
                              <span class="new-price">$15.00</span>
                          </div>
                          <div class="rating">
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                          </div>
                      </div>
                  </div>
              </div>
              <div class="col-lg-3 col-md-6 col-sm-6">
                  <div class="single-products-box">
                      <div class="image">
                          <a href="#" class="d-block">
                              <img src="{{asset('homepage')}}/assets/img/products/products7.jpg" alt="products-image" />
                          </a>
                          <ul class="products-button">
                              <li>
                                  <a href="#"><i class="bx bx-cart-alt"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-heart"></i></a>
                              </li>
                              <li>
                                  <a href="#" data-bs-toggle="modal" data-bs-target="#productsQuickView"><i class="bx bx-show"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-link-alt"></i></a>
                              </li>
                          </ul>
                      </div>
                      <div class="content">
                          <h3><a href="#">Plastic muzzle</a></h3>
                          <div class="price">
                              <span class="new-price">$29.00</span>
                              <span class="old-price">$35.00</span>
                          </div>
                          <div class="rating">
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                          </div>
                      </div>
                  </div>
              </div>
              <div class="col-lg-3 col-md-6 col-sm-6">
                  <div class="single-products-box">
                      <div class="image">
                          <a href="#" class="d-block">
                              <img src="{{asset('homepage')}}/assets/img/products/products8.jpg" alt="products-image" />
                          </a>
                          <ul class="products-button">
                              <li>
                                  <a href="#"><i class="bx bx-cart-alt"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-heart"></i></a>
                              </li>
                              <li>
                                  <a href="#" data-bs-toggle="modal" data-bs-target="#productsQuickView"><i class="bx bx-show"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-link-alt"></i></a>
                              </li>
                          </ul>
                      </div>
                      <div class="content">
                          <h3><a href="#">Pet toy</a></h3>
                          <div class="price">
                              <span class="new-price">$25.00</span>
                          </div>
                          <div class="rating">
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                          </div>
                      </div>
                  </div>
              </div>
          </div>
      </div>
  </div>
  <!-- End Products Area -->

  <!-- Start Offer Area -->
  <div class="offer-area pb-75">
      <div class="container">
          <div class="row justify-content-center">
              <div class="col-lg-6 col-md-6">
                  <div class="single-offer-box">
                      <a href="{{route('products')}}" class="d-block">
                          <img src="{{asset('homepage')}}/assets/img/offer/offer4.jpg" alt="offer-image" />
                      </a>
                  </div>
              </div>
              <div class="col-lg-6 col-md-6">
                  <div class="single-offer-box">
                      <a href="{{route('products')}}" class="d-block">
                          <img src="{{asset('homepage')}}/assets/img/offer/offer5.jpg" alt="offer-image" />
                      </a>
                  </div>
              </div>
          </div>
      </div>
  </div>
  <!-- End Offer Area -->

  <!-- Start About Area -->
  <div class="about-area pb-75">
      <div class="container">
          <div class="row align-items-center">
              <div class="col-lg-3 col-md-12">
                  <div class="about-image">
                      <img src="{{asset('homepage')}}/assets/img/about/about1.jpg" alt="about-image" />
                  </div>
              </div>
              <div class="col-lg-6 col-md-12">
                  <div class="about-text">
                      <h2>The Story of Our Journey</h2>
                      <span>Cras ultricies ligula sed magna dictum porta. Curabitur non nulla sit amet nisl tempus convallis quis ac lectus. Cras ultricies ligula sed magna dictum porta.</span>
                      <p>
                          We offer quality products at low prices every day. We have been in this business for most 20 years. We have been doing online shopping very confiden tly. Our customers like and trust us so much because of the
                          quality of our site's products. Cras ultricies ligula sed magna dictum porta low prices every day.
                      </p>
                  </div>
              </div>
              <div class="col-lg-3 col-md-12">
                  <div class="about-image">
                      <img src="{{asset('homepage')}}/assets/img/about/about2.jpg" alt="about-image" />
                  </div>
              </div>
          </div>
      </div>
  </div>
  <!-- End About Area -->

  <!-- Start Facility Area -->
  <div class="facility-area pb-75">
      <div class="container">
          <div class="row">
              <div class="col-lg-3 col-md-6 col-sm-6 col-6 mb-lg-0 mb-4">
                  <div class="facility-box h-100 mb-0">
                      <img src="{{asset('homepage')}}/assets/img/icon/icon1.png" alt="icon" />
                      <h3>Best collection</h3>
                  </div>
              </div>
              <div class="col-lg-3 col-md-6 col-sm-6 col-6 mb-lg-0 mb-4">
                  <div class="facility-box bg-fed3d1 h-100 mb-0">
                      <img src="{{asset('homepage')}}/assets/img/icon/icon2.png" alt="icon" />
                      <h3>Fast delivery</h3>
                  </div>
              </div>
              <div class="col-lg-3 col-md-6 col-sm-6 col-6 mb-lg-0 mb-4">
                  <div class="facility-box bg-a9d4d9 h-100 mb-0">
                      <img src="{{asset('homepage')}}/assets/img/icon/icon3.png" alt="icon" />
                      <h3>24/7 customer support</h3>
                  </div>
              </div>
              <div class="col-lg-3 col-md-6 col-sm-6 col-6 mb-lg-0 mb-4">
                  <div class="facility-box bg-fef2d1 h-100 mb-0">
                      <img src="{{asset('homepage')}}/assets/img/icon/icon4.png" alt="icon" />
                      <h3>Secured payment</h3>
                  </div>
              </div>
          </div>
      </div>
  </div>
  <!-- End Facility Area -->

  <div class="h2-working-process pb-75">
      <div class="container">
          <div class="row mb-60">
              <div class="col-lg-12">
                  <div class="section-title2 section-title text-center">
                      <h2>Three Step And enjoy your day.</h2>
                  </div>
              </div>
          </div>
          <div class="row">
              <div class="col-lg-12">
                  <div class="work-process-area">
                      <div class="work-process-card one">
                          <div class="sl-no">
                              <span>Step</span>
                              <h3>01</h3>
                          </div>
                          <div class="icon">
                              <img src="{{asset('homepage')}}/assets/images/icon/search2.svg" alt="" />
                          </div>
                          <div class="work-content text-center">
                              <h3>Select Service</h3>
                              <p>Read verified reviews by pet owners like you and choose a sitter who’s a great match for you .</p>
                          </div>
                      </div>
                      <div class="work-proces-arrow">
                          <img class="img-fluid" src="{{asset('homepage')}}/assets/images/bg/h2-work-proces-arrow.png" alt="" />
                      </div>
                      <div class="work-process-card two">
                          <div class="sl-no">
                              <span>Step</span>
                              <h3>02</h3>
                          </div>
                          <div class="icon">
                              <img src="{{asset('homepage')}}/assets/images/icon/appoinment2.svg" alt="" />
                          </div>
                          <div class="work-content text-center">
                              <h3>Book Your Day</h3>
                              <p>Read verified reviews by pet owners like you and choose a sitter who’s a great match for you .</p>
                          </div>
                      </div>
                      <div class="work-proces-arrow">
                          <img class="img-fluid" src="{{asset('homepage')}}/assets/images/bg/h2-work-proces-arrow.png" alt="" />
                      </div>
                      <div class="work-process-card three">
                          <div class="sl-no">
                              <span>Step</span>
                              <h3>03</h3>
                          </div>
                          <div class="icon">
                              <img src="{{asset('homepage')}}/assets/images/icon/relax2.svg" alt="" />
                          </div>
                          <div class="work-content text-center">
                              <h3>Have Relax</h3>
                              <p>Read verified reviews by pet owners like you and choose a sitter who’s a great match for you .</p>
                          </div>
                      </div>
                  </div>
              </div>
          </div>
      </div>
  </div>

  <!-- Start Feedback Area -->
  <div class="feedback-area pb-100">
      <div class="container">
          <div class="section-title">
              <h2>What Our Client Says</h2>
          </div>
          <div class="row align-items-center">
              <div class="col-lg-6 col-md-12">
                  <div class="feedback-slides owl-carousel owl-theme">
                      <div class="single-feedback-box">
                          <p>
                              “Praesent sapien massa, convallis a pellentesque nec, egestas non nisi. Vivamus suscipit tortor eget felis porttitor volutpat. Praesent sapien massa, convallis a pellentesque nec, egestas non nisi. Nulla
                              porttitor accumsan tincidunt. Vivamus magna justo, lacinia eget consectetur sed convallis at tellus.”
                          </p>
                          <div class="client-info">
                              <img src="{{asset('homepage')}}/assets/img/user/user1.jpg" alt="user" />
                              <h3>Kelly J. Brown</h3>
                              <span>Manager</span>
                          </div>
                      </div>
                      <div class="single-feedback-box">
                          <p>
                              “Praesent sapien massa, convallis a pellentesque nec, egestas non nisi. Vivamus suscipit tortor eget felis porttitor volutpat. Praesent sapien massa, convallis a pellentesque nec, egestas non nisi. Nulla
                              porttitor accumsan tincidunt. Vivamus magna justo, lacinia eget consectetur sed convallis at tellus.”
                          </p>
                          <div class="client-info">
                              <img src="{{asset('homepage')}}/assets/img/user/user2.jpg" alt="user" />
                              <h3>Sarah Taylor</h3>
                              <span>Developer</span>
                          </div>
                      </div>
                      <div class="single-feedback-box">
                          <p>
                              “Praesent sapien massa, convallis a pellentesque nec, egestas non nisi. Vivamus suscipit tortor eget felis porttitor volutpat. Praesent sapien massa, convallis a pellentesque nec, egestas non nisi. Nulla
                              porttitor accumsan tincidunt. Vivamus magna justo, lacinia eget consectetur sed convallis at tellus.”
                          </p>
                          <div class="client-info">
                              <img src="{{asset('homepage')}}/assets/img/user/user3.jpg" alt="user" />
                              <h3>James Andy</h3>
                              <span>Designer</span>
                          </div>
                      </div>
                  </div>
              </div>
              <div class="col-lg-6 xol-md-12">
                  <div class="video-box">
                      <img src="{{asset('homepage')}}/assets/img/video.jpg" alt="video-image" />
                      <a href="https://www.youtube.com/watch?v=ajPDgCNfbfY" class="popup-video"><i class="bx bx-play"></i></a>
                  </div>
              </div>
          </div>
      </div>
  </div>
  <!-- End Feedback Area -->
  @if(isset($products['list']) && count($products['list']))
  <!-- Start Products Area -->
  <div class="products-area pb-75">
      <div class="container">
          <div class="section-title">
              <h2>New Arrivals</h2>
          </div>
          <div class="products-slides owl-carousel owl-theme">
              @include('frontend.partials.featured_products')                
          </div>
      </div>
  </div>
  @endif
  <!-- End Products Area -->

  <!-- Start Offer Area -->
  <div class="offer-area pb-75">
      <div class="container">
          <div class="single-offer-box">
              <a href="{{route('products')}}" class="d-block">
                  <img src="{{asset('homepage')}}/assets/img/offer/offer6.jpg" alt="offer-image" />
              </a>
          </div>
      </div>
  </div>
  <!-- End Offer Area -->
@if(isset($brands) && count($brands))
  <!-- Start Brands Area -->
  <div class="brands-area pb-75">
      <div class="container">
          <div class="section-title">
              <h2>Top Brands</h2>
          </div>
          <div class="row justify-content-center align-items-center">
            <div class="brands-slides owl-carousel owl-theme"> 
              @foreach($brands as $b_key=>$b_row)
                  @if($b_row->image)
                    <div class="single-brands-box">
                        <a href="#" class="d-block">
                            <img src="{{ config('app.asset_url') . $b_row->image}}" alt="brands" />
                        </a>
                    </div>
                  @endif
              @endforeach
             </div>
          </div>
      </div>
  </div>
  <!-- End Brands Area -->
  @endif
{{--
  <!-- Start Products Area -->
  <div class="products-area pb-75" style="display: none;">
      <div class="container">
          <div class="section-title">
              <h2>Special Offers</h2>
          </div>
          <div class="row justify-content-center">
              <div class="col-xl-6 col-lg-12 col-md-12 col-sm-12">
                  <div class="offer-box">
                      <div class="row align-items-center">
                          <div class="col-lg-6 col-md-6">
                              <div class="image">
                                  <img src="{{asset('homepage')}}/assets/img/offer/offer7.png" alt="offer-image" />
                              </div>
                          </div>
                          <div class="col-lg-6 col-md-6">
                              <div class="content">
                                  <h3><a href="#">Premium lamb rice</a></h3>
                                  <span class="price">$240.00</span>
                                  <div class="rating">
                                      <i class="bx bxs-star"></i>
                                      <i class="bx bxs-star"></i>
                                      <i class="bx bxs-star"></i>
                                      <i class="bx bxs-star"></i>
                                      <i class="bx bxs-star"></i>
                                  </div>
                                  <p>Lorem ipsum dolor sit amet, consec tetur adipiscing elit, sed do eiusmod tempor.</p>
                                  <h3>Place an order now</h3>
                                  <span class="discount">Enjoy 30% OFF</span>
                                  <div class="counter-class" data-date="2022-12-24 24:00:00">
                                      <div><span class="counter-days"></span> Days</div>
                                      <div><span class="counter-hours"></span> Hours</div>
                                      <div><span class="counter-minutes"></span> Minutes</div>
                                      <div><span class="counter-seconds"></span> Seconds</div>
                                  </div>
                                  <a href="#" class="default-btn"><span>Shop Now</span></a>
                              </div>
                          </div>
                      </div>
                  </div>
              </div>
              <div class="col-xl-3 col-lg-6 col-md-6 col-sm-6">
                  <div class="single-products-box">
                      <div class="image">
                          <a href="#" class="d-block">
                              <img src="{{asset('homepage')}}/assets/img/products/products13.jpg" alt="products-image" />
                          </a>
                          <ul class="products-button">
                              <li>
                                  <a href="#"><i class="bx bx-cart-alt"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-heart"></i></a>
                              </li>
                              <li>
                                  <a href="#" data-bs-toggle="modal" data-bs-target="#productsQuickView"><i class="bx bx-show"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-link-alt"></i></a>
                              </li>
                          </ul>
                      </div>
                      <div class="content">
                          <h3><a href="#">Premium beef rice</a></h3>
                          <div class="price">
                              <span class="new-price">$139.00</span>
                              <span class="old-price">$200.00</span>
                          </div>
                          <div class="rating">
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                          </div>
                      </div>
                  </div>
              </div>
              <div class="col-xl-3 col-lg-6 col-md-6 col-sm-6">
                  <div class="single-products-box">
                      <div class="image">
                          <a href="#" class="d-block">
                              <img src="{{asset('homepage')}}/assets/img/products/products14.jpg" alt="products-image" />
                          </a>
                          <ul class="products-button">
                              <li>
                                  <a href="#"><i class="bx bx-cart-alt"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-heart"></i></a>
                              </li>
                              <li>
                                  <a href="#" data-bs-toggle="modal" data-bs-target="#productsQuickView"><i class="bx bx-show"></i></a>
                              </li>
                              <li>
                                  <a href="#"><i class="bx bx-link-alt"></i></a>
                              </li>
                          </ul>
                      </div>
                      <div class="content">
                          <h3><a href="#">Premium pork rice</a></h3>
                          <div class="price">
                              <span class="new-price">$100.00</span>
                              <span class="old-price">$120.00</span>
                          </div>
                          <div class="rating">
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bxs-star"></i>
                              <i class="bx bx-star"></i>
                          </div>
                      </div>
                  </div>
              </div>
          </div>
      </div>
  </div>
  <!-- End Products Area -->

  <!-- Start Facility Area -->
  <div class="facility-area" style="display: none;">
      <div class="container">
          <div class="facility-inner">
              <div class="row">
                  <div class="col-lg-3 col-md-3 col-sm-6 col-6">
                      <div class="single-facility-box">
                          <img src="{{asset('homepage')}}/assets/img/icon/icon1.png" alt="icon" />
                          <h3>Best collection</h3>
                      </div>
                  </div>
                  <div class="col-lg-3 col-md-3 col-sm-6 col-6">
                      <div class="single-facility-box">
                          <img src="{{asset('homepage')}}/assets/img/icon/icon2.png" alt="icon" />
                          <h3>Fast delivery</h3>
                      </div>
                  </div>
                  <div class="col-lg-3 col-md-3 col-sm-6 col-6">
                      <div class="single-facility-box">
                          <img src="{{asset('homepage')}}/assets/img/icon/icon3.png" alt="icon" />
                          <h3>24/7 customer support</h3>
                      </div>
                  </div>
                  <div class="col-lg-3 col-md-3 col-sm-6 col-6">
                      <div class="single-facility-box">
                          <img src="{{asset('homepage')}}/assets/img/icon/icon4.png" alt="icon" />
                          <h3>Secured payment</h3>
                      </div>
                  </div>
              </div>
          </div>
      </div>
  </div>
  <!-- End Facility Area -->

  <!-- Start Blog Area -->
  <div class="blog-area pt-100 pb-75">
      <div class="container">
          <div class="section-title">
              <h2>Latest Blog</h2>
          </div>
          <div class="row justify-content-center">
              <div class="col-lg-4 col-md-6">
                  <div class="single-blog-post">
                      <div class="image">
                          <a href="#" class="d-block">
                              <img src="{{asset('homepage')}}/assets/img/blog/blog1.jpg" alt="blog-image" />
                          </a>
                      </div>
                      <div class="content">
                          <span class="date"> <span>10 Aug</span> 2021 </span>
                          <a href="#" class="category">Training</a>
                          <h3><a href="#">Properly a pet training guide</a></h3>
                      </div>
                  </div>
              </div>
              <div class="col-lg-4 col-md-6">
                  <div class="single-blog-post">
                      <div class="image">
                          <a href="#" class="d-block">
                              <img src="{{asset('homepage')}}/assets/img/blog/blog2.jpg" alt="blog-image" />
                          </a>
                      </div>
                      <div class="content">
                          <span class="date"> <span>11 Aug</span> 2021 </span>
                          <a href="#" class="category">Behaviour</a>
                          <h3><a href="#">The exact rules of how to travel with pets</a></h3>
                      </div>
                  </div>
              </div>
              <div class="col-lg-4 col-md-6">
                  <div class="single-blog-post">
                      <div class="image">
                          <a href="#" class="d-block">
                              <img src="{{asset('homepage')}}/assets/img/blog/blog3.jpg" alt="blog-image" />
                          </a>
                      </div>
                      <div class="content">
                          <span class="date"> <span>12 Aug</span> 2021 </span>
                          <a href="#" class="category">Solutions</a>
                          <h3><a href="#">Creating proper guidelines for pet food </a></h3>
                      </div>
                  </div>
              </div>
          </div>
      </div>
  </div>
  <!-- End Blog Area -->
--}}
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