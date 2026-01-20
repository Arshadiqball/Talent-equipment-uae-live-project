@if(count($addresses))
    @foreach($addresses as $key => $row)  
        @php $row = (object)$row; @endphp
        @if( isset($row->is_default) &&  $row->is_default ==1)
        <input type="hidden" name="address_id" value="{{$row->id}}" form="checkout_form" id="address_id">
        
        @endif

        <div class="adress-item item fffffffffffff">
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