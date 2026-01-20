@extends('frontend.homepage_layouts.content')

@section('metaTags')
    <meta property="og:title" content="Brand Name:{{$chef->brand_name ?? ''}}, Chef: {{$chef->name ?? ''}}">
    <meta property="og:description" content="Meet the legends behind splidu’s endlessly delicious vibes.">
    <meta property="og:image" content="{{$chef->chef_masterimage ?? ''}}">
    <meta property="og:url" content="{{route('underground_dining_chef', $chef->id ?? 0)}}">
    <meta name="twitter:card" content="{{$chef->chef_masterimage ?? ''}}}">
@endsection
@section('content')
    <!-- Custom Breadcrumb Starts here -->

    <section class="ptb--40 breadcrumb">
        <div class="container">
            <div class="row align-items-center">
                <div class="row align-items-center">
                    <div class="col-lg-6 col-md-6 col-12">
                        <h5 class="title text-center text-md-start page_heading text-capitalize">{{$chef->brand_name ?? ''}}</h5>
                    </div>
                    <div class="col-lg-6 col-md-6 col-12">
                        <ul class="breadcrumb-list">
                            <li class="item"><a href="{{route('reservations')}}">Home</a></li>
                            <li class="separator"><i class="fa-solid fa-angle-right"></i></li>
                           <!--  <li class="item"><a href="{{route('reservations')}}">Reservation</a></li>
                            <li class="separator"><i class="fa-solid fa-angle-right"></i></li> -->
                            <li class="item current page_heading text-capitalize">{{$chef->brand_name ?? ''}}</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Custom Breadcrumb Ends here -->

    <!-- Underground Dining Chef Details Starts Here -->

    <section class="pt-5 pb-5 section-gapTop">
        <div class="container">
            <div class="row justify-content-around">
                <div class="col-lg-6 col-sm-12 col-xs-12 mb-md-5 underground_dinging_chef">
                    <div class="detail-gallery theiaStickySidebar">
                        <!-- <span class="zoom-icon"><i class="fi-rs-search"></i></span> -->
                        <!-- MAIN SLIDES -->
                        <div class="product-image-slider">
                            
                            <figure class="border-radius-10" data-fancybox
                                    data-src="{{$data['base_url'].$chef->chef_masterimage}}">
                                <img src="{{$data['base_url'].$chef->chef_masterimage}}" class="img-fluid"
                                     alt="chef image"/>
                            </figure>
                            @foreach($chef->chef_images as $g_key => $gallery)
                                @if(!$gallery->master_status)
                                    <figure class="border-radius-10" data-fancybox
                                            data-src="{{$data['base_url'].$gallery->path}}">
                                        <img src="{{$data['base_url'].$gallery->path}}" class="img-fluid"
                                             alt="chef image"/>
                                    </figure>
                                @endif
                            @endforeach
                        </div>
                        <!-- THUMBNAILS -->
                        <div class="slider-nav-thumbnails">
                            <div><img src="{{$data['base_url'].$chef->chef_masterimage}}" class="img-fluid" alt="chef image"/></div>
                            @foreach($chef->chef_images as $g_key => $gallery)
                                @if(!$gallery->master_status)
                                    <div><img src="{{$data['base_url'].$gallery->path}}" class="img-fluid" alt="chef image"/></div>
                                @endif
                            @endforeach
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-sm-12 col-xs-12">
                    <div class="upcommig-dining-detaila-page">
                        <div class="row">

                            <div class="col-12">
                                <div class="row align-content-center">
                                    <div class="col-6 mb-4">
                                        <h3 class="section-title mb-0 text-white mt-lg-1">Upcoming
                                            Dinings</h3>
                                    </div>
                                    <div class="col-6 mb-4">
                                        <div class="filter-dropdown">
                                            <!-- <div class="dropdown">
                                            <button class="dropdown-toggsle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                                                <img src="{{asset('homepage/web_assets')}}/image/icon/filter-1.svg" class="img-fluid" alt="" />
                                            </button>
                                            <ul class="dropdown-menu">
                                                <li><a class="dropdown-item" href="#">10</a></li>
                                                <li><a class="dropdown-item" href="#">20</a></li>
                                                <li><a class="dropdown-item" href="#">50</a></li>
                                                <li><a class="dropdown-item" href="#">All</a></li>
                                            </ul>
                                        </div> -->

                                            <div class="dropdown ml-0">
                                                <button class="dropdown-toggsle" type="button" data-bs-toggle="dropdown"
                                                        aria-expanded="false">
                                                    <img src="{{asset('homepage/web_assets')}}/image/sort_icon.png"
                                                         alt="">
                                                </button>
                                                <ul class="dropdown-menu">
                                                    <li><a class="dropdown-item  {{ Request::get('sort') == 1 ? 'active' : ''}}"
                                                           onclick="filter(1)"
                                                           href="javascript:void(0);">Price:Low
                                                            to High</a></li>
                                                    <li><a class="dropdown-item  {{ Request::get('sort') == 2 ? 'active' : ''}}"
                                                           onclick="filter(2)"
                                                           href="javascript:void(0);">Price:High
                                                            to Low</a></li>
                                                    <li><a class="dropdown-item  {{ Request::get('sort') == null ? 'active' : ''}}"
                                                           onclick="filter()"
                                                           href="javascript:void(0);">Recently
                                                            added</a></li>
                                                </ul>
                                            </div>
                                            <a href="#!" class="pl-5" data-bs-toggle="modal"
                                               data-bs-target="#filtermodal">
                                                <img src="{{asset('homepage/web_assets')}}/image/filter.png" alt="">
                                            </a>

                                        </div>
                                    </div>
                                </div>
                            </div>
                            @include('frontend.partials.dinings')
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Share Modal -->
        <div class="share-modal-wrapper modal fade" id="shareModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
                <div class="modal-content share-wrapper">
                    <button class="btn-closemodal" data-bs-dismiss="modal"><i class="bx bx-x"></i></button>
                    <div class="modal-header share-area">
                        <h5 class="modal-title">Share</h5>
                    </div>
                    <div class="modal-body">
                        <ul class="social-share-default">
                            <li>
                                <a href="#" id="share-on-facebook">
                                    <span class="icon"><i class="fa-brands fa-facebook-f"></i></span><span
                                        class="text">Facebook</span>
                                </a>
                            </li>
                            <li>
                                <a href="#" id="share-on-twitter">
                                    <span class="icon"><i class="fa-brands fa-twitter"></i></span><span
                                        class="text">Twitter</span>
                                </a>
                            </li>
                            <li>
                                <a href="#" id="share-on-linkedin">
                                    <span class="icon"><i class="fa-brands fa-linkedin-in"></i></span><span
                                        class="text">Linkedin</span>
                                </a>
                            </li>
                            <li>
                                <a href="#" id="share-on-whatsapp">
                                    <span class="icon"><i class="fa-brands fa-whatsapp"></i></span><span
                                        class="text">Whatsapp</span>
                                </a>
                            </li>
                            <li>
                                <a href="#" id="copy-link">
                                    <span class="icon"><i class="fa-regular fa-copy"></i></span><span
                                        class="text">Copy Link</span>
                                </a>
                            </li>
                            <!-- <li>
                                <a href="#" id="copy-link">
                                    <span class="icon"><i class="fa-brands fa-instagram"></i></span><span
                                        class="text">Instagram</span>
                                </a>
                            </li> -->
                        </ul>

                    </div>
                    <input type="url" name="copy_link" class="form-control" readonly id="copy_link">
                </div>
            </div>
        </div>

    </section>

    <div class="modal fade" id="filtermodal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content">
                <button class="btn-closemodal" data-bs-dismiss="modal"><i class='bx bx-x'></i></button>
                <div class="modal-body">
                    <div class="filter-form">
                        <form action="" class="filter_form" id="DetailFiterForm">
                            <div class="filter-heading mb-4">
                                <h6 class="text-capitalize mb-0">Filters</h6>
                                <a href="{{route('underground_dining_chef', $chef->id)}}" id="clearfilter">Clear All</a>
                            </div>
                            <input name="filter" value="results" type="hidden">
                            <input type="hidden" id="dff_show" name="show" value="6">
                            <input type="hidden" id="dff_sort" name="sort" value="">
                            <input type="hidden" id="ddf_chef_id" name="chef_id" value="{{$chef->id}}">
                            <!-- filters are same for dinings and for underground chef -->
                            @include('frontend.partials.filters')
                            
                            <div class="mt-4 text-center">
                                <button type="submit" class="btn-custom"
                                        style="color: #000; box-shadow: 2px 1000px 1px #fff inset; padding: 6px 36px;">
                                    Apply
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
        <form id="filterForm" class="d-none">
            <input name="sort" id="sortById" value="">
            <input name="show" id="showRecNo" value="">
        </form>
    </div>

    <!-- Underground Dining Chef Details Ends Here -->
