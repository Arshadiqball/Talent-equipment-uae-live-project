<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <title>Talent Equipment Oil & Natural Gas | Best Sanitary Ware Products Bathroom Fittings Online in Al Ain</title>
    <!-- Stylesheets -->
    <link href="{{asset('web_assets/assets/css/bootstrap.css')}}" rel="stylesheet">
    <link href="{{asset('web_assets/assets/css/style.css')}}" rel="stylesheet">
    <link href="{{asset('web_assets/assets/css/jquery.rateyo.min.css')}}" rel="stylesheet">
    <link href="{{asset('web_assets/assets/css/custom.css')}}" rel="stylesheet">
    <!-- Responsive File -->
    <link href="{{asset('web_assets/assets/css/responsive.css')}}" rel="stylesheet">

    <link
        href="https://fonts.googleapis.com/css2?family=Roboto+Condensed:ital,wght@0,300;0,400;0,700;1,300;1,400;1,700&amp;display=swap"
        rel="stylesheet">
    <link
        href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,100;0,300;0,400;0,500;0,700;0,900;1,100;1,300;1,400;1,500;1,700;1,900&amp;display=swap"
        rel="stylesheet">

    <!-- <link rel="shortcut icon" href="assets/images/favicon.png" type="image/x-icon">
<link rel="icon" href="assets/images/favicon.png" type="image/x-icon"> -->

    <!-- Responsive -->
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=0">
    <!--[if lt IE 9]><script src="https://cdnjs.cloudflare.com/ajax/libs/html5shiv/3.7.3/html5shiv.js"></script><![endif]-->
    <!--[if lt IE 9]><script src="js/respond.js"></script><![endif]-->
        @php
            $contact = \App\Models\ContactUsSetting::first();
            if($contact == null){
                $contact  = new \App\Models\ContactUsSetting();
            }
             
        $services = \App\Models\Services::where(['services.deleted' => 0])
        // ->orderBy('services.created_at', 'asc')
        ->orderBy('sort_order', 'asc')
        ->get();
        @endphp

        @yield('metaTags')
        @yield('css')
</head>

<body>

