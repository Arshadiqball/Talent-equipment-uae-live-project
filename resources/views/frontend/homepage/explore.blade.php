@extends('frontend.homepage_layouts.content')

@section('content')


<style>
    /* .modal-title{
        color: #486a85;
        text-transform: lowercase;
    }
    .modal .modal-content {
        background: #fff !important;
        color: #486a85;
        border: 0 none;
        padding: 40px 20px;
        border-radius: 10px;
        border-left: 2px solid #FF08C9;
        border-right: 2px solid #00AEFF;
    }
    .modal-header {
        border: 0 none;
        justify-content: center;
        margin-bottom: 10px;
    }
    .social-share-default {
        display: flex;
        padding: 0;
        margin: -5px;
        list-style: none;
        justify-content: center;
        flex-wrap: wrap;
        gap: 20px;gap: 20px;
    }

    .social-share-default li a {
        display: inline-block;
        text-align: center;
        color: #486a85;
        text-decoration: none;
    }

    .social-share-default li a .icon {
        width: 50px;
        height: 50px;
        border: 2px solid #486a85;
        display: flex;
        border-radius: 100%;
        align-items: center;
        justify-content: center;
        transition: 0.3s;
        margin: 0 auto;
    }

    .social-share-default li a .text {
        display: block;
        color: #486a85;
        margin-top: 8px;
        text-transform: capitalize;
        transition: 0.3s;
        font-size: 16px;
    }


    .social-share-default li a:hover .icon {
        background-color: #486a85 !important;
        border-color: #486a85 !important;
    }
    .social-share-default li a:hover .icon svg {
        color: #fff;
    }
    .social-share-default li a:hover .text {
        color: #486a85 !important;
    } */

    ::-webkit-input-placeholder { /* Chrome/Opera/Safari */
        color: #eee;
    }
    ::-moz-placeholder { /* Firefox 19+ */
        color: #eee;
    }
    :-ms-input-placeholder { /* IE 10+ */
        color: #eee;
    }
    :-moz-placeholder { /* Firefox 18- */
        color: #eee;
    }
    .select2-container--default .select2-selection--multiple .select2-selection__choice__remove{
        color: #eee !important;
    }
    
</style>

    <!-- Custom Breadcrumb Ends here -->
    <section class="mt-5 pt-5 mt-3 section-gapTop">
        @if(isset($data['sliders']) && count($data['sliders']) > 0)
            <div class="container mt-2">
                <div class="row">
                    <div class="col-lg-12">
                        <div class="exploreexperience-slider">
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
                                <div class="topchef-slide">
                                    <div class="topchef-info h-100">
                                        <a href="{{$redirect_url}}"  @if($slider_row->type == 'open_an_external_link') target="_blank" @endif>
                                            <img src="{{$data['base_url'].$slider_row->image}}" alt="" />
                                            <h4>{{$slider_row->title}}</h4>
                                        </a>
                                    </div>
                                </div>
                            @endforeach
                        </div>
                    </div>
                </div>
            </div>
        @endif
    </section>
    <!-- Underground Dining Chefs Starts Here -->

    <section class="pt-4 pt-lg-5 pb-5">
        <div class="container">
            <div class="row">
                <div class="col-lg-12">
                    <h3 class="section-title mb-4 text-center text-white text-capitalize">Explore</h3>
                </div>
            </div>
            <div class="filter-experiences">
                <form action="" class="filter_form" id="DetailFiterForm">
                <div class="row align-items-end">
                    <input name="filter" value="results" type="hidden">
                    <input type="hidden" id="dff_show" name="show" value="12">
                    <input type="hidden" id="dff_sort" name="sort" value="">

                    <!-- <div class="col-xl-6 col-md-6 mb-3 mb-lg-4">
                        <input type="text" id="keyword" name="keyword"
                            value="{{$keyword ?? ''}}"
                            class=" w-100 custom_input" value=""
                            placeholder="Enter Keyword">
                    </div> -->
                    <div class="col-xl-6 col-md-6 mb-3 mb-lg-4">
                        <select name="filter_location[]" id="" class="js-example-basic-multiple" multiple="multiple" data-placeholder="Select Location">
                            @foreach($locations as $location)
                                <option value="{{$location->location}}"  @if(in_array($location->location, $filter_locations)) selected @endif >{{$location->location}}</option>
                            @endforeach
                        </select>
                    </div>
                    <div class="col-xl-3 col-md-6 mb-3 mb-lg-4">
                        <input type="text" name="filter_start_date" id="filter_start_date" class="explore-filter w-100 custom_input" value="{{$filter_start_date ?? ''}}" placeholder="Select Start Date">

                    </div>
                    <div class="col-xl-3 col-md-6 mb-3 mb-lg-4">
                        <input type="text" name="filter_end_date" id="filter_end_date" class="explore-filter w-100 custom_input" value="{{$filter_end_date ?? ''}}" placeholder="Select End Date">
                    </div>
                    <div class="col-xl-4 col-md-6 mb-3 mb-lg-4">
                        <select name="dietary_filter[]" id="" class="js-example-basic-multiple" multiple="multiple" data-placeholder="Select Allergen">
                            @foreach($dietary as $diet)
                                <option value="{{$diet->id}}" @if(isset($filter_dietary) && in_array($diet->id,$filter_dietary)) selected @endif >{{$diet->title}}</option>
                            @endforeach
                        </select>
                    </div>
                    <div class="col-xl-4 col-md-6 mb-3 mb-lg-4">
                        <select name="cuisines[]" id="" class="js-example-basic-multiple" multiple="multiple" data-placeholder="Select Cuisine">
                            @foreach($cuisines as $cuisine)
                                <option  value="{{$cuisine->id}}" @if(in_array($cuisine->id, $filter_cuisines)) selected @endif >{{$cuisine->title}}</option>
                            @endforeach
                        </select>

                    </div>
                    <div class="col-xl-4 col-md-6 mb-3 mb-lg-4 text-lg-start text-center">
                        <button type="submit" class="btn btn-custom" style="z-index: 0;">Apply</button>
                        <a href="{{route('explore')}}" id="clearfilter">Clear</a>
                    </div>
                </form>
                </div>
            </div>
            <div class="filter-experiences-data mt-0 mt-lg-4">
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
    </section>

    <!-- Share Modal -->
    <!-- Share Modal -->
        <div class="share-modal-wrapper modal fade" id="shareModal" tabindex="-1" aria-hidden="true">
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"><i
                    class="fa-solid fa-xmark"></i>
            </button>
            <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
                <div class="modal-content share-wrapper">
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
                        </ul>

                    </div>
                    <input type="url" name="copy_link" class="form-control" readonly id="copy_link">
                </div>
            </div>
        </div>
