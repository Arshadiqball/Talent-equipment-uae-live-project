@extends('frontend.homepage_layouts.content')

@section('content')

<!-- Custom Breadcrumb Starts here -->

<section class="ptb--40 breadcrumb">
    <div class="container">
        <div class="row align-items-center">
            <div class="row align-items-center">
                <div class="col-lg-6 col-md-6 col-12">
                    <h5 class="title text-center text-md-start page_heading">Add Details</h5>
                </div>
                <div class="col-lg-6 col-md-6 col-12">
                    <ul class="breadcrumb-list">
                        <li class="item"><a href="{{route('reservations')}}">Home</a></li>
                        <li class="separator"><i class="fa-solid fa-angle-right"></i></li>
                        <li class="item current page_heading">Invite Guests</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Custom Breadcrumb Ends here -->

<!-- Guest Invites Starts Here -->
<section class="pt-3 pt-lg-5 pb-5 section-gapTop">
    <div class="container">
    <form method="POST" class="form-checkout manage-guest-form" id="manage_guest_form">
    @csrf
    <input type="hidden" value="{{ route('user.invite_guest',$order_number) }}" id="send_url" name="send_url">
        <div class="row" id="guests">
            <div class="col-12 mb-4">
                <div class="custom-booking-checkbox-1">
                        <input id="treat" name="is_treat" form="manage_guest_form" type="checkbox" value="1" {{isset($order_details['order']->is_treet) && $order_details['order']->is_treet == 1 ? 'checked' : ''}}>
                        <label for="treat">
                            <span></span>This booking is my Treat!
                        </label>
                </div>
            </div>
            @php
                $count_g = 1;
                $keys_array=[];
            @endphp
            @foreach($all_guests as $key => $row)
                <input id="id{{$key+1}}" name="guests[{{$key+1}}][id]" type="hidden" value="{{$row->id}}" >
                @if($row->name && $row->age || $row->deep_linking )
                    @php
                    if($row->order_status != 'CANCELLED'){
                        $count_g = $count_g+1;
                    }
                    @endphp
                    <div class="col-lg-4 col-md-6 mb-4 {{ $row->order_status == 'CANCELLED' ? 'd-none' : ''}}">
                        <div class="checkout-guest-details h-100">
                            @if($row->name)
                                <a href="#" class="edit-dietary" data-bs-toggle="modal" data-bs-target="#adddietryrestrictions{{$key+1}}">Edit Dietary Restrictions </a>
                            @else
                            <a href="#" class="edit-dietary" data-bs-toggle="modal" data-bs-target="#adddietryrestrictions{{$key+1}}">add Dietary Restrictions </a>
                            @endif
                            @if($key == 0)
                            <input id="is_accept{{$key+1}}" name="guests[{{$key+1}}][is_accept]" type="hidden" value="1" >
                            <input id="is_waiting{{$key+1}}" name="guests[{{$key+1}}][is_waiting]" type="hidden" value="{{ $row->is_waiting ? 1 : 0 }}" >
                            <input id="deep_linking{{$key+1}}" name="guests[{{$key+1}}][deep_linking]" type="hidden" value="{{$row->deep_linking}}" >
                            <div class="custom-booking-checkbox-2 mt-2">
                                <input id="joining-confirm{{$key+1}}" name="guests[{{$key+1}}][joining]" type="checkbox" value="1" @if(strtolower($row->joining)) checked @endif>
                                <label for="joining-confirm{{$key+1}}">
                                    <span></span>
                                    I will be joining
                                </label>
                            </div>
                            @endif
                            <h6 style="padding: 20px 25px 0; margin: 0; margin-bottom: -10px; color: #6c757d;">Person 1</h6>
                            <div class="checkout-guest-details-info">
                                <div class="form-custom">
                                    <input type="text" value="{{$row->name}}" onkeypress="return blockSpecialChar(event)" name="guests[{{$key+1}}][name]" placeholder="enter person name" form="manage_guest_form">
                                </div>
                                <div class="form-custom">
                                    <input type="number" value="{{$row->age ? $row->age : ''}}" pattern="\d{1,2}(?!\d)|100" name="guests[{{$key+1}}][age]" placeholder="enter person age" form="manage_guest_form">
                                </div>
                                <div class="form-custom">
                                    <label>Gender</label>
                                    <div id="gender-radio" class="mt-2">
                                        <label for="m{{$key+1}}" class="material-icons">
                                            <input type="radio" name="guests[{{$key+1}}][gender]" id="m{{$key+1}}" form="manage_guest_form" value="Male"
                                                   @if(strtolower($row->gender) == "male") checked @endif />
                                            <span>Male</span>
                                        </label>
                                        <label for="f{{$key+1}}" class="material-icons">
                                            <input type="radio" name="guests[{{$key+1}}][gender]" id="f{{$key+1}}" form="manage_guest_form" value="Female"
                                                   @if(strtolower($row->gender) == "female") checked @endif />
                                            <span>Female</span>
                                        </label>
                                        <label for="n{{$key+1}}" class="material-icons">
                                            <input type="radio" name="guests[{{$key+1}}][gender]" id="n{{$key+1}}" form="manage_guest_form" value="Prefer not to disclose"
                                                   @if(strtolower($row->gender) == "prefer not to disclose") checked @endif />
                                            <span>Prefer Not to Disclose</span>
                                        </label>
                                    </div>
                                </div>
                                @if($row->deep_linking && $row->is_accept == 0)
                                <button type="button" class="btn-custom loadShareModal `+typecalss+`" onclick="loadShareModal('{{$order_number}}','{{$dining_id}}','deep_linking{{$key+1}}')" >Invited</button>
                                @endif
                            </div>
                        </div>
                    </div>
                @else
                    @php
                        array_push($keys_array , $key +1);
                    @endphp
                @endif
                <div class="modal fade" id="adddietryrestrictions{{$key+1}}" tabindex="-1" aria-labelledby="adddietryrestrictionsLabel" aria-hidden="true">
                    <div class="modal-dialog modal-dialog-centered">
                        <div class="modal-content">
                            <div class="modal-body p-0">
                                <p class="text-center text-white">Please tell the chef about your Allergens & Dietary restrictions for you and your guests.</p>
                                <div class="add-dietry-restriction">
                                    <h4>Dietary Restrictions*</h4>
                                    <!-- <input type="text" class="form-control" data-role="tagsinput" id="deitryrestrictioninput" value="Lactose intolerance,Vegan,Keto, Diabetes" /> -->
                                    <div class="select-allergens-dietaries">
                                        <ul class="allergens-dietaries-tags">
                                            @php
                                                $count = 0;
                                            @endphp
                                            @foreach($attr_data['dietary_restrictions'] as $di_key => $dietary)
                                            @php
                                                $count = $di_key+1;
                                            @endphp
                                                <li>
                                                    <input type="checkbox" name="guests[{{$key+1}}][c_dietaries][]" class="c_dietaries{{$key+1}}" id="checkbox{{$key+1}}_{{$di_key}}" form="manage_guest_form" value="{{$dietary->id}}" {{in_array($dietary->id,$row->s_order_dietaries) ? 'checked' : ''}} />
                                                    <label for="checkbox{{$key+1}}_{{$di_key}}">{{$dietary->title}}</label>
                                                </li>
                                            @endforeach
                                        </ul>
                                    </div>
                                </div>
                                <div class="select-allergens-box mt-2">
                                    <h4>Allergens*</h4>
                                    <div class="select-allergens-dietaries">
                                        <ul class="allergens-dietaries-tags">
                                            @foreach($attr_data['allergens'] as $i_key => $allergen)
                                            @php
                                                $i_key = $count + $i_key;
                                            @endphp
                                                <li>
                                                    <input type="checkbox" name="guests[{{$key+1}}][c_allergens][]" class="c_allergens{{$key+1}}" id="checkbox{{$key+1}}_{{$i_key}}" form="manage_guest_form" value="{{$allergen->id}}" {{in_array($allergen->id,$row->s_order_allergens) ? 'checked' : ''}} />
                                                    <label for="checkbox{{$key+1}}_{{$i_key}}">{{$allergen->title}}</label>
                                                </li>
                                            @endforeach
                                        </ul>
                                    </div>
                                </div>
                                <div class="dislike-text mt-2">
                                    <h4>Dislikes</h4>
                                    <textarea name="guests[{{$key+1}}][dislike_comment]" id="dislike_comment{{$key+1}}" cols="30" rows="10" form="manage_guest_form" placeholder="Don’t like something? Please mention">{{$row->dislike_comment}}</textarea>
                                </div>
                                <div class="mt-4">
                                    <label class="control control--checkbox">
                                        I confirm that all known Allergens & Dietary restrictions have been confirmed and I absolve any claims from the chef.
                                        <input type="checkbox" name="guests[{{$key+1}}][confirm_dieteries]" checked class="c_confirm_dieteries" value="1" form="manage_guest_form" />
                                        <div class="control__indicator"></div>
                                    </label>
                                </div>
                                <div class="mt-4 text-center">
                                    <button type="button" class="btn-custom dietry-submit" data-id="{{$key+1}}">Submit</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            @endforeach
            <input type="hidden" id="guest_count" value="{{$order_details['order']->confirmed}}" >
            <input type="hidden" id="guest_selected_count" value="{{$count_g}}" >
            <input type="hidden" id="guest_selected_sec" value="{{$count_g}}" >
            <input type="hidden" id="guest_pending_ids" value="{{json_encode($keys_array)}}" >

            <!-- <div class="col-lg-4 col-md-6 mb-4">
                <div class="checkout-guest-details h-100">
                    <a href="#" class="custom-btn-border br-tr-bl">Add Dietary Restrictions </a>
                    <div class="checkout-guest-details-info">
                        <div class="form-custom">
                            <input type="text" value="Liam Olivia">
                        </div>
                        <div class="form-custom">
                            <input type="text" value="26">
                        </div>
                        <div class="form-custom">
                            <label>Gender</label>
                            <div id="gender-radio">
                                <label for="m2" class="material-icons">
                                    <input type="radio" name="g2" id="m2" value="m2" checked/>
                                    <span>Male</span>
                                </label>
                                <label for="f2" class="material-icons">
                                    <input type="radio" name="g2" id="f2" value="f2" />
                                    <span>Female</span>
                                </label>
                                <label for="n2" class="material-icons">
                                    <input type="radio" name="g2" id="n2" value="n2" />
                                    <span>Prefer Not to Disclose</span>
                                </label>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="checkout-guest-details h-100">
                    <a href="#" class="custom-btn-border br-tr-bl">Add Dietary Restrictions </a>
                    <div class="checkout-guest-details-info">
                        <div class="form-custom">
                            <input type="text" value="" placeholder="Full Name">
                        </div>
                        <div class="form-custom">
                            <input type="text" value="" placeholder="Age">
                        </div>
                        <div class="form-custom">
                            <label>Gender</label>
                            <div id="gender-radio">

                                <label for="m3" class="material-icons">
                                    <input type="radio" name="g3" id="m3" value="m2" checked/>
                                    <span>Male</span>
                                </label>
                                <label for="f3" class="material-icons">
                                    <input type="radio" name="g3" id="f3" value="f2" />
                                    <span>Female</span>
                                </label>
                                <label for="n3" class="material-icons">
                                    <input type="radio" name="g3" id="n3" value="n2" />
                                    <span>Prefer Not to Disclose</span>
                                </label>
                            </div>
                        </div>
                    </div>
                    <a href="#" class="custom-btn-border br-tl-br">Invited</a>
                </div>
            </div> -->

        </div>
        <div class="col-12 mt-4">
            <div class="row align-items-center">
                @if($count_g <= $order_details['order']->confirmed)
                <div class="col-lg-12 mb-4">
                    <div class="guest-action-btn">
                        <button type="button" class="btn-custom mr-2 addguestbox" onclick="addguestbox('{{$order_number}}','{{$dining_id}}','')" >Add Guest Details</button>
                        <button type="button" class="btn-custom addguestbox" onclick="addguestbox('{{$order_number}}','{{$dining_id}}','invited')" >Invite Guest</button>
                    </div>

                </div>
                @else
                @endif
                <div class="col-lg-12 mb-4">
                    <div class="complete-booking-checkbox">
                            <label class="control control--checkbox">
                                <span class="text-white">I confirm that all known Dietary restrictions and Allergens for me and my guests have been confirmed and absolve all claims from the chef.</span>
                                <input for="" id="" name="confirmation" type="checkbox" value="1" class="" form="manage_guest_form" required />
                                <div class="control__indicator"></div>
                            </label>
                    </div>
                </div>
                <div class="col-lg-12 text-center complete-booking-btnbox mb-4">
                    <button type="submit" class="btn-custom checkout-btn" form="manage_guest_form" >Complete Booking</button>
                </div>
            </div>
        </div>
        </form>

    </div>