<div class="page-wrapper">



        <!-- Main Header -->
        <header class="main-header">
            <!-- Header Top -->
            <div class="header-top">
                <div class="auto-container">
                    <div class="inner">
                        <div class="location">
                            <p><i class="fas fa-map-marker-alt"></i><span>Main Office</span> Abu Dhabi</p>
                        </div>
                        <div class="mail"><a href="#"><i class="fa fa-envelope"></i>Official Mail:
                                Lab@talentoilfields.com</a></div>
                        <div class="social-links clearfix">
                            <ul>
                                <li><a href="#"><span class="fab fa-pinterest"></span></a></li>
                                <li><a href="#"><span class="fab fa-twitter"></span></a></li>
                                <li><a href="#"><span class="fab fa-facebook"></span></a></li>
                            </ul>
                        </div>
                        <div class="author"><a href="#"><span class="fa fa-user"></span></a></div>
                    </div>
                </div>
            </div>

            <!-- Header Upper -->
            <div class="header-upper">
                <div class="auto-container">
                    <div class="top-left">
                        <!--Logo-->
                        <div class="logo-box">
                            <div class="logo"><a href="{{url('')}}"><img src="{{asset('web_assets')}}/assets/images/logo.png" alt=""></a></div>
                        </div>
                    </div>
                    <div class="inner-container">
                        <!--Nav Box-->
                        <div class="nav-outer clearfix">
                            <!--Mobile Navigation Toggler-->
                            <div class="mobile-nav-toggler"><span class="icon fal fa-bars"></span></div>

                            <!-- Main Menu -->
                            <nav class="main-menu navbar-expand-md navbar-light">
                                <div class="collapse navbar-collapse show clearfix" id="navbarSupportedContent">
                                    <ul class="navigation clearfix">
                                        <li><a href="{{url('/')}}">Home</a>
                                        </li>

                                        <li><a href="{{route('about_us')}}">About Us</a>
                                            <!-- <ul>
                                                <li><a href="about.html">About Us</a></li>
                                                <li><a href="#">Our Team</a></li>
                                                <li><a href="portfolio.html">Our Portfolio</a></li>
                                                <li><a href="work.html">Latest Gallery</a></li>
                                                <li><a href="testimonials-1.html">Testimonials</a></li>
                                                <li><a href="#">Some Faq</a></li>
                                                <li><a href="pricing.html">Pricing Plan</a></li>
                                                <li><a href="#">Why Choose Us</a></li>
                                                <li><a href="history-1.html">Our History</a></li>
                                                <li><a href="#">Register Login</a></li>
                                            </ul> -->
                                        </li>
                                        <li class="dropdown"><a href="{{route('divisions')}}">Products <i class="fas fa-chevron-down"></i></a> 
                                            <ul>
                                                @php 
                                                $industries = \App\Models\IndustryTypes::fetchActive();
                                                @endphp

                                                @foreach($industries as $each)
                                                <li><a href="{{route('products').'?industry='.$each->id}}">{{$each->name}}</a></li>
                                                @endforeach
                                                
                                            </ul>
                                        </li>
                                        <li><a href="{{route('contact_us')}}">Contact Us</a>
                                            <!-- <ul>
                                                <li class="dropdown"><a href="about-1.html">About</a>
                                                    <ul>
                                                        <li><a href="about-1.html">About 01</a></li>
                                                        <li><a href="about-2.html">About 02</a></li>
                                                        <li><a href="about-3.html">About 03</a></li>
                                                        <li><a href="about-4.html">About 04</a></li>
                                                    </ul>
                                                </li>
                                                <li class="dropdown"><a href="service-1.html">Service</a>
                                                    <ul>
                                                        <li><a href="service-1.html">Service 01</a></li>
                                                        <li><a href="service-2.html">Service 02</a></li>
                                                        <li><a href="service-3.html">Service 03</a></li>
                                                        <li><a href="service-4.html">Service 04</a></li>
                                                        <li><a href="service-5.html">Service 05</a></li>
                                                    </ul>
                                                </li>
                                                <li class="dropdown"><a href="portfolio-1.html">Portfolio</a>
                                                    <ul>
                                                        <li><a href="portfolio-1.html">Portfolio 01</a></li>
                                                        <li><a href="portfolio-2.html">Portfolio 02</a></li>
                                                    </ul>
                                                </li>
                                                <li class="dropdown"><a href="history-1.html">History</a>
                                                    <ul>
                                                        <li><a href="history-1.html">History 01</a></li>
                                                        <li><a href="history-2.html">History 02</a></li>
                                                    </ul>
                                                </li>
                                                <li class="dropdown"><a href="why-choose-us-1.html">Why Choose Us</a>
                                                    <ul>
                                                        <li><a href="why-choose-us-1.html">Why Choose Us 01</a></li>
                                                        <li><a href="why-choose-us-2.html">Why Choose Us 02</a></li>
                                                        <li><a href="why-choose-us-3.html">Why Choose Us 03</a></li>
                                                    </ul>
                                                </li>
                                                <li class="dropdown"><a href="testimonials-1.html">Testimonials</a>
                                                    <ul>
                                                        <li><a href="testimonials-1.html">Testimonials 01</a></li>
                                                        <li><a href="testimonials-2.html">Testimonials 02</a></li>
                                                        <li><a href="testimonials-3.html">Testimonials 03</a></li>
                                                        <li><a href="testimonials-4.html">Testimonials 04</a></li>
                                                    </ul>
                                                </li>
                                                <li class="dropdown"><a href="contact-1.html">Contact</a>
                                                    <ul>
                                                        <li><a href="contact-1.html">Contact 01</a></li>
                                                        <li><a href="contact-2.html">Contact 02</a></li>
                                                    </ul>
                                                </li>
                                            </ul> -->
                                        </li>
                                        <!-- <li class="dropdown"><a href="#">Blog</a>
                                        <ul>
                                            <li><a href="#">Blog Grid</a></li>
                                            <li><a href="blog-2.html">Blog Standard</a></li>
                                            <li><a href="#">Blog Details</a></li>
                                        </ul>
                                    </li> -->
                                        <!-- <li><a href="#">Contact</a></li> -->
                                    </ul>
                                </div>
                            </nav>
                            <!-- Main Menu End-->

                            <!-- /.main-nav__right -->
                            <div class="main-nav__right">
                                <!-- <a href="#" class="search-popup__toggler"><i class="fas fa-search"></i></a> -->
                                <a class="sidemenu-icon side-content__toggler" href="#"><i
                                        class="muzex-icon-menu"></i></a>
                                <!-- Cart Btn -->
                                <div class="cart-btn">
                                    <a href="{{route('cart')}}" title="">
                                        <i class="fas fa-shopping-cart"></i>
                                        <span class="count cart_count">0</span>
                                    </a>
                                    <input type="hidden" value="{{ route('cart_count') }}" id="cart_count_url" name="cart_count_url">
                                </div>
                                @if(\Auth::user())
                                 @if (Auth::check() && auth()->user()->role == '2') 
                                <div class="drop-down">
                                    <div id="dropDown" class="drop-down__button">
                                        <span class="drop-down__name"><div class="user-dropdown-menu"><span class="fas fa-user"></span> My Account</div> <span class="fas fa-angle-down"></span></span>
                                    </div>
                                    
                                    <div class="drop-down__menu-box">
                                        <ul class="drop-down__menu">
                                            <li data-name="" class="drop-down__item"><a href="{{route('user.my_account')}}">My Account<a></li>
                                            <li data-name="" class="drop-down__item"><a href="javascript:void(0);" data-toggle="modal" data-target="#modallgout">Logout</a> </li>
                                        </ul>
                                    </div>
                                </div>
                                        @endif
                                        @else

                                <div class="number scroll-link"><a href="{{route('user_login')}}">Login/Register</a></div>
                                
                                @endif
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!--End Header Upper-->

            <!-- Sticky Header  -->
            <div class="sticky-header">
                <div class="auto-container clearfix">
                    <!--Logo-->
                    <div class="logo pull-left">
                        <a href="{{url('')}}" title=""><img src="{{asset('web_assets/assets/images/logo.png')}}" alt="" title=""></a>
                    </div>
                    <!--Right Col-->
                    <div class="pull-right">
                        <!-- Main Menu -->
                        <nav class="main-menu clearfix">
                            <!--Keep This Empty / Menu will come through Javascript-->
                        </nav><!-- Main Menu End-->
                    </div>
                </div>
            </div><!-- End Sticky Menu -->

            <!-- Mobile Menu  -->
            <div class="mobile-menu">
                <div class="menu-backdrop"></div>
                <div class="close-btn"><span class="icon flaticon-focus"></span></div>

                <nav class="menu-box">
                    <div class="nav-logo"><a href="#"><img src="assets/images/logo.png" alt="" title=""></a>
                    </div>
                    <div class="menu-outer">
                        <!--Here Menu Will Come Automatically Via Javascript / Same Menu as in Header--></div>
                    <!--Social Links-->
                    <div class="social-links">
                        <ul class="clearfix">
                            <li><a href="#"><span class="fab fa-twitter"></span></a></li>
                            <li><a href="#"><span class="fab fa-facebook-square"></span></a></li>
                            <li><a href="#"><span class="fab fa-pinterest-p"></span></a></li>
                            <li><a href="#"><span class="fab fa-instagram"></span></a></li>
                            <li><a href="#"><span class="fab fa-youtube"></span></a></li>
                        </ul>
                    </div>
                </nav>
            </div><!-- End Mobile Menu -->
        </header>
        <!-- End Main Header -->
    

        




   