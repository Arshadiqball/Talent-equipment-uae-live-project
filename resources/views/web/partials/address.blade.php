	   <!-- Address List Modal -->
<div class="modal fade" id="addressModal" tabindex="-1" aria-labelledby="addressModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title" id="addressModalLabel">Choose Address</h5>
          <button type="button" class="close" data-dismiss="modal" aria-label="Close">
            <span aria-hidden="true">&times;</span>
          </button>
        </div>
        <div class="modal-body">
            <form>
              <div id="laddress">
                @csrf
               
                @if(count($addresses))
                @foreach($addresses as $key => $row)
                    @if($row->is_default ==1)
                    <input type="hidden" name="address_id" value="{{$row->id}}" form="checkout_form" id="address_id">
                    
                    @endif
                    <div class="adress-item item">
                        <div class="lower-content">                    
                          <div class="form-check">
                            <input class="form-check-input addressid_opt" form="checkout_form" name="addressid" type="radio" value="{{$row->id}}" id="addrss{{$row->id}}" @if($row->is_default ==1) checked @endif locname="{{$row->first_name.' '.$row->last_name}}" locaddress="{{$row->location}}">
                            <label class="form-check-label" for="addrss{{$row->id}}">
                                <h3>{{$row->first_name.' '.$row->last_name}}</h3>
                                <div class="d-flex justify-content-between">
                                    <p class="price">{{$row->location}}</p>
                                </div>
                            </label>
                          </div>
                        </div>
                    </div>     
                @endforeach
                

                @endif   
                </div> 
                <button data-toggle="modal" data-target="#addressNewModal" data-dismiss="modal" class="theme-btn btn-style-one checkout-btn secondery-btn mt-3"><span class="btn-title">Add New Address</span></button>
                <button class="theme-btn btn-style-one checkout-btn mt-3 change_address"><span class="btn-title ">Submit</span></button>
        </form>
        </div>
      </div>
    </div>
