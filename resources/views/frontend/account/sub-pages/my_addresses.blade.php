<div class="saved-addresses">
    <div class="d-block title-btn-flex">
        <div class="section-title left-title d-flex gap-1 justify-content-between">
            <h3 class="text-center text-lg-start">My Address</h3>
            <!-- <h5>We found <strong>{{--count($my_address) --}}</strong> address available in your list</h5> -->
            <a href="{{route('user.add_address')}}" class="default-btn"><span>Add Address</span></a>
        </div>
    </div>

    @if(count($my_addresses))
    <div class="billing-details  card-items-basic ">
        <ul class="item-wrap">
            @foreach($my_addresses as $key => $address)
            <li class="item mb-4">
                <div class="item-card h-100 mb-0 position-relative">
                    <div class="position-relative address-block-btn">
                        <label class="custom-selection options">
                            <input for="add-{{$key+1}}" form="set_default_form" id="add-{{$key+1}}" data-id="{{$address->id}}"  type="radio"  class="addressOptionChoose set_default_icon" @if($address->is_default == 1) checked="checked" @endif>
                            <span class="checkmark"></span>
                        </label>
                    
                    </div>
                    <div class="contents">
                        <h4 class="name">{{$address->address_type ?? ''}}</h4>
                        <p class="adrs">{{$address->location ?? ''}}</p>
                        <!-- <span class="mob-no">+971 000 0000</span> -->
                    </div>
                    <div class="action address-action">
                        <a href="{{route('user.edit_address',$address->id)}}" class="icon edit" aria-colcount="edit"><i class='bx bx-edit'></i></a>
                        <a role="button" class="icon delete delete_address_icon"   data-id="{{$address->id}}" class="delete" ><i class='bx bx-trash' ></i></a>
                        <!-- data-bs-toggle="modal" data-bs-target="#alertmodal" -->
                    </div>
                    
                </div>
            </li>
            @endforeach
        </ul>
    </div>

    @else
        <div class="text-center mt-4">
            <img src="{{asset('homepage')}}/assets/images/no_address.png" class="img-fluid mb-4" width="300" alt="">
        </div>
    @endif
</div>
<form method="POST" class="form-address_delete" id="address_delete_form">
    @csrf
    <input type="hidden" value="{{route('user.delete_address')}}" id="send_url" name="send_url">
    <input type="hidden" id="address_del_id" name="id">
</form>
<form method="POST" class="form-default_address" id="set_default_form">
    @csrf
    <input type="hidden" value="{{route('user.set_default')}}" id="send_url" name="send_url">
    <input type="hidden" id="set_default_id" name="address_id">
</form>