<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width,initial-scale=1.0,user-scalable=0,minimal-ui">
    <meta name="description" content="">
    <meta name="keywords" content="">
    <meta name="author" content="DXB APPS">
    <title>{{ config('app.name') }}</title>
    <link rel="apple-touch-icon" sizes="180x180" href="{{asset('theme-assets')}}/assets/img/favicon/apple-touch-icon.png">
    <link rel="icon" type="image/png" sizes="32x32" href="{{asset('theme-assets')}}/assets/img/favicon/favicon-32x32.png">
    <link rel="icon" type="image/png" sizes="16x16" href="{{asset('theme-assets')}}/assets/img/favicon/favicon-16x16.png">
    <link rel="manifest" href="{{asset('theme-assets')}}/assets/img/favicon/site.webmanifest">
    <link rel="mask-icon" href="{{asset('theme-assets')}}/assets/img/favicon/safari-pinned-tab.svg" color="#5bbad5">
    <meta name="msapplication-TileColor" content="#da532c">
    <meta name="theme-color" content="#ffffff">
    <meta name="csrf-token" content="{{csrf_token()}}">
    <link href="https://fonts.googleapis.com/css2?family=Nunito:ital,wght@0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;0,1000;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900;1,1000&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="{{asset('homepage')}}/css/bootstrap.css">
  <link rel="stylesheet" href="{{asset('homepage')}}/slick/slick.min.css">
  <link rel="stylesheet" href="{{asset('homepage')}}/web_assets/plugins/select2/select2.min.css">
  <link rel="stylesheet" href="{{asset('homepage/css')}}/jquery-ui.css"/>
  <link rel="stylesheet" href="{{asset('homepage')}}/web_assets/fonts/fontawesome-5/css/all.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/boxicons/2.1.4/css/boxicons.min.css" integrity="sha512-cn16Qw8mzTBKpu08X0fwhTSv02kK/FojjNLz0bwp2xJ4H+yalwzXKFw/5cLzuBZCxGWIA+95X4skzvo8STNtSg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
  <link rel="stylesheet" href="{{asset('homepage')}}/css/main.css">
  <link rel="stylesheet" href="{{asset('homepage')}}/css/spacing.css">
  <link rel="stylesheet" href="{{asset('homepage/new')}}/newglobal.css">

  <link rel="stylesheet" href="{{asset('homepage/new')}}/globalresponsive.css">

    <style>
      #overlayer{
    display: -webkit-box;
    display: -ms-flexbox;
    -webkit-box-pack: center;
    -webkit-box-align: center;
    display: -webkit- flex;
    display: -ms- flex;
    display: flex;
    -ms-flex-pack: center;
    justify-content: center;
    -ms-flex-align: center;
    align-items: center;
    height: 100vh;
    background: #ffffff;
    position: fixed;
    z-index: 999999;
    width: 100%;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
  }

  .back__loader_logo {
    position: absolute;
  }

  .back__loader_logo img{
    width: 120px;
    height: auto;
  }

  #back__circle_loader {
    width: 150px;
    height: 150px;
    border-style: solid;
    border-width: 5px;
    border-top-color: #9c2ff7;
    border-right-color: #9c2ff7;
    border-bottom-color: #6ab0e1;
    border-left-color: #6ab0e1;
    border-radius: 50%;
    -webkit-animation: spinLoader 2s linear infinite;
    animation: spinLoader 2s linear infinite;
  }

  @-webkit-keyframes spinLoader {
    0% {
      -webkit-transform: rotate(0deg);
      transform: rotate(0deg);
    }

    100% {
      -webkit-transform: rotate(360deg);
      transform: rotate(360deg);
    }
  }

  @keyframes spinLoader {
    0% {
      -webkit-transform: rotate(0deg);
      transform: rotate(0deg);
    }

    100% {
      -webkit-transform: rotate(360deg);
      transform: rotate(360deg);
    }
  }

        .position_sec .position_wrapper .accordion > .card .card-body h1 {
            font-size: 32px;
            font-weight: 500;
            line-height: 1.2;
            color: #AE00FF;
            font-family: "Poppins", sans-serif;
        }
        .position_sec .position_wrapper .accordion > .card .card-body h2 {
            font-size: 24px;
            font-weight: 500;
            line-height: 1.2;
            color: #AE00FF;
            font-family: "Poppins", sans-serif;
        }
        .pagination {
            display: flex !important;
            padding-left: 0 !important;
            list-style: none !important;
            border-radius: 0.357rem !important;
        }
        .page-item {
            border-radius: 5rem !important;
            margin: 2px !important;
        }
        .page-item.active {
            background-color: #F3F2F7 !important;
            border-radius: 5rem !important;
        }
        .page-item.active .page-link {
            z-index: 3;
            border-radius: 5rem;
            background-color: #7367F0;
            color: #FFF!important;
            font-weight: 600;
        }
        .page-item:not(.first) .page-link, .page-item:not(.last) .page-link, .page-item:not(.next-item) .page-link, .page-item:not(.prev-item) .page-link {
            line-height: 1.3;
        }
        .page-link {
            color: #7367F0 !important;
            transition: 0.5s all ease;
            font-size: 18px !important;
            padding: 8px 15px !important;
            border-color: rgba(70, 74, 192, 0.76) !important;
            border-radius: 5rem !important;
        }

        .splidu-profile-dropdown {
            background: transparent;
            border: 0;
            display: flex;
            align-items: center;
            color: #fff;
            transition: 0.5s all ease;
        }

        .splidu-profile-dropdown-inner{
          width: 220px !important;
          padding: 0;
          overflow: hidden;
        }
        .splidu-profile-dropdown-inner .dropdown-item {
            padding: 10px 15px;
        }
        .splidu-profile-dropdown-inner .dropdown-item:hover{
          background: linear-gradient(250.94deg, #00AEFF 11.59%, #FF08C9 79.07%);
          color: #fff;
        }
        .splidu-profile-dropdown i{
          color: #000;
          font-size: 24px;
          transition: 0.5s all ease;
        }
        .splidu-profile-dropdown.show i, .splidu-profile-dropdown.show svg{
          transform: rotate(-180deg);
        }
        .splidu-profile-dropdown img{
            border-radius: 50rem;
            margin-right: 5px;
            width: 40px;
            height: 40px;
        }
    </style>
    <script type="text/javascript">
        var clevertap = {event:[], profile:[], account:[], onUserLogin:[], notifications:[], privacy:[]};
         // replace with the CLEVERTAP_ACCOUNT_ID with the actual ACCOUNT ID value from your Dashboard -> Settings page
        clevertap.account.push({"id": "{{config('app.CleverTap_Account_Id')}}"});
        clevertap.privacy.push({optOut: false}); //set the flag to true, if the user of the device opts out of sharing their data
        clevertap.privacy.push({useIP: false}); //set the flag to true, if the user agrees to share their IP data
         (function () {
                 var wzrk = document.createElement('script');
                 wzrk.type = 'text/javascript';
                 wzrk.async = true;
                 wzrk.src = ('https:' == document.location.protocol ? 'https://d2r1yp2w7bby2u.cloudfront.net' : 'http://static.clevertap.com') + '/js/clevertap.min.js';
                 var s = document.getElementsByTagName('script')[0];
                 s.parentNode.insertBefore(wzrk, s);
          })();
    </script>
    @if(request ()->getHttpHost ()  && str_replace('www.', '', request ()->getHttpHost ()) == 'splidu.com') 
    <!-- Google tag (gtag.js) -->
    <script async src="https://www.googletagmanager.com/gtag/js?id=G-Y15X3V5965"></script>
    <script>
      window.dataLayer = window.dataLayer || [];
      function gtag(){dataLayer.push(arguments);}
      gtag('js', new Date());
    
      gtag('config', 'G-Y15X3V5965');
    </script>
    @endif

</head>
<body>
<div id="overlayer">
        <div id="back__circle_loader"></div>
        <div class="back__loader_logo animate__pulse animate__repeat-infinite"><img
                src="{{asset('homepage')}}/images/logo/logo.svg" alt=""></div>
    </div>

<!-- ============= COMPONENT ============== -->
<header class="header" id="header-1">
  <nav id="navbar_top" class="navbar navbar-expand-lg">
    <div class="container">
       <a class="navbar-brand" href="{{route('home_page')}}">
          <img src="{{asset('homepage')}}/images/logo/logo.svg" class="img-fluid" alt="">
       </a>

       <!-- User Login Dropdown For Mobile Starts Here -->
       <div class="dropdown dropdown-login position-relative d-block d-lg-none">

           @if(Auth::check() && Auth::user()->user_type == 'user')
               <button class="dropdown splidu-profile-dropdown" data-bs-toggle="dropdown"
                       aria-expanded="false">
                              <span class="">
                                  @if (auth()->user()->PROFILE_PIC())
                                      <img src="{{auth()->user()->PROFILE_PIC()}}" width="30"/>
                                  @else
                                      <img src="{{asset('homepage/web_assets')}}/image/user/1.png" alt="" width="30">
                                  @endif
                              </span>
                   <i class="fa-solid fa-angle-down text-black"></i>
               </button>
               <ul class="splidu-profile-dropdown-inner dropdown-menu dropdown-menu-end"
                   id="splidu-profile-inner">
                   <li>
                       <a href="{{route('user.my_account')}}" class="dropdown-item">
                           <i class="fa-regular fa-user dropdown-icon"></i> Profile
                       </a>
                   </li>
                   <li><hr class="dropdown-divider m-0"></li>
                   <li>
                       <a class="dropdown-item" href="{{route('user.my-wallet')}}" >
                           <i class="bx bx-wallet dropdown-icon"></i> My Wallet
                       </a>
                   </li>
                   <li><hr class="dropdown-divider m-0"></li>
                   <li>

                       <a class="dropdown-item"  href="{{route('user.orders')}}" >
                           <i class="bx bx-cart-alt dropdown-icon"></i> My Bookings
                       </a>
                   </li>
                   <li><hr class="dropdown-divider m-0"></li>
                   <li>
                       <a class="dropdown-item" href="{{route('user.my-favorite')}}" >
                           <i class='bx bxs-heart dropdown-icon'></i> Favourite
                       </a>
                   </li>
                   <li><hr class="dropdown-divider m-0"></li>
                   <li>
                       <a class="dropdown-item" href="{{route('user.address_list')}}" >
                           <i class='bx bxs-map dropdown-icon'></i> My Locations
                       </a>
                   </li>
                   <li><hr class="dropdown-divider m-0"></li>
                    <li>

                        <a class="dropdown-item"  href="{{route('user.chat_list')}}" >
                            <i class="bx bx-message-rounded-check dropdown-icon"></i> Messages
                        </a>
                    </li>

                   <li><hr class="dropdown-divider m-0"></li>
                   <li>
                       <a class="dropdown-item" href="{{route('user.change-password')}}" >
                           <i class="bx bxs-key dropdown-icon"></i> Change Password
                       </a>
                   </li>
                   <li><hr class="dropdown-divider m-0"></li>
                   <li>
                       <a class="dropdown-item" href="{{route('user.change-mobile')}}" >
                           <i class="bx bxs-key dropdown-icon"></i> Change Mobile Number
                       </a>
                   </li>
                   
                   <li><hr class="dropdown-divider m-0"></li>
               <!-- <a href="{{route('home_page')}}" class="dropdown-item">
                              <i class="fa-solid fa-right-from-bracket dropdown-icon"></i> Logout
                          </a> -->
                   <li>
                       <a class="dropdown-item" href="#"
                          onclick="event.preventDefault();document.getElementById('logout-form').submit();">
                           <i class="fa-solid fa-right-from-bracket dropdown-icon"></i> <span>Log Out</span>
                           <form id="logout-form" action="{{route('user.logout')}}" method="post" class="d-none">
                               @csrf
                           </form>
                       </a>
                   </li>
               </ul>
           @else
              <button class="btn btn-custom dropdown-toggle" type="button" id="loginbtns" data-bs-toggle="dropdown" aria-expanded="false">
                Login
              </button>
              <ul class="dropdown-menu" aria-labelledby="loginbtns">
                <!-- <li><a class="dropdown-item" href="{{route('user_login')}}">Login</a></li>
                <li><hr class="dropdown-divider m-0"></li>
                <li><a class="dropdown-item" href="{{route('register')}}">Register</a></li>
                <li><hr class="dropdown-divider m-0"></li>
                <li><a class="dropdown-item" href="{{route('user_login')}}">Chef Login</a></li>
                <li><hr class="dropdown-divider m-0"></li>
                <li><a class="dropdown-item" href="{{route('chef.register')}}">Become a host</a></li> -->
                <li><a class="dropdown-item" href="{{route('user_login')}}">Guest</a></li>
                <li><hr class="dropdown-divider m-0"></li>
                <li><a class="dropdown-item" href="{{route('chef.login')}}">Host</a></li>
              </ul>
           @endif
        </div>
        <!-- User Login Dropdown Ends Here -->


          <!-- Login For Mobile Starts Here -->
        <!-- <div class="dropdown d-block d-lg-none">
          <button class="dropdown splidu-profile-dropdown" data-bs-toggle="dropdown" aria-expanded="false">
                <span class="">
                        <img src="{{asset('homepage/web_assets')}}/image/user/1.png" alt="" width="30">
                </span>
                <i class='bx bx-chevron-down'></i>
          </button>
          <ul class="splidu-profile-dropdown-inner dropdown-menu dropdown-menu-end" id="splidu-profile-inner">
              <li><a href="#!" class="dropdown-item"> <i class="bx bx-user dropdown-icon"></i> Profile </a></li>
              <li><hr class="dropdown-divider m-0"></li>
              <li><a class="dropdown-item" href="#!"> <i class="bx bx-wallet dropdown-icon"></i> My Wallet </a></li>
              <li><hr class="dropdown-divider m-0"></li>
              <li><a class="dropdown-item" href="#!"> <i class="bx bx-cart-alt dropdown-icon"></i> Orders </a></li>
              <li><hr class="dropdown-divider m-0"></li>
              <li><a class="dropdown-item" href="#!"> <i class="bx bxs-heart dropdown-icon"></i> Favourite </a></li>
              <li><hr class="dropdown-divider m-0"></li>
              <li><a class="dropdown-item" href="#!"> <i class="bx bxs-key dropdown-icon"></i> Change Mobile </a></li>
              <li><hr class="dropdown-divider m-0"></li>
              <li><a class="dropdown-item" href="#!"> <i class="bx bxs-key dropdown-icon"></i> Change Password </a></li>
              <li><hr class="dropdown-divider m-0"></li>
              <li><a class="dropdown-item" href="#">
                  <i class="bx bx-log-out dropdown-icon"></i> <span>Log Out</span>
              </a></li>
          </ul>
        </div> -->

        <!-- Login For Mobile Ends Here -->

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#main_nav"  aria-expanded="false" aria-label="Toggle navigation">
         <span class="navbar-toggler-icon"></span>
      </button>

     <div class="collapse navbar-collapse" id="main_nav">


     <ul class="navbar-nav ms-auto">
       <li class="nav-item {{ is_active('home_page') }}">
        <a class="nav-link" href="{{route('home_page')}}"> Home</a>
      </li>
      <li class="nav-item {{ is_active('story') }}">
        <a class="nav-link" href="{{route('story')}}"> Story</a>
      </li>
      <li class="nav-item {{ is_active('hosts') }}">
        <a class="nav-link" href="{{route('hosts')}}"> Hosts</a>
      </li>
      <li class="nav-item {{ is_active('experiences') }}">
        <a class="nav-link" href="{{route('experiences')}}"> Experiences</a>
      </li>
      <li class="nav-item {{ is_active('faqs') }}">
        <a class="nav-link" href="{{route('faqs')}}"> FAQs</a>
      </li>
      <!-- <li class="nav-item {{ is_active('reservations') }}">
        <a class="btn btn-custom" href="{{route('reservations')}}"> Reservations</a>
      </li> -->
      <!-- <li class="searchbar nav-item position-relative">
        <a href="#!" class="btnsearch nav-link"><i class='bx bx-search'></i></a>
        <div class="togglesearch">
            <input type="text" placeholder="">
            <input type="button" value="Search">
        </div>
      </li> -->
      <li class="nav-item">
        <!-- <a class="btn btn-custom" href="{{route('chef.login')}}">Become a host</a> -->


        <!-- Login For Desktop Starts Here -->

            <div class="header-btn header-btn-l1 ms-auto d-xs-inline-flex d-none position-relative d-lg-block">

                @if(Auth::check() && Auth::user()->user_type == 'user')
                    <button class="dropdown splidu-profile-dropdown" data-bs-toggle="dropdown"
                            aria-expanded="false">
                              <span class="">
                                  @if (auth()->user()->PROFILE_PIC())
                                      <img src="{{auth()->user()->PROFILE_PIC()}}" width="40"/>
                                  @else
                                      <img src="{{asset('homepage/web_assets')}}/image/user/1.png" alt="" width="40">
                                  @endif
                              </span>
                        <i class="fa-solid fa-angle-down text-black"></i>
                    </button>
                    <ul class="splidu-profile-dropdown-inner dropdown-menu dropdown-menu-end"
                        id="splidu-profile-inner">
                        <li>
                            <a href="{{route('user.my_account')}}" class="dropdown-item">
                                <i class="fa-regular fa-user dropdown-icon"></i> Profile
                            </a>
                        </li>
                        <li><hr class="dropdown-divider m-0"></li>
                        <li>
                            <a class="dropdown-item" href="{{route('user.my-wallet')}}" >
                                <i class="bx bx-wallet dropdown-icon"></i> My Wallet
                            </a>
                        </li>
                        <li><hr class="dropdown-divider m-0"></li>
                        <li>

                            <a class="dropdown-item"  href="{{route('user.orders')}}" >
                                <i class="bx bx-cart-alt dropdown-icon"></i> My Bookings
                            </a>
                        </li>
                        <li><hr class="dropdown-divider m-0"></li>
                        <li>
                            <a class="dropdown-item" href="{{route('user.my-favorite')}}" >
                                <i class='bx bxs-heart dropdown-icon'></i> Favourite
                            </a>
                        </li>
                        <li><hr class="dropdown-divider m-0"></li>
                         <li>
                             <a class="dropdown-item" href="{{route('user.address_list')}}" >
                                 <i class='bx bxs-map dropdown-icon'></i> My Locations
                             </a>
                         </li>
                         <li><hr class="dropdown-divider m-0"></li>
                          <li>

                              <a class="dropdown-item"  href="{{route('user.chat_list')}}" >
                                  <i class="bx bx-message-rounded-check dropdown-icon"></i> Messages
                              </a>
                          </li>
                    
                        <li><hr class="dropdown-divider m-0"></li>
                        <li>
                            <a class="dropdown-item" href="{{route('user.change-password')}}" >
                                <i class="bx bxs-key dropdown-icon"></i> Change Password
                            </a>
                        </li>
                        <li><hr class="dropdown-divider m-0"></li>
                        <li>
                            <a class="dropdown-item" href="{{route('user.change-mobile')}}" >
                                <i class="bx bxs-key dropdown-icon"></i> Change Mobile Number
                            </a>
                        </li>
                        <li><hr class="dropdown-divider m-0"></li>
                    <!-- <a href="{{route('home_page')}}" class="dropdown-item">
                              <i class="fa-solid fa-right-from-bracket dropdown-icon"></i> Logout
                          </a> -->
                        <li>
                            <a class="dropdown-item" href="#"
                               onclick="event.preventDefault();document.getElementById('logout-form').submit();">
                                <i class="fa-solid fa-right-from-bracket dropdown-icon"></i> <span>Log Out</span>
                                <form id="logout-form" action="{{route('user.logout')}}" method="post" class="d-none">
                                    @csrf
                                </form>
                            </a>
                        </li>
                    </ul>
                @else
                    <div class="dropdown dropdown-login d-none d-lg-block">
                        <button class="btn btn-custom dropdown-toggle" type="button" id="loginbtns" data-bs-toggle="dropdown" aria-expanded="false">
                            Login | Register
                        </button>
                        <ul class="dropdown-menu" aria-labelledby="loginbtns">
                            <!-- <li><a class="dropdown-item" href="{{route('user_login')}}">Login</a></li>
                            <li><hr class="dropdown-divider m-0"></li>
                            <li><a class="dropdown-item" href="{{route('register')}}">Register</a></li>
                            <li><hr class="dropdown-divider m-0"></li>
                            <li><a class="dropdown-item" href="{{route('user_login')}}">Chef Login</a></li>
                            <li><hr class="dropdown-divider m-0"></li>
                            <li><a class="dropdown-item" href="{{route('chef.register')}}">Become a host</a></li> -->
                            <li><a class="dropdown-item" href="{{route('user_login')}}">Guest</a></li>
                            <li><hr class="dropdown-divider m-0"></li>
                            <li><a class="dropdown-item" href="{{route('chef.login')}}">Host</a></li>
                        </ul>
                    </div>
                @endif

            </div>
        <!-- Login Starts Here -->



        <!-- User Login Dropdown For Desktop Starts Here -->
        <!-- <div class="dropdown d-none d-lg-block">
          <button class="dropdown splidu-profile-dropdown" data-bs-toggle="dropdown" aria-expanded="false">
                <span class="">
                        <img src="{{asset('homepage/web_assets')}}/image/user/1.png" alt="" width="30">
                </span>
                <i class='bx bx-chevron-down'></i>
          </button>
          <ul class="splidu-profile-dropdown-inner dropdown-menu dropdown-menu-end" id="splidu-profile-inner">
              <li><a href="#!" class="dropdown-item"> <i class="bx bx-user dropdown-icon"></i> Profile </a></li>
              <li><hr class="dropdown-divider m-0"></li>
              <li><a class="dropdown-item" href="#!"> <i class="bx bx-wallet dropdown-icon"></i> My Wallet </a></li>
              <li><hr class="dropdown-divider m-0"></li>
              <li><a class="dropdown-item" href="#!"> <i class="bx bx-cart-alt dropdown-icon"></i> Orders </a></li>
              <li><hr class="dropdown-divider m-0"></li>
              <li><a class="dropdown-item" href="#!"> <i class="bx bxs-heart dropdown-icon"></i> Favourite </a></li>
              <li><hr class="dropdown-divider m-0"></li>
              <li><a class="dropdown-item" href="#!"> <i class="bx bxs-key dropdown-icon"></i> Change Mobile </a></li>
              <li><hr class="dropdown-divider m-0"></li>
              <li><a class="dropdown-item" href="#!"> <i class="bx bxs-key dropdown-icon"></i> Change Password </a></li>
              <li><hr class="dropdown-divider m-0"></li>
              <li><a class="dropdown-item" href="#">
                  <i class="bx bx-log-out dropdown-icon"></i> <span>Log Out</span>
              </a></li>
          </ul>
        </div> -->
        <!-- User Login Dropdown Ends Here -->

      </li>
     </ul>



     </div> <!-- navbar-collapse.// -->

     <!-- Search Starts Here -->
     <div class="search-button position-relative">
      <a href="#" class="search-toggle" data-selector="#header-1"></a>

         <form action="{{url('globalsearch')}}" method="get" class="search-box-header">
             <input type="text" class="text search-input" name="keyword" value="{{@request('keyword')}}"   placeholder="Type here to search..." />
             {{@csrf_field()}}
             <button type="submit"><i class='bx bx-search'></i></button>
         </form>
    </div>
     <!-- Search Ends Here -->




    </div> <!-- container-fluid.// -->
   </nav>


</header>
 <!-- ============= COMPONENT END// ============== -->
