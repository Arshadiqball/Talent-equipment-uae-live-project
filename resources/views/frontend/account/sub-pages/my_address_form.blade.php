 <form  method="post" id="add_edit_address" data-parsley-validate="true" >
                        @csrf
                        <input type="hidden" value="{{$address->id??0}}" name="id" id="address_id"/>
                        <input type="hidden" value="{{route('user.update_address')}}" id="send_url" name="send_url" />
                        <input type="hidden" value="{{$address->latitude??'25.122206482527407'}}" id="lat" name="latitude" />
                        <input type="hidden" value="{{$address->longitude??'55.204925537109375'}}" id="long" name="longitude" />
                          <div class="row">
                              <div class="col-lg-6">
                                  
                                  <div class="mb-4">
                                      <div class="location_wrap">
                                          <input type="text" class="autocomplete pac-target-input" name="location"  required id="location" style="z-index: 0; position: absolute; left: 0px; top: 0px;" placeholder="Enter your location" value="{{$address->location??'4683+VJH - Halim St - Al Barsha - Al Barsha 1 - Dubai - United Arab Emirates'}}" autocomplete="off">
                                          <div id="locationMap"></div>
                                         
                                      </div>
                                  </div>
                              </div>
                              <div class="col-lg-6">
                                  <div class="row">
                                      <div class="col-lg-6">
                                          <div class="mb-3">
                                              <label for="first_name" class="form-label">First Name</label>
                                              <input name="first_name" value="{{$address->first_name??''}}" id="first_name" required type="text">
                                          </div>
                                      </div>
                                      <div class="col-lg-6">
                                          <div class="mb-3">
                                              <label for="last_name" class="form-label">Last Name</label>
                                              <input name="last_name" id="last_name" value="{{$address->last_name??''}}" required type="text">
                                          </div>
                                      </div>
                                      <div class="col-lg-6">
                                          <div class="mb-3">
                                              <label for="email" class="form-label">Email Address</label>
                                              <input name="email" id="email" value="{{$address->email??''}}" required type="email">
                                          </div>
                                      </div>
                                      <div class="col-lg-6">
                                          <div class="">
                                              <label for="contact-name" class="form-label">Mobile</label>
                                              <div class="row">
                                                  <div class="col-lg-4 pr-0">
                                                      <select name="dialcode" id="dialcode" required data-parsley-required="true">
                                                          @foreach($countries as $each)
                                                  <option value="{{$each->dial_code}}" @if(!empty($address)) {{$address->dial_code==$each->dial_code ? "selected" : null}} @endif>+{{$each->dial_code}}</option>
                                                  @endforeach
                                                      </select>
                                                  </div>
                                                  <div class="col-lg-8 mb-3">
                                                      <input name="mobile" id="mobile" type="text" value="{{$address->mobile??''}}" data-parsley-required="true">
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
                                                  <option value="{{$each->id}}" @if(!empty($address)) {{$address->country_id==$each->id ? "selected" : null}} @endif>{{$each->name}}</option>
                                                  @endforeach
                                              </select>
                                          </div>
                                      </div>
                                      <div class="col-lg-6">
                                          <div class="">
                                              <label for="contact-name" class="form-label">City</label>
                                              <select name="state_id" id="state_id" data-parsley-required="true">
                                                  <option value="">Choose City</option>
                                                  @foreach($states as $value)
                                                   <option value="{{$value->id}}" @if(!empty($address)) {{$address->state_id==$value->id ? "selected" : null}} @endif>{{$value->name}}</option>
                                                  @endforeach
                                                  
                                              </select>
                                          </div>
                                      </div>
  
                                     
                                      <div class="col-lg-12 mb-3">
                                          <label for="contact-name" class="form-label">Building Name /No ,Floor , Apartment</label>
                                          <input name="building" id="building" value="{{$address->building??''}}" type="text" data-parsley-required="true">
                                      </div>
  
                                      <div class="col-lg-12 mb-3">
                                          <div class="row">
                                              <div class="col-lg-6">
                                                  <div class="mb-3">
                                                      <label for="contact-name" class="form-label">Street Name</label>
                                                      <input name="street" id="street" type="text" value="{{$address->street??''}}" data-parsley-required="true">
                                                  </div>
                                              </div>
                                              <div class="col-lg-6 mb-3">
                                                  <label for="contact-name" class="form-label">Nearest Landmark</label>
                                                  <input name="land_mark" id="landmark" value="{{$address->land_mark??''}}" type="text" data-parsley-required="true">
                                              </div>
                                          </div>
                                      </div>
                                      <div class="col-lg-12">
                                          <div class="form-check form-switch mb-3">
                                              <input class="form-check-input" type="checkbox" @if(!empty($address)) {{$address->is_default==1 ? "checked" : null}} @endif  name="is_default" value="1"  role="switch" id="flexSwitchCheckChecked">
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
<script src="https://cdnjs.cloudflare.com/ajax/libs/parsley.js/2.9.2/parsley.min.js" integrity="sha512-eyHL1atYNycXNXZMDndxrDhNAegH2BDWt1TmkXJPoGf1WLlNYt08CSjkqF5lnCRmdm3IrkHid8s2jOUY4NIZVQ==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>

<script src="https://cdnjs.cloudflare.com/ajax/libs/parsley.js/2.9.2/parsley.js" integrity="sha512-Fq/wHuMI7AraoOK+juE5oYILKvSPe6GC5ZWZnvpOO/ZPdtyA29n+a5kVLP4XaLyDy9D1IBPYzdFycO33Ijd0Pg==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
                    <script type="text/javascript">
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
                  'is_default':$('#flexSwitchCheckChecked').val(),
                   'mobile':$('#mobile').val(),
                  '_token' : '{{csrf_token()}}'
              },               
              dataType: 'json',
              success: function(res) {
                  if(res.status =='1') {
                     $('#messagealert').html(res.message);
                     $('#alertsuccess').modal('show');
                     $('#addressmodal').modal('hide');
                    setTimeout(function(){
                       $('#addressmodal').modal('hide');
                      window.location.href = "{{route('user.my_account')}}?tab=myaddress";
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
                    </script>
                
