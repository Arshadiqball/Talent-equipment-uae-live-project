<form method="POST" class="form-address" id="address_form">
    @csrf
    <input type="hidden" value="{{ route('user.update_address') }}" id="send_url" name="send_url" />
    <input type="hidden" value="{{$address->id}}" id="id" name="id" />
    <input type="hidden" value="{{$address->latitude}}" id="());
                    document.getElementById('latti" name="latitude" />
    <input type="hidden" value="{{$address->longitude}}" id="longi1" name="longitude" />

    <div class="row billing-details">
       
        <div class="form-group col-12">
            <div class="location_wrap">
                <label>Location <span class="required">*</span></label>
                <div class="position-relative">
                    <input name="location" class="form-control mb-2" id="txt_location1" type="text" placeholder="Enter a location" value="{{$address->location??'673C+W8M - Dubai - United Arab Emirates'}}" required />
                </div>
                <div id="locationMap" style="height: 300px; border-radius: 5px; overflow: hidden;"></div>
            </div>
        </div>
        <div class="form-group col-md-6 col-sm-12">
            <label>Address Type <span class="required">*</span></label>
            <select class="form-select" name="address_type" id="address_type">
                <option value="Home" {{$address->address_type == 'Home' ? 'selected' : ''}}>Home</option>
                <option value="Work" {{$address->address_type == 'Work' ? 'selected' : ''}}>Work</option>
            </select>
        </div>

        <div class="form-group col-md-6 col-sm-12">
            <label>Apartment<span class="required">*</span></label>
            <input required="" class="form-control" name="apartment" id="apartment" value="{{$address->apartment}}" type="text" placeholder="Apartment" />
        </div>
        <div class="form-group col-md-6 col-sm-12">
            <label>Building<span class="required">*</span></label>
            <input required="" type="text" class="form-control" id="building" name="building" value="{{$address->building}}" placeholder="Building" />
        </div>
        <div class="form-group col-md-6 col-sm-12">
            <label>Street <span class="required">*</span></label>
            <input required="" class="form-control" name="street" id="street" value="{{$address->street}}" type="text" placeholder="Street" />
        </div>

        <div class="form-group col-md-6 col-sm-12">
            <label>Landmark (Optional)</label>
            <input class="form-control" name="land_mark" id="land_mark" value="{{$address->land_mark}}" type="text" placeholder="Landmark (Optional)" />
        </div>
        <div class="form-group col-md-6 col-sm-12">
            <label>Country</label>
            <select class="form-control" name="country_id" id="country_id" required>
                <option value="">Select</option>
                @php $countries = \App\Models\CountryModel::select('id','name','prefix','dial_code')->orderBy('name','asc')->where('active', 1)->get(); @endphp
                @foreach($countries as $ech)
                <option value="{{$ech->id}}" @if($ech->id == $address->country_id) selected @endif >{{$ech->name}}</option>
                @endforeach
            </select>
        </div>
        <div class="form-group col-md-6 col-sm-12">
            <label>State</label>
            <select class="form-control" name="state_id" id="state_id" required>
                <option value="">Select</option>
                @if(isset($states))
                @foreach($states as $ech)
                <option value="{{$ech->id}}" @if($ech->id == $address->state_id) selected @endif>{{$ech->name}}</option>
                @endforeach
                @endif
            </select>
        </div>
        <div class="form-group col-md-6 col-sm-12">
            <label>Area</label>
            <select class="form-control" name="area_id" id="area_id" required>
                <option value="">Select</option>
                @if(isset($cities))
                @foreach($cities as $ech)
                <option value="{{$ech->id}}" @if($ech->id == $address->city_id) selected @endif>{{$ech->name}}</option>
                @endforeach
                @endif
            </select>
        </div>
        <div class="form-group col-md-12 col-sm-12">
            <!-- <label>Is Default</label> -->
                <div class="form-check form-check-square d-flex align-items-center gap-2 p-0">
                    <label class="mb-0" for="flexRadioDefault1">
                        Set As Default Address
                    </label>
                    <input class="form-check-input m-0" type="checkbox" id="is_default" name="is_default" {{$address->is_default == '1' ? 'checked' : ''}} id="flexRadioDefault1">
                </div>
        </div>
        <div class="col-md-12 full-submit-btn">
            <button type="submit" class="default-btn"><span>Submit</span></button>
            <!-- <button type="btn" class="default-btn red add-cancel-btn">Cancel</button> -->
        </div>
    </div>
</form>
@section("script")
<!-- </div> -->
<script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyAyW33QtbRMkT_-tjb5Ff3_Y2-B-aq98u8&libraries=places&callback=initAutocomplete"></script>
<script type="text/javascript">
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
    function initAutocomplete() {

            // var latitude = 25.204819;
            // var longitude = 55.270931;
            var latitude = Number("26.85486615713369");
            var longitude = Number("75.8242966979742");
            console.log(latitude+"------"+longitude);
            
            console.log('xxxxxxxxxxxxxxxxx26.85486615713369');

            var myLatLng = {
                lat: latitude,
                lng: longitude
            };

            var map = new google.maps.Map(document.getElementById('map'), {
                center: myLatLng,
                zoom: 9,
                mapTypeControl: false,
                mapTypeId: 'roadmap'
            });

            //var marker = false; ////Has the restaurant plotted their location marker?
            var marker = new google.maps.Marker({
                draggable: true,
                position: myLatLng,
                map: map,
            });

            var geocoder = new google.maps.Geocoder();

            geocoder.geocode({
                'latLng': myLatLng
            }, function (results, status) {
                if (status == google.maps.GeocoderStatus.OK) {
                    if (results[0]) {
                        $('#txt_location1').val(results[0].formatted_address);
                    }
                }
            });

            google.maps.event.addListener(marker, 'dragend', function () {
                geocoder.geocode({
                    'latLng': marker.getPosition()
                }, function (results, status) {
                    if (status == google.maps.GeocoderStatus.OK) {
                        if (results[0]) {
                            $('#txt_location1').val(results[0].formatted_address);
                        }
                    }
                });
            });

            google.maps.event.addListener(map, 'click', function () {
                geocoder.geocode({
                    'latLng': marker.getPosition()
                }, function (results, status) {
                    if (status == google.maps.GeocoderStatus.OK) {
                        if (results[0]) {
                            $('#txt_location1').val(results[0].formatted_address);
                        }
                    }
                });
            });

            //Listen for any clicks on the map.
            google.maps.event.addListener(map, 'click', function (event) {
                //Get the location that the restaurant clicked.
                var clickedLocation = event.latLng;
                //If the marker hasn't been added.
                if (marker === false) {
                    //Create the marker.
                    marker = new google.maps.Marker({
                        position: clickedLocation,
                        map: map,
                        draggable: true //make it draggable
                    });

                } else {
                    //Marker has already been added, so just change its location.
                    marker.setPosition(clickedLocation);
                }
                //Get the marker's location.
                var currentLocation = marker.getPosition();
                //Add lat and lng values to a field that we can save.
                document.getElementById('latti1').value = currentLocation.lat(); //latitude
                document.getElementById('longi1').value = currentLocation.lng(); //longitude


            });

            //Listen for drag events!
            google.maps.event.addListener(marker, 'dragend', function (event) {
                var currentLocation = marker.getPosition();
                //Add lat and lng values to a field that we can save.
                document.getElementById('latti1').value = currentLocation.lat(); //latitude
                document.getElementById('longi1').value = currentLocation.lng(); //longitude
            });

            // Create the search box and link it to the UI element.
            var input = document.getElementById('txt_location1');
            var searchBox = new google.maps.places.SearchBox(input);
            map.controls[google.maps.ControlPosition.TOP_LEFT].push(input);

            // Bias the SearchBox results towards current map's viewport.
            map.addListener('bounds_changed', function () {
                searchBox.setBounds(map.getBounds());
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
                    document.getElementById('latti1').value = place.geometry.location.lat(); //latitude
                    document.getElementById('longi1').value = place.geometry.location.lng(); //longitude

                });

                map.fitBounds(bounds);
            });
        }
    
</script>
@endsection