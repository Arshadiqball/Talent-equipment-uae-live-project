<div class="accordion" id="accordionExample">
    <div class="accordion-item">
        <input type="text" id="keyword" name="keyword"
                       value="{{$keyword ?? ''}}"
                       class=" w-100 custom_input" value=""
                       placeholder="Enter Keyword">
    </div>
    <div class="accordion-item">
        <h2 class="accordion-header" id="headingOne">
            <button class="accordion-button collapsed fw-bold" type="button"
                    data-bs-toggle="collapse" data-bs-target="#collapseOne"
                    aria-expanded="false" aria-controls="collapseOne">

                    <span style="display: flex; align-items: center; justify-content: space-between; width: 100%; margin-right: 5px;">
                        <span>
                            <img src="{{asset('homepage/web_assets')}}/image/date_icon.svg" class="mr-2" width="15" height="15" alt="" style="margin-top: -3px;"> Date
                        </span>
                        @if(!is_null($filter_date))
                            <i class="fa-solid fa-circle" style="color: deeppink;"></i>
                        @endif
                    </span>
                

                
            </button>
        </h2>
        <div id="collapseOne" class="accordion-collapse collapse"
             aria-labelledby="headingOne" data-bs-parent="#accordionExample">
            <div class="accordion-body pt-0">
                {{--<input type="text" id="filter_date" name="filter_date"
                       value="{{$filter_date}}"
                       class="filter_date w-100 custom_input" value=""
                       placeholder="Select Start Date">--}}

                <!-- Below Commented Code for Start And End Date  -->
                <div class="mb-2">
                    <label for="" class="text-capitalize text-black mb-1">Start Date</label>
                    <input type="text" name="filter_start_date" id="filter_start_date" class="datepicker-filter w-100 custom_input" value="{{$filter_start_date ?? ''}}" placeholder="Select Start Date">
                </div>
                <div class="mb-0">
                    <label for="" class="text-capitalize text-black mb-1">End Date</label>
                    <input type="text" name="filter_end_date" id="filter_end_date" class="datepicker-filter w-100 custom_input" value="{{$filter_end_date ?? ''}}" placeholder="Select End Date">
                </div>
            </div>
        </div>
    </div>
    <div class="accordion-item">
        <h2 class="accordion-header" id="headingTwo">
            <button class="accordion-button collapsed fw-bold" type="button"
                    data-bs-toggle="collapse" data-bs-target="#collapseTwo"
                    aria-expanded="false" aria-controls="collapseTwo">
                <span style="display: flex; align-items: center; justify-content: space-between; width: 100%; margin-right: 5px;">
                        <span>
                            <img src="{{asset('homepage/web_assets')}}/image/dietary_icon.svg" class="mr-2" width="15" height="15" alt="" style="margin-top: -3px;"> Allergens
                        </span>
                        @if(count($filter_dietary) > 0)
                            <i class="fa-solid fa-circle" style="color: deeppink;"></i>
                        @endif
                </span>
            </button>
        </h2>
        <div id="collapseTwo" class="accordion-collapse collapse"
             aria-labelledby="headingTwo" data-bs-parent="#accordionExample">
            <div class="accordion-body pt-0">
                <ul class="p-0 m-0">
                    <li>
                        <div class="select_all_input mb-3">
                            <input type="checkbox" id="selectalldietary"
                                   name="selectalldietary">
                            <label for="selectalldietary"
                                   class="pink-color fw-bold text-capitalize"> Select
                                All</label>
                        </div>
                    </li>
                    @foreach($dietary as $diet)
                        <li>
                            <div class="custom-select-filter">
                                <label for="101" class="text-black text-capitalize w-100">
                                    {{$diet->title}}
                                </label>
                                <input type="checkbox" name="dietary_filter[]"
                                       @if(isset($filter_dietary) && in_array($diet->id,$filter_dietary)) checked
                                       @endif
                                       value="{{$diet->id}}">
                            </div>
                        </li>
                    @endforeach
                </ul>
            </div>
        </div>
    </div>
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
                            <i class="fa-solid fa-circle" style="color: deeppink;"></i>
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
        <h2 class="accordion-header" id="headingFour">
            <button class="accordion-button collapsed fw-bold" type="button"
                    data-bs-toggle="collapse" data-bs-target="#collapseFour"
                    aria-expanded="false" aria-controls="collapseFour">

                <span style="display: flex; align-items: center; justify-content: space-between; width: 100%; margin-right: 5px;">
                        <span>
                            <img src="{{asset('homepage/web_assets')}}/image/location_icon.svg"
                            class="mr-2" width="15" height="15" alt="" style="margin-top: -3px;">
                            Location
                        </span>
                        @if(count($filter_locations) > 0)
                            <i class="fa-solid fa-circle" style="color: deeppink;"></i>
                        @endif
                </span>
            </button>
        </h2>
        <div id="collapseFour" class="accordion-collapse collapse"
             aria-labelledby="headingFour" data-bs-parent="#accordionExample">
            <div class="accordion-body pt-0">
                <ul class="p-0 m-0">
                    <li>
                        <div class="select_all_input mb-3">
                            <input type="checkbox" id="selectalllocation"
                                   name="selectalllocation">
                            <label for="selectalllocation"
                                   class="pink-color fw-bold text-capitalize"> Select
                                All</label>
                        </div>
                    </li>
                    @foreach($locations as $location)
                        <li>
                            <div class="custom-select-filter">
                                <label for="301" class="text-black text-capitalize w-100">
                                    {{$location->location}}
                                </label>
                                <input type="checkbox" name="filter_location[]"
                                       @if(in_array($location->location, $filter_locations)) checked
                                       @endif
                                       value="{{$location->location}}">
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
                            <i class="fa-solid fa-circle" style="color: deeppink;"></i>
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