</section>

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
                    <!-- <li>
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
                    </li> -->
                    <li>
                        <a href="#" target="_blank" id="share-on-whatsapp">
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



<!-- Thank You Modal -->
<div class="booking-success modal fade" id="booking-success" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1" aria-labelledby="staticBackdropLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content">
      <div class="modal-body text-center pb-0">

        <h2 class="text-white mb-4"><strong>Success!</strong></h2>
        <img src="{{asset('homepage/web_assets')}}/image/success.svg" class="img-fluid mb-4" width="120" alt="">
        <p class="text-white mb-4">Your order against Underground Dining has been created succesfully</p>
        <a href="{{route('user.order_detail',$order_number)}}" class="btn-custom invite-guest-btn">See Your Order</a>
      </div>
    </div>
  </div>
</div>
@endsection
@section("script")
<script type="text/javascript">
        $(".dietry-submit").click(function () {
            // $('#adddietryrestrictions'+$(this).data('id')).modal('hide');
        });

        function  loadShareModal(order_number,dining_id,deep_link_id){
            console.log(deep_link_id);
            $('#copy_link').hide();
            var url = "{{route('user.invite_guest_links')}}";
            var data = {
                "_token": "{{ csrf_token() }}",
                "order_number": order_number,
                "dining_id": dining_id
            };
            $.ajax({
                url: url,
                type: "POST",
                data: data,
                success: function (response) {
                    console.log(response);
                    if (response.status) {
                        $('#'+deep_link_id).val(response.urls.route);
                        // $("#share-on-facebook").attr("href", response.urls.facebook);
                        // $("#share-on-twitter").attr("href", response.urls.twitter);
                        // $("#share-on-linkedin").attr("href", response.urls.linkedin);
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
        function  addguestbox(order_number,dining_id,type){
            let guest_pending_ids = $('#guest_pending_ids').val();
            let guest_selected_count  = $('#guest_selected_count').val();
            let guest_selected_sec  = $('#guest_selected_sec').val();
            if(guest_pending_ids){
                guest_pending_ids = JSON.parse(guest_pending_ids);
                guest_selected_count = guest_pending_ids[0] ?? 1;
                guest_pending_ids.shift();
                $('#guest_pending_ids').val(JSON.stringify(guest_pending_ids));
            }else{
                let guest_selected_count  = $('#guest_selected_count').val();
            }
            let guest_count = $('#guest_count').val();
                console.log(guest_count,guest_pending_ids,guest_selected_count);

            // for (let i = 0; i < selected_seats.length; i++) {
            // }
            let typecalss = 'dnone';
            let required = 'required';
            let checked = 'checked';
            let joining = '1';
            let is_accept = '1';
            let button = ` <a href="#" class="edit-dietary" data-bs-toggle="modal" data-bs-target="#adddietryrestrictions`+guest_selected_count+`">Add Dietary Restrictions </a>
            `;
            let invited_button = ``;
            if(type == 'invited'){
                typecalss = '';
                required = '';
                checked = '';
                joining = '0';
                is_accept = '0';
                button = ``;
                invited_button = `<button type="button" class="btn-custom loadShareModal click-`+guest_selected_count+` d-block`+typecalss+`" onclick="loadShareModal('{{$order_number}}','{{$dining_id}}','deep_linking`+guest_selected_count+`')" >Invited - Get link</button>`;
            }

            let html = `
            <div class="col-lg-4 col-md-6 mb-4">
                    <div class="checkout-guest-details h-100">
                        `+button+`
                        <div class="checkout-guest-details-info">

                        <input id="is_accept`+guest_selected_count+`" name="guests[`+guest_selected_count+`][is_accept]" type="hidden" value="`+is_accept+`" >
                        <input id="is_waiting`+guest_selected_count+`" name="guests[`+guest_selected_count+`][is_waiting]" type="hidden" value="0" >
                        <input id="deep_linking`+guest_selected_count+`" name="guests[`+guest_selected_count+`][deep_linking]" type="hidden" value="" >
                        <input id="joining`+guest_selected_count+`" name="guests[`+guest_selected_count+`][joining]" type="hidden" value="`+joining+`" >

                            <div class="form-custom">
                                <input type="text"  onkeypress="return blockSpecialChar(event)" name="guests[`+guest_selected_count+`][name]" form="manage_guest_form" placeholder="enter person `+guest_selected_count+` name" `+required+`>
                            </div>
                            <div class="form-custom">
                                <input type="number" pattern="\d{1,2}(?!\d)|100"  name="guests[`+guest_selected_count+`][age]" form="manage_guest_form" placeholder="enter person  `+guest_selected_count+` age " `+required+`>
                            </div>
                            <div class="form-custom">
                                <label>Gender</label>
                                <div id="gender-radio" class="mt-2">
                                    <label for="m`+guest_selected_count+`" class="material-icons">
                                        <input type="radio" name="guests[`+guest_selected_count+`][gender]" `+checked+` id="m`+guest_selected_count+`" form="manage_guest_form" value="Male"  />
                                        <span>Male</span>
                                    </label>
                                    <label for="f`+guest_selected_count+`" class="material-icons">
                                        <input type="radio" name="guests[`+guest_selected_count+`][gender]" id="f`+guest_selected_count+`" form="manage_guest_form" value="Female" />
                                        <span>Female</span>
                                    </label>
                                    <label for="n`+guest_selected_count+`" class="material-icons">
                                        <input type="radio" name="guests[`+guest_selected_count+`][gender]" id="n`+guest_selected_count+`" form="manage_guest_form" value="Prefer not to disclose"  />
                                        <span>Prefer Not to Disclose</span>
                                    </label>
                                </div>
                            </div>
                            `+invited_button+`
                        </div>
                    </div>
                </div>
            `;
            $('#guests').append(html);
            $('.click-'+guest_selected_count).click();
            if(guest_count == guest_selected_sec ){
                $('.addguestbox').hide();
                $('.loadShareModal').hide();
                return
            }

            $('#guest_selected_sec').val(parseInt(guest_selected_sec)+1);

            // console.log(guest_selected_count,$('#guest_pending_ids').val());
        }
</script>
@endsection