@endsection
@section("script")

    <script>
        // function getLocation() {
        //     if (navigator.geolocation) {
        //         navigator.geolocation.getCurrentPosition(showPosition);
        //     } else {
        //         console.log("Geolocation is not supported by this browser.");
        //     }
        // }

        function showPosition(position) {
            $("#current_lat").val(position.coords.latitude);
            $("#current_lng").val(position.coords.longitude);
            $("#filterForm").submit();
        }

        function applyFilter(show = 12, sort = 0, isfilter = 0) {
            if (sort == 3 || sort == 4) {
                // getLocation();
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


        // document.getElementById('selectalldietary').onclick = function () {
        //     var checkboxes = document.getElementsByName('dietary_filter[]');
        //     for (var checkbox of checkboxes) {
        //         checkbox.checked = this.checked;
        //     }
        // }

        // document.getElementById('selectallcuisine').onclick = function () {
        //     var checkboxes = document.getElementsByName('filter_cuisine[]');
        //     for (var checkbox of checkboxes) {
        //         checkbox.checked = this.checked;
        //     }
        // }


        // document.getElementById('selectalllocation').onclick = function () {
        //     var checkboxes = document.getElementsByName('filter_location[]');
        //     for (var checkbox of checkboxes) {
        //         checkbox.checked = this.checked;
        //     }
        // }
        // document.getElementById('selectallrating').onclick = function () {
        //     var checkboxes = document.getElementsByName('filter_rating');
        //     for (var checkbox of checkboxes) {
        //         checkbox.checked = this.checked;
        //     }
        // }


        // document.getElementById('clearfilter').onclick = function () {
        //     var checkboxes = document.getElementsByTagName("input");
        //     for (var checkbox of checkboxes) {
        //         checkbox.checked = false;
        //     }
        // }

    </script>
    <script>
        // const picker = datepicker('.filter_date-1', {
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
        
        // var eventdates = ["07-03-2023", "08-03-2023", "14-03-2023", "17-03-2023", "25-03-203", "01-04-2023", "04-04-2023", "21-04-2023", "29-04-203"];
        // var eventdates = ["29-03-2023", "06-04-2023", "13-04-2023", "20-04-2023"];


        $(function () {
            var eventdate = @json($dining_dates);
            console.log(eventdate);
              $('.explore-filter').datepicker({
                 minDate: new Date(),
                 dateFormat: 'dd-mm-yy',
                 changeMonth: true,
                 changeYear: true,
                  beforeShowDay: function (date) {
                      var datestring = jQuery.datepicker.formatDate('dd-mm-yy', date);
                      if (eventdate.indexOf(datestring) != -1) {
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