</div>
<div class="address-modal-wrapper modal fade" id="addressNewModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLongTitle" aria-hidden="true">
      
      <div class="modal-dialog modal-xl modal-dialog-centered modal-dialog-scrollable">
          
          <div class="modal-content position-relative">
              <button type="button" class="btn-close" data-dismiss="modal" aria-label="Close"><i class="fa-solid fa-xmark"></i></button>
              <div class="modal-header b-0 p-0">
                  <h3 class="modal-title mb-0">Add/Edit Address</h3>
              </div>
              <div class="modal-body">
                  <div class="form-wrapper-one border-0 p-0">

                      <form action="#" data-parsley-validate="true" method="post" id="add_edit_address">
                        @csrf
                        
                        <input type="hidden" value="25.117075900000007" id="lat" name="latitude" />
                        <input type="hidden" value="55.20413808728027" id="long" name="longitude" />
                          <div class="row">
                              <div class="col-lg-6">
                                  
                                  <div class="mb-4">
                                      <div class="location_wrap">
                                          <input type="text" class=" autocomplete pac-target-input" name="location"  id="location" style="z-index: 0; position: absolute; left: 0px; top: 0px;" placeholder="Enter your location" value="4683+VJH - Halim St - Al Barsha - Al Barsha 1 - Dubai - United Arab Emirates" autocomplete="off">
                                          <div id="locationMap"></div>
                                          <div class="location-wrap-map mt-4" >
                                              <!-- <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3722504.3860201286!2d51.71183150969869!3d24.337497293019872!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3e5e48dfb1ab12bd%3A0x33d32f56c0080aa7!2sUnited%20Arab%20Emirates!5e0!3m2!1sen!2sin!4v1663745222863!5m2!1sen!2sin" height="350" width="100%" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe> -->
                                          </div>
                                      </div>
                                  </div>
                              </div>
                              <div class="col-lg-6">
                                  <div class="row">
                                      <div class="col-lg-6">
                                          <div class="mb-3">
                                              <label for="first_name" class="form-label">First Name</label>
                                              <input name="first_name" id="first_name" type="text">
                                          </div>
                                      </div>
                                      <div class="col-lg-6">
                                          <div class="mb-3">
                                              <label for="last_name" class="form-label">Last Name</label>
                                              <input name="last_name" id="last_name" type="text">
                                          </div>
                                      </div>
                                      <div class="col-lg-6">
                                          <div class="mb-3">
                                              <label for="email" class="form-label">Email Address</label>
                                              <input name="email" id="email" type="email">
                                          </div>
                                      </div>
                                      <div class="col-lg-6">
                                          <div class="">
                                              <label for="contact-name" class="form-label">Mobile</label>
                                              <div class="row">
                                                  <div class="col-lg-4 pr-0">
                                                      <select name="dialcode" id="dialcode" data-parsley-required="true">
                                                          @foreach($countries as $each)
                                                  <option value="{{$each->dial_code}}">+{{$each->dial_code}}</option>
                                                  @endforeach
                                                      </select>
                                                  </div>
                                                  <div class="col-lg-8 mb-3">
                                                      <input name="mobile" id="mobile" type="text" data-parsley-required="true">
                                                  </div>
                                              </div>
                                          </div>
                                      </div>
                                      <div class="col-lg-6">
                                          <div class="">
                                              <label for="contact-name" class="form-label">Country</label>
                                              <select name="country_id" id="country_id" data-parsley-required="true">
                                                  <option value="">Choose Country</option>
                                                  @foreach($countries as $each)
                                                  <option value="{{$each->id}}">{{$each->name}}</option>
                                                  @endforeach
                                              </select>
                                          </div>
                                      </div>
                                      <div class="col-lg-6">
                                          <div class="">
                                              <label for="contact-name" class="form-label">City</label>
                                              <select name="state_id" id="state_id" data-parsley-required="true">
                                                  <option value="">Choose City</option>
                                                  
                                              </select>
                                          </div>
                                      </div>
  
                                      
                                      <div class="col-lg-12 mb-3">
                                          <label for="contact-name" class="form-label">Building Name /No ,Floor , Apartment</label>
                                          <input name="building" id="building" type="text" data-parsley-required="true">
                                      </div>
  
                                      <div class="col-lg-12 mb-3">
                                          <div class="row">
                                              <div class="col-lg-6">
                                                  <div class="mb-3">
                                                      <label for="contact-name" class="form-label">Street Name</label>
                                                      <input name="street" id="street" type="text" data-parsley-required="true">
                                                  </div>
                                              </div>
                                              <div class="col-lg-6 mb-3">
                                                  <label for="contact-name" class="form-label">Nearest Landmark</label>
                                                  <input name="land_mark" id="landmark" type="text" data-parsley-required="true">
                                              </div>
                                          </div>
                                      </div>
                                      <div class="col-lg-12">
                                          <div class="form-check form-switch mb-3">
                                              <input class="form-check-input" type="checkbox" name="is_default" value="1"  role="switch" id="flexSwitchCheckChecked">
                                              <label class="form-check-label" for="flexSwitchCheckChecked">Set As Default Address</label>
                                          </div>
                                      </div>
                                  </div>
                              </div>
  
                              <div class="col-md-12 text-center mb-2">
                                  <button name="submit" type="submit" class="theme-btn btn-style-one"><span class="btn-title">Create</span></button>
                             </div>
                          </div>
                      </form>
                  </div>
              </div>
          </div>
      </div>
    </div>
   <script type="text/javascript">
    $('.change_address').on('click',function(e){
        
        e.preventDefault();  
        $('#address_id').val($('.addressid_opt:checked').val());
        $('#addressModal').modal('hide');
        
       
        $('#selected_address').html('<div class="lower-content">'+
                          '<h3><a href="#" style="pointer-events: none;">'+$('.addressid_opt:checked').attr('locname')+'</a></h3>'+
                          '<div class="d-flex justify-content-between">'+
                            '<p class="price">'+$('.addressid_opt:checked').attr('locaddress')+'</p>'+
                          '</div>'+
                        '</div>');
    });

    $('#add_edit_address').on('submit',function(e){
        e.preventDefault();
        var formData = new FormData(this);
        console.log(formData);
         $.ajax({
              type: "POST",                
              url: '{{route("user.update_address")}}',
              data: {
                  'country_id' :$('#country_id').val(),
                  'state_id' :$('#state_id').val(),
                  'city_id' :$('#area_id').val()??0,
                  'building':$('#building').val(),
                  'street':$('#street').val(),
                  'land_mark':$('#landmark').val(),
                  'first_name':$('#first_name').val(),
                  'last_name':$('#last_name').val(),
                  'email':$('#email').val(),
                  'address_id':$('#address_id').val(),
                  'location':$('#location').val(),
                  'latitude':$('#lat').val(),
                  'longitude':$('#long').val(),
                  'dial_code':$('#dial_code').val(),
                   'mobile':$('#mobile').val(),
                  '_token' : '{{csrf_token()}}'
              },               
              dataType: 'json',
              success: function(res) {
                  if(res.status =='1') {
                    //$('#messagealert').html('Address saved successfully');
                    //$('#alertsuccess').modal('show');  
                    setTimeout(function(){
                       $('#addressNewModal').modal('hide');
                       $('#laddress').html(res.addresses_view);
                       $('#addressModal').modal('show');
                      //window.location.reload();
                     }, 1500);
                  }
              }
          });
    })
    $('#country_id').on('change',function(){
        var country_id = $(this).val();
         $.ajax({
                type: "POST",                
                url: '{{url("common/states/get_state_by_country")}}',
                data: {
                    'country_id' :country_id,
                    '_token' : '{{csrf_token()}}'
                },               
                dataType: 'json',
                success: function(res) {
                    $('#state_id').html(res.list);
                }
            });
    });

    $('#state_id').on('change',function(){
        var state_id = $(this).val();
         $.ajax({
                type: "POST",                
                url: '{{url("common/cities/get_area_by_state")}}',
                data: {
                    'id' :state_id,
                    '_token' : '{{csrf_token()}}'
                },               
                dataType: 'json',
                success: function(res) {
                    $('#area_id').html(res.list);
                }
            });
    })

    var currentLat = 25.1170759;
    var currentLong = 55.2069705;
    //$("#location").val(currentLat+","+currentLong);

    currentlocation = {
        lat: currentLat,
        lng: currentLong,
    };
    var customPin = {
        url: "homepage/assets/images/map_pin.png",
        size: new google.maps.Size(50, 50),
        origin: new google.maps.Point(0, 0),
        anchor: new google.maps.Point(25, 50),
    };
    initMap();
    initAutocomplete();
    function initMap() {
        map2 = new google.maps.Map(document.getElementById("locationMap"), {
            center: {
                lat: currentlocation.lat,
                lng: currentlocation.lng,
            },
            zoom: 14,
            gestureHandling: "greedy",
            mapTypeControl: false,
            mapTypeControlOptions: {
                style: google.maps.MapTypeControlStyle.DROPDOWN_MENU,
            },
            streetViewControlOptions: {
                position: google.maps.ControlPosition.LEFT_BOTTOM,
            },
        });

        geocoder = new google.maps.Geocoder();

        // geocoder2 = new google.maps.Geocoder;
        usermarker = new google.maps.Marker({
            position: {
                lat: currentlocation.lat,
                lng: currentlocation.lng,
            },
            map: map2,
            draggable: true,
            icon: customPin,
            animation: google.maps.Animation.BOUNCE,
        });

        //map click
        google.maps.event.addListener(map2, "click", function (event) {
            updatepostition(event.latLng, "movemarker");
            //drag end event
            usermarker.addListener("dragend", function (event) {
                // alert();
                updatepostition(event.latLng, "movemarker");
            });
        });

        //drag end event
        usermarker.addListener("dragend", function (event) {
            // alert();
            updatepostition(event.latLng);
        });

        var input = document.getElementById('location');
            var searchBox = new google.maps.places.SearchBox(input);
            map2.controls[google.maps.ControlPosition.TOP_LEFT].push(input);

            // Bias the SearchBox results towards current map's viewport.
            map2.addListener('bounds_changed', function () {
                searchBox.setBounds(map2.getBounds());
            });

            var markers = [];
            // Listen for the event fired when the restaurant selects a prediction and retrieve
            // more details for that place.
            searchBox.addListener('places_changed', function () {
                var places = searchBox.getPlaces();

                if (places.length == 0) {
                    return;
                }

                // Clear out the old markers.
                markers.forEach(function (marker) {
                    marker.setMap(null);
                });
                markers = [];

                // For each place, get the icon, name and location.
                var bounds = new google.maps.LatLngBounds();
                places.forEach(function (place) {
                    if (!place.geometry) {
                        console.log("Returned place contains no geometry");
                        return;
                    }
                    var icon = {
                        url: place.icon,
                        size: new google.maps.Size(71, 71),
                        origin: new google.maps.Point(0, 0),
                        anchor: new google.maps.Point(17, 34),
                        scaledSize: new google.maps.Size(25, 25)
                    };

                    // Create a marker for each place.
                    markers.push(new google.maps.Marker({
                        map: map,
                        icon: icon,
                        title: place.name,
                        position: place.geometry.location
                    }));

                    if (place.geometry.viewport) {
                        // Only geocodes have viewport.
                        bounds.union(place.geometry.viewport);
                    } else {
                        bounds.extend(place.geometry.location);
                    }

                    //alert(place.geometry.location.lat());alert(place.geometry.location.lng());
                    document.getElementById('lat').value = place.geometry.location.lat(); //latitude
                    document.getElementById('long').value = place.geometry.location.lng(); //longitude

                });

                map2.fitBounds(bounds);
            });
    }
    function initAutocomplete() {
        // Create the search box and link it to the UI element.
        var input = document.getElementById("location");

        var autocomplete = new google.maps.places.Autocomplete(input);

        autocomplete.setComponentRestrictions({ country: ["ae"] });

        autocomplete.addListener("place_changed", function () {
            var place = autocomplete.getPlace();
            document.getElementById("location").innerHTML = place.formatted_address;
            document.getElementById("lat").innerHTML = place.geometry.location.lat();
            document.getElementById("long").innerHTML = place.geometry.location.lng();
            updatepostition(place.geometry.location);
        });


    }
    updatepostition = function (position, movemarker) {
        geocodePosition(position);
        usermarker.setPosition(position);
        map2.panTo(position);
        map2.setZoom(15);
        let createLatLong = position.lat() + "," + position.lng();
        $("#lat").val(position.lat());
        $("#long").val(position.lng());
        // console.log("Address Lat/long="+createLatLong);
        $("#location").val(createLatLong);
    };
    function geocodePosition(pos) {
        geocoder.geocode(
            {
                latLng: pos,
            },
            function (responses) {
                if (responses && responses.length > 0) {
                    usermarker.formatted_address = responses[0].formatted_address;
                } else {
                    usermarker.formatted_address = "Cannot determine address at this location.";
                }
                $("#location").val(usermarker.formatted_address);
            }
        );
    }

</script>
