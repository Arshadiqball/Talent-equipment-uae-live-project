@if(count($addresses))
	@foreach($addresses as $key => $row)
		@php
		$row = (object)$row;
		@endphp
	    <li class="item mb-2">
	        <div class="item-card h-100">
	            <label class="select-radio mb-0">
	                <input type="radio" form="checkout_form" class="addressid" name="address_id" value="{{$row->id}}" @if($row->is_default == 1) checked="checked" @endif>
	                <span class="checkmark"></span>
	            <div class="contents">
	                <div class="checkout_address_action">
						<h4 class="name mb-0">{{$row->address_type}}</h4>
						<div class="checkout_address_btns">
							<a href="#!" class="icon edit" data-id="{{$row->id}}" ><i class='bx bx-edit'></i></a>

							<a href="#!" class="icon delete delete_address_icon" data-id="{{$row->id}}" form="address_delete_form"><i class='bx bx-trash' ></i></a>
						</div>
					</div>
	                <p class="adrs">{{$row->location}}</p>
	                <!-- <span class="mob-no">+971 000 0000</span> -->
	            </div>
	            <!-- <div class="action">
	                <a href="#" class="icon"><i class='bx bx-edit'></i></a>
	                <a href="#" class="icon"><i class='bx bx-trash' ></i></a>
	            </div> -->
	        </label>
	        </div>
	    </li>
	@endforeach
@else
<!-- <p>No address found.</p> -->
<div class="text-center mt-4">
    <img src="{{asset('homepage')}}/assets/images/no_address.png" class="img-fluid mb-4" width="300" alt="">
</div>


@endif

@section("script")

<script type="text/javascript">
	$(document).ready(function(){
		$('.addressid').change();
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
	 $('body').off('click', '.edit');
       $('body').on('click', '.edit', function(e) {

           $("#exampleModalLabel").html("Update Address");
           $('#addaddressmodal').modal('show'); 
           var id = $(this).attr('data-id'); 

           $.ajax({
            url: "{{route('user.get_addresses')}}",
            type: "POST",
            data: {
                "_token": "{{ csrf_token() }}",
                'address_id': id
            },
            dataType: "json",
            success: function ( res ) { 
              var data = (res['user_address']);
              $("#location").val(data['location']);
              $("#id").val(data['id']);
              var ad = data['address_type'];
              $('#address_type option[value='+ad+']').attr('selected','selected');
              $("#address_type select").val(data['address_type']);
              $("#apartment").val(data['apartment']);
              $("#building").val(data['building']);
              $("#street").val(data['street']);
              $("#land_mark").val(data['land_mark']);
             
              $('#country_id option[value='+data['country_id']+']').attr('selected','selected');
              $('#state_id').html(res['stlist']);  
              $('#area_id').html(res['clist']);
              if(data['is_default'] == 1)
              {
               $("#is_default").attr("checked",true); 
              }
              
            }
        });
       });
	</script>
	@endSection