@extends('frontend.homepage_layouts.content')

@section('content')

    <!-- Custom Breadcrumb Starts here -->

    <section class="ptb--40 breadcrumb">
        <div class="container">
            <div class="row align-items-center">
                <div class="row align-items-center">
                    <div class="col-lg-6 col-md-6 col-12">
                        <h5 class="title text-center text-md-start page_heading">Underground Dining</h5>
                    </div>
                    <div class="col-lg-6 col-md-6 col-12">
                        <ul class="breadcrumb-list">
                            <li class="item"><a href="{{route('reservations')}}">Home</a></li>
                            <li class="separator"><i class="fa-solid fa-angle-right"></i></li>
                            <li class="item current page_heading">Underground Dining</li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Custom Breadcrumb Ends here -->
    @if(isset($data['sliders']) && count($data['sliders']) > 0)
        <section class="pt-5 mt-3 section-gapTop">
            <div class="container">
                <div class="row">
                    <div class="col-lg-12">
                        <h3 class="section-title mb--0  text-white">New UD Chefs</h3>
                    </div>
                </div>
                <div class="row">
                    <div class="col-lg-12">
                        <div class="topchef-slider">

                            <!-- Slides -->
                            @foreach($data['sliders'] as $key=>$slider_row)
                                <?php
                                $redirect_url = '#';
                                if ($slider_row->type == 'take_me_to_the_event') {
                                    $redirect_url = route('experience', $slider_row->event_id);
                                }
                                if ($slider_row->type == 'take_me_to_the_chef') {
                                    $redirect_url = route('underground_dining_chef', $slider_row->udchef_id);
                                }
                                if ($slider_row->type == 'open_an_external_link') {
                                    $redirect_url = $slider_row->link;
                                }
                                ?>
                                    <!--<a >-->
                                <div class="topchef-slide">
                                    <div class="topchef-info h-100">
                                        <a href="{{$redirect_url}}"
                                           @if($slider_row->type == 'open_an_external_link') target="_blank" @endif>
                                            <img src="{{$data['base_url'].$slider_row->image}}" alt=""/>
                                            <h4>{{$slider_row->title}}</h4>
                                        </a>
                                    </div>
                                </div>
                                <!--</a>-->
                            @endforeach
                        </div>
                    </div>
                </div>
            </div>
        </section>
    @endif

    <!-- Underground Dining Chefs Starts Here -->

    <section class="pt-5 pb-5 section-gapTop">
        <div class="container">
            @if(isset($data['is_chef']) && $data['is_chef'] == true)
                <div class="row mb-4">
                    <div class="col-12">
                            <h3 class="section-title mb--0  text-white">Underground Chefs</h3>
                    </div>
                </div>
            @endif
            <form action="" method="get" id="underground_dining">
            </form>
            <div class="row align-items-center">
                <div class="col-lg-8 col-md-6 mb-2">
                    @if(isset($data['is_dining']) && $data['is_dining'] == true)
                        <h5 class="mb-0 text-white">We found <b class="text-secondary">{{ count($data['chef_dinings']) }}</b> Ecperiences for you!</h5>
                    @endif
                    @if(isset($data['is_chef']) && $data['is_chef'] == true)
                        <h5 class="mb-0 text-white">We found <b class="text-secondary">{{$chefs->total()}}</b> Chefs for you!</h5>
                    @endif
                </div>
                <div class="col-lg-4 col-md-6 mb-2">
                    <div style="display: flex; justify-content: space-between; gap: 20px;">
                        <div class="form-group-custom" style="width: -webkit-fill-available;">
                            <label for="">Show</label>
                            <select name="show" class="nice-select" id="sort_by"
                                    onchange="changePagination(this,{{request()->has('filter')}})"
                                    data-role="filter-options">
                                    <option value="">Select No. of Chefs</option>
                                <option value="12" {{ Request::get('show') == '12' ? 'selected' : ''}}>12</option>
                                <option value="36" {{ Request::get('show') == '36' ? 'selected' : ''}}>36</option>
                                <option value="50" {{ Request::get('show') == '50' ? 'selected' : ''}}>50</option>
                                <option value="100" {{ Request::get('show') == '100' ? 'selected' : ''}}>100
                                </option>
                            </select>
                        </div>
                        <div class="sort_filter">
                            <div class="dropdown">
                                <button class="dropdown-toggle" type="button" data-bs-toggle="dropdown"
                                        aria-expanded="false">
                                    <img src="{{asset('homepage/web_assets')}}/image/sort_icon.png" alt="">
                                </button>
                                <ul class="dropdown-menu">
                                    <li><a class="dropdown-item {{ Request::get('sort') == null ? 'active' : ''}}"
                                           onclick="filter()"
                                           href="javascript:void(0);">Recently Added</a></li>
                                    <li><a class="dropdown-item {{ Request::get('sort') == '1' ? 'active' : ''}}"
                                           onclick="filter(1)"
                                           href="javascript:void(0);">Rating: Low To High</a></li>
                                    <li><a class="dropdown-item {{ Request::get('sort') == '2' ? 'active' : ''}}"
                                           onclick="filter(2)"
                                           href="javascript:void(0);">Rating: High To Low</a></li>
                                    <!-- <li><a class="dropdown-item {{ Request::get('sort') == '3' ? 'active' : ''}}"
                                           onclick="filter(3)"
                                           href="javascript:void(0);">Nearest To Farthest</a></li>
                                    <li><a class="dropdown-item {{ Request::get('sort') == '4' ? 'active' : ''}}"
                                           onclick="filter(4)"
                                           href="javascript:void(0);">Farthest To Nearest </a></li> -->
                                </ul>
                            </div>
                            <a href="#!" data-bs-toggle="modal" data-bs-target="#filtermodal">
                                <img src="{{asset('homepage/web_assets')}}/image/filter.png" alt="">
                            </a>
                        </div>
                    </div>
                </div>
                <div class="col-12 mt-4 @if(isset($data['is_dining']) && $data['is_dining'] == true) upcommig-dining-detaila-page @endif">
                    <div class="row">
                        @if(isset($data['is_dining']) && $data['is_dining'] == true)
                            @include('frontend.partials.dinings')
                        @endif
                        @if(isset($data['is_chef']) && $data['is_chef'] == true)
                            @include('frontend.partials.chefs')
                        @endif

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

    <!-- Underground Dining Chefs Ends Here -->



    <!-- Modal -->
    <div class="modal fade" id="filtermodal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content">
                <button class="btn-closemodal" data-bs-dismiss="modal"><i class='bx bx-x'></i></button>
                <div class="modal-body">
                    <div class="filter-form">
                        <form action="" class="filter_form" id="DetailFiterForm">
                            <div class="filter-heading mb-4">
                                <h6 class="text-capitalize mb-0">Filters</h6>
                                <a href="{{route('underground_dining')}}" id="clearfilter">Clear All</a>
                            </div>
                            <input name="filter" value="results" type="hidden">
                            <input type="hidden" id="dff_show" name="show" value="6">
                            <input type="hidden" id="dff_sort" name="sort" value="">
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
{{--
    
    <div class="modal fade" id="filtermodal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-body">
                    <div class="filter-form">
                        <form action="" class="filter_form" id="DetailFiterForm">
                            <div class="filter-heading mb-4">
                                <h6 class="text-capitalize mb-0">Filters</h6>
                                <a href="{{route('underground_dining')}}" id="clearfilter">Clear All</a>
                            </div>
                            <input type="hidden" name="filter" value="results">
                            <input type="hidden" id="dff_show" name="show" value="12">
                            <input type="hidden" id="dff_sort" name="sort" value="">
                            <div class="accordion" id="accordionExample">
                                <div class="accordion-item">
                                    <h2 class="accordion-header" id="headingThree">
                                        <button class="accordion-button collapsed fw-bold" type="button"
                                                data-bs-toggle="collapse" data-bs-target="#collapseThree"
                                                aria-expanded="false" aria-controls="collapseThree">
                                            <span style="display: flex; align-items: center; justify-content: space-between; width: 100%; margin-right: 5px;">
                                                <span>
                                                    <img src="{{asset('homepage/web_assets')}}/image/cuisine_icon.svg"
                                                    class="mr-2" width="15" height="15" alt="" style="margin-top: -3px;">
                                                            Cuisine
                                                </span>
                                                @if(count($filter_cuisines) > 0)
                                                    <i class="fa-solid fa-circle"
                                                    style="color: deeppink; margin-left: 68%"></i>
                                                @endif
                                            </span>
                                            
                                            

                                        </button>
                                    </h2>
                                    <div id="collapseThree" class="accordion-collapse collapse"
                                         aria-labelledby="headingThree" data-bs-parent="#accordionExample">
                                        <div class="accordion-body pt-0">
                                            <ul class="p-0 m-0">
                                                <li>
                                                    <div class="select_all_input mb-3">
                                                        <input type="checkbox" id="selectallcuisine"
                                                               name="selectallcuisine">
                                                        <label for="selectallcuisine"
                                                               class="pink-color fw-bold text-capitalize"> Select
                                                            All</label>
                                                    </div>
                                                </li>
                                                @foreach($cuisines as $cuisine)
                                                    <li>
                                                        <div class="custom-select-filter">
                                                            <label for="501" class="text-black text-capitalize w-100">
                                                                {{$cuisine->title}}
                                                            </label>
                                                            <input type="checkbox"
                                                                   @if(in_array($cuisine->id, $filter_cuisines)) checked
                                                                   @endif
                                                                   name="cuisines[]" value="{{$cuisine->id}}">
                                                        </div>
                                                    </li>
                                                @endforeach
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                                <div class="accordion-item">
                                    <h2 class="accordion-header" id="headingFive">
                                        <button class="accordion-button collapsed fw-bold" type="button"
                                                data-bs-toggle="collapse" data-bs-target="#collapseFive"
                                                aria-expanded="false" aria-controls="collapseFive">
                                            <img src="{{asset('homepage/web_assets')}}/image/offer_icon.svg"
                                                 class="mr-2" width="15" height="15" alt="" style="margin-top: -3px;">
                                            Offer
                                        </button>
                                    </h2>
                                    <div id="collapseFive" class="accordion-collapse collapse"
                                         aria-labelledby="headingFive" data-bs-parent="#accordionExample">
                                        <div class="accordion-body pt-0">
                                            <div class="text-center">
                                                <img src="{{asset('homepage/web_assets')}}/image/offer_coming_soon.svg"
                                                     width="200" class="img-fluid" alt="">
                                                <h5 class="mt-3 text-uppercase text-black mb-0">Offer Coming Soon</h5>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="accordion-item">
                                    <h2 class="accordion-header" id="headingSix">
                                        <button class="accordion-button collapsed fw-bold" type="button"
                                                data-bs-toggle="collapse" data-bs-target="#collapseSix"
                                                aria-expanded="false" aria-controls="collapseSix">
                                            <span style="display: flex; align-items: center; justify-content: space-between; width: 100%; margin-right: 5px;">
                                                <span>
                                                <img src="{{asset('homepage/web_assets')}}/image/rating_icon.svg"
                                                    class="mr-2" width="15" height="15" alt="" style="margin-top: -3px;">
                                                Rating
                                                </span>
                                                @if(count($filter_ratings) > 0)
                                                    <i class="fa-solid fa-circle"
                                                    style="color: deeppink;"></i>
                                                @endif
                                            </span>
                                        </button>
                                    </h2>
                                    <div id="collapseSix" class="accordion-collapse collapse"
                                         aria-labelledby="headingSix" data-bs-parent="#accordionExample">
                                        <div class="accordion-body pt-0">
                                            <ul class="p-0 m-0">
                                                <li>
                                                    <div class="select_all_input mb-3">
                                                        <input type="checkbox" id="selectallrating"
                                                               name="selectallrating">
                                                        <label for="selectallrating"
                                                               class="pink-color fw-bold text-capitalize"> Select
                                                            All</label>
                                                    </div>
                                                </li>
                                                <li>
                                                    <div class="custom-select-filter">
                                                        <label for="601" class="text-black text-capitalize w-100">
                                                            Good 3+
                                                        </label>
                                                        <input type="checkbox" @if(in_array(3, $filter_ratings)) checked
                                                               @endif name="filter_rating[]" value="3">
                                                    </div>
                                                </li>
                                                <li>
                                                    <div class="custom-select-filter">
                                                        <label for="602" class="text-black text-capitalize w-100">
                                                            Very Good 4+
                                                        </label>
                                                        <input type="checkbox" @if(in_array(4, $filter_ratings)) checked
                                                               @endif name="filter_rating[]" value="4">
                                                    </div>
                                                </li>
                                                <li>
                                                    <div class="custom-select-filter">
                                                        <label for="603" class="text-black text-capitalize w-100">
                                                            Endlessy Delicious 4.8+
                                                        </label>
                                                        <input type="checkbox"
                                                               @if(in_array(4.8, $filter_ratings)) checked
                                                               @endif name="filter_rating[]" value="4.8">
                                                    </div>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                            </div>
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
        <form id="filterForm">
            <input name="sort" id="sortById" value="">
            <input name="show" id="showRecNo" value="">
            <input name="lat" id="current_lat">
            <input name="lng" id="current_lng">
        </form>
    </div>
--}}
@endsection
@section("script")

    <script>
        $(window).on('load', function () {
            @if(session('message'))
                    Swal.fire(
                        'Alert!',
                        '{{ session('message') }}',
                        'Worning'
                    );
            @endif
        });
        function getLocation() {
            if (navigator.geolocation) {
                navigator.geolocation.getCurrentPosition(showPosition);
            } else {
                console.log("Geolocation is not supported by this browser.");
            }
        }

        function showPosition(position) {
            $("#current_lat").val(position.coords.latitude);
            $("#current_lng").val(position.coords.longitude);
            $("#filterForm").submit();
        }

        function applyFilter(show = 12, sort = 0, isfilter = 0) {
            if (sort == 3 || sort == 4) {
                getLocation();
            }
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
                "type": "@if(isset($data['is_dining']) && $data['is_dining'] == true) dining @else chef @endif"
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

        let digitValidate = function (ele) {
            console.log(ele.value);
            ele.value = ele.value.replace(/[^0-9]/g, '');
        }

        let tabChange = function (val) {
            let ele = $('.sc-box-input');
            console.log(ele);
            console.log(ele[1]);
            if (ele[val - 1].value != '') {
                ele[val].focus()
            } else if (ele[val - 1].value == '') {
                ele[val - 2].focus()
            }
        }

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