@endsection
@section('script')
    <script>
        function applyFilter(show=12, sort=0, isfilter=0) {
            if (isfilter == 0) {
                $('#showRecNo').val(show);
                $('#sortById').val(sort);
                $('#filterForm').submit();
            } else {
                $('#dff_show').val(show);
                $('#dff_sort').val(sort);
                $('#DetailFiterForm').submit();
            }
        }

        function changePagination(pageDropdown, isfilter = 0) {
            let sort = {{Request::get('sort') ?? 0}};
            let show = $(pageDropdown).val();
            applyFilter(show, sort, isfilter);
        }

        function filter(id = null) {
            let show = $("#sort_by").val();
            let sort = id
            let isFilter = {{request()->has('filter') ? 1 : 0}};
            applyFilter(show, sort, isFilter);
        }
        function loadShareModal(id) {
            $('#copy_link').hide();
            var url = "{{route('user.share-on-social-media')}}";
            var data = {
                "_token": "{{ csrf_token() }}",
                "id": id,
                "type": "dining"
            };
            $.ajax({
                url: url,
                type: "POST",
                data: data,
                success: function (response) {
                    console.log(response);
                    if (response.status) {
                        $("#share-on-facebook").attr("href", response.urls.facebook);
                        $("#share-on-twitter").attr("href", response.urls.twitter);
                        $("#share-on-linkedin").attr("href", response.urls.linkedin);
                        $("#share-on-whatsapp").attr("href", response.urls.whatsapp);
                        $("#copy_link").val(response.urls.url);

                        $("#shareModal").modal("show");
                    }
                }
            });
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

        $(document).ready(function () {
            $('.underground_dinging_chef')
                .theiaStickySidebar({
                    additionalMarginTop: 120
                });
        });


    </script>
    <script>


        flatpickr(".filter_date", {
            mode: 'range',
            showMonths: 1,
            minDate: "today"
        });


        document.getElementById('selectalldietary').onclick = function () {
            var checkboxes = document.getElementsByName('dietary_filter[]');
            for (var checkbox of checkboxes) {
                checkbox.checked = this.checked;
            }
        }

        document.getElementById('selectallcuisine').onclick = function () {
            var checkboxes = document.getElementsByName('filter_cuisine[]');
            for (var checkbox of checkboxes) {
                checkbox.checked = this.checked;
            }
        }


        document.getElementById('selectalllocation').onclick = function () {
            var checkboxes = document.getElementsByName('filter_location[]');
            for (var checkbox of checkboxes) {
                checkbox.checked = this.checked;
            }
        }
        document.getElementById('selectallrating').onclick = function () {
            var checkboxes = document.getElementsByName('filter_rating');
            for (var checkbox of checkboxes) {
                checkbox.checked = this.checked;
            }
        }


        document.getElementById('clearfilter').onclick = function () {
            var checkboxes = document.getElementsByTagName("input");
            for (var checkbox of checkboxes) {
                checkbox.checked = false;
            }
        }

    </script>
    <script>
        const picker = datepicker('.filter_date-1', {
                formatter: (input, date) => {
                    const value = date.toLocaleDateString()
                    input.value = value
                },
                startDate: new Date(),
                onSelect: instance => {
                    // Show which date was selected.
                    console.log(instance.dateSelected)
                },
                onShow: instance => {
                    console.log('Calendar showing.')
                },
                onHide: instance => {
                    console.log('Calendar hidden.')
                },
                showAllDates: true,
                events: [
                    new Date(2023, 0, 20),
                    new Date(2023, 0, 26),
                    new Date(2023, 0, 30),
                    new Date(2023, 1, 01),
                    new Date(2023, 1, 05),
                    new Date(2023, 1, 14),
                ]
            }
        )
    </script>

    <script>
        // const pickers = datepicker('.filter_date-2', {
        //         formatter: (input, date) => {
        //             const value = date.toLocaleDateString()
        //             input.value = value
        //         },
        //         startDate: new Date(),
        //         onSelect: instance => {
        //             // Show which date was selected.
        //             console.log(instance.dateSelected)
        //         },
        //         onShow: instance => {
        //             console.log('Calendar showing.')
        //         },
        //         onHide: instance => {
        //             console.log('Calendar hidden.')
        //         },
        //         showAllDates: true,
        //         events: [
        //             new Date(2023, 0, 20),
        //             new Date(2023, 0, 26),
        //             new Date(2023, 0, 30),
        //             new Date(2023, 1, 01),
        //             new Date(2023, 1, 05),
        //             new Date(2023, 1, 14),
        //         ]
        //     }
        // )

        //var eventdates = ["07-03-2023", "08-03-2023", "14-03-2023", "17-03-2023", "25-03-203", "01-04-2023", "04-04-2023", "21-04-2023", "29-04-203"];
        var eventdates = @json($dining_dates);
        $(function () {
              $('.datepicker-filter').datepicker({
                 minDate: new Date(),
                 dateFormat: 'dd-mm-yy',
                 changeMonth: true,
                 changeYear: true,
                  beforeShowDay: function (date) {
                      var datestring = jQuery.datepicker.formatDate('dd-mm-yy', date);
                      if (eventdates.indexOf(datestring) != -1) {
                          return [true, "experience_available_date"];
                      } 
                      else {
                          return [true];
                      }                   
                  }
              });
          });

    </script>
@endsection
