<div class="products-area my-pets-account-areas">

    <div class="container">
        <div class="section-title left-title">
            <h5>We found <strong>{{count($my_pets)}}</strong> pets available in your list</h5>
            <a href="{{route('user.add_pet')}}" class="default-btn"><span>Add New</span></a>
        </div>
        @if(count($my_pets))
        <div class="pets-added">
            <div class="row">
                @foreach($my_pets as $key => $row)
                <div class="col-lg-3 col-md-6 col-sm-6 mb-4">
                    <div class="single-products-box mb-0 h-100">
                        <div class="image position-relative" style="border-radius: 16px;">
                            <a role="button" class="d-block" style="border-radius: 16px;">
                               @if(!empty($row->image)) <img src="{{$row->image}}" alt="{{$row->name}}" style="border-radius: 16px;">
                               @else
                               <div style="height: 150px; "></div>
                               @endif
                            </a>
                            @if(\Auth::user()->id == $row->user_id)
                            <a href="javascript:void(0)" class="single-products-btns-share share_pet_icon"  data-id="{{$row->id}}" >
                                    <i class='bx bx-share-alt' ></i>
                            </a>
                            @endif
                        </div>
                        <div class="content mt-2">
                            <h3><a role="button">{{$row->name}}</a></h3>
                            <p class="breed">{{$row->bread->name ?? ''}}</p>
                        </div>
                        <div class="single-products-btns">
                            @if(\Auth::user()->id == $row->user_id)
                            <a href="{{route('user.edit_pet',$row->id)}}" class="single-products-btns-edit">
                                <i class='bx bx-edit' ></i>Edit
                            </a>
                            <a href="javascript:void(0)" class="single-products-btns-trash delete_pet_icon"  data-id="{{$row->id}}" >
                                <!-- data-bs-toggle="modal" data-bs-target="#alertmodal" -->
                                <i class='bx bx-trash-alt'></i> Delete
                            </a>
                            <a href="javascript:void(0)" class="single-products-btns-share share_pet_icon d-none"  data-id="{{$row->id}}" >
                                <!-- data-bs-toggle="modal" data-bs-target="#shareModal" -->
                                <i class='bx bx-share-alt' ></i> 
                            </a>
                            @else
                                <a href="javascript:void(0)" class="single-products-btns-trash delete_pet_icon" data-shared="1" data-id="{{$row->id}}" >
                                    <i class='bx bx-trash-alt'></i> Delete
                                </a>
                            @endif
                        </div>
                        
                    </div>
                </div>
                @endforeach
                
            </div>
        </div>
        @else
            <div class="text-center mt-4">
                <img src="{{asset('homepage')}}/assets/images/no_pet_found.png" class="img-fluid mb-4" width="300" alt="">
            </div>
        @endif
    </div>    
</div>

<form method="POST" class="form-pet_delete" id="pet_delete_form">
    @csrf
    <input type="hidden" value="{{route('user.delete_pet')}}" id="send_url" name="send_url">
    <input type="hidden" id="pet_del_id" name="id">
    <input type="hidden" id="pet_shared" name="pet_shared">
</form>
<form method="POST" class="form-pet_share" id="pet_share_form">
    @csrf
    <input type="hidden" value="{{route('user.pet_share')}}" id="send_url" name="send_url">
    <input type="hidden" id="pet_share_id" name="id">
</form>