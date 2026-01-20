
    <link rel="stylesheet" href="{{asset('homepage/web_assets')}}/css/body-white.css"/>
        <input  id="load_address_form" type="hidden"  value="{{route('user.load_address_form')}}"  />

    <!-- <link rel="stylesheet" href="css/body-white.css" /> -->



<div class="user-dashboard-content">
    <h3 class="text-center text-lg-start d-none">My Locations</h3>
    <!-- <div class="mt-4 mb-2 form-wrapper-my-account"> -->
    <div class="mb-2 form-wrapper-my-account">
            <div class="row">
                <div class="col-12 mb-5 text-end">
                    <a href="javascript:Void(0);" class="btn-custom get_address" data-id=""> <i class="fa-solid fa-plus"></i> Add Address </a>
                </div>
                @foreach ($addresses as $key => $address)
                  <div class="col-lg-4 mb-4 h-100">
                      <div class="address-box">
                          <div class="address-block-btn position-relative mt-2">
                              <label class="custom-selection options">
                                  <!-- <input for="payOn" id="payOn" name="address" type="radio" value="1271" class="paymentOptionChoose"> -->
                                  <!-- <span class="checkmark"></span> -->
                                  <div class="address-box-info">
                                      <h6>{{$address['address_type'] == 'others' ? $address['title'] : ucfirst($address['address_type'])}}</h6>
                                      <!-- <p>ass@lorem.com</p>
                                      <p>+97-12345655</p> -->
                                      <p>{{$address['location']}} </p>
                                  </div>
                              </label>
                          </div>
                          
                          <div class="address-box-action">
                              <a href="javascript:Void(0);" class="address-box-action-btn get_address" data-id="{{$address['id']}}">
                                  <img src="{{asset('homepage/web_assets')}}/image/edit.svg" alt="">
                              </a>
                              <a href="javascript:Void(0);" class="address-box-action-btn" onclick="open_Delete('{{$address['id']}}')">
                                  <img src="{{asset('homepage/web_assets')}}/image/trash.svg" alt="">
                              </a>
                          </div>
                      </div>
                  </div>
                @endforeach

                
            </div>
        </div>
    </div>

    
    <div class="address-modal-wrapper modal fade" id="addressmodal" tabindex="-1" aria-hidden="true">
      <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"><i class="fa-solid fa-xmark"></i></button>
      <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
          <div class="modal-content">
              <div class="modal-header b-0 p-0">
                  <h3 class="modal-title mb-0" style="color: #486a85;">Add/Edit Address</h3>
              </div>
              <button class="btn-closemodal" data-bs-dismiss="modal"><i class="bx bx-x"></i></button>
              <div class="modal-body pt-0 pb-0" id="address_form">
                  
              </div>
          </div>
      </div>
    </div>
<form id="user_add_address"  method="post">
      @csrf
  </form>


    <div class="address-modal-wrapper modal fade" id="deleteaddress" tabindex="-1" aria-hidden="true">
      <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"><i class="fa-solid fa-xmark"></i></button>
      <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
          <div class="modal-content">
              <div class="modal-body text-center">
                  <h2>Are you sure?</h2>
                  <p>Once deleted, you will not be able to recover this data!</p>
                  <input type="hidden" id="address_">
                  <div class="action-modal-button">
                      <button type="button" class="btn btn-custom mr--10 w-auto" onclick="delete_address()">Delete</button>
                      <button type="button" class="btn btn-gray w-auto" data-bs-dismiss="modal">Cancel</button>
                  </div>
              </div>
          </div>
      </div>
    </div>



