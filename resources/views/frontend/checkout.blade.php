@extends('frontend.homepage_layouts.content')

@section('content')

<style>
    .billing-details h3::before{
        display: none;
    }
</style>
<!-- Start Page Title Area -->
<div class="page-title-area">
    <div class="container">
        <div class="page-title-content">
            <h1>Checkout</h1>
            <ul>
                <li><a href="{{route('home')}}">Home</a></li>
                <li>Checkout</li>
            </ul>
        </div>
    </div>
</div>
<!-- End Page Title Area -->

<!-- Start Checkout Area -->
<div class="checkout-area ptb-100">
    <div class="container">
        <!-- <div class="user-actions">
            <span>Returning customer? <a href="profile-authentication.html">Click here to login</a></span>
        </div> -->
        <form method="POST" class="form-checkout" id="checkout_form">
	    	@csrf
    		<input type="hidden" value="{{ route('user.submit_checkout') }}" id="send_url" name="send_url">

	    </form>
            <div class="row">
                <div class="col-lg-6 col-md-12">
                    <div class="choose-address billing-details">
                        <!-- <div class="row align-items-center">
                            <div class="col-lg-9 mb-4 mb-lg-2">
                                <h3 class="mb-0">
                                    <label class="select-radio mb-0">
                                        <input type="radio" name="radio2" checked>
                                        <span class="checkmark"></span>
                                        <span>Choose from saved address</span>
                                    </label>
                                </h3>
                            </div>
                            <div class="col-lg-3 mb-4 mb-lg-2 text-end">
                                <a href="#!" class="default-btn" data-bs-toggle="modal" data-bs-target="#addaddressmodal">
                                    <span>Add New Address</span>
                                </a>
                            </div>
                        </div> -->
                        <!-- <div class="custom_heading_button">
                            <h3 class="mb-0">
                                <label class="select-radio mb-0">
                                    <input type="radio" name="radio2" checked>
                                    <span class="checkmark"></span>
                                    <span>Choose from saved address</span>
                                </label>
                            </h3>
                            <a href="#!" class="default-btn" data-bs-toggle="modal" data-bs-target="#addaddressmodal">
                                <span>Add New Address</span>
                            </a>
                        </div> -->
                        <h3>
                            <label class="select-radio mb-0">
                                <input type="radio" name="radio2" checked>
                                <span class="checkmark"></span>
                                <span>Choose shipping address</span>
                            </label>
                        </h3>
                        <div class="w-100 text-end mb-2">
                            <a href="#!" class="default-btn" data-bs-toggle="modal"  data-bs-target="#addaddressmodal" onclick="reload_map()">
                                    <span>Add New Address</span>
                            </a>
                        </div>
                        <ul class="item-wrap mb-0 pb-2">
                        	<span class="check_addresses">
                             @include('frontend.partials.address.checkout_address')   
                            </span>
                        </ul>
                    </div>
                </div>
                <div class="col-lg-6 col-md-12">
                    <div class="order-details border-0 pt-0 mt-0">
                        <!-- <h3>Your order</h3> -->
                        <h3>Billing Details</h3>
                        <div class="order-table table-responsive" style="border: 1px solid #111941;border-radius:10px; ">
                            <table class="table table-bordered checkout_table">
                                <tbody>
                                    @foreach($cart['cart_items'] as $key => $row)
                                    <tr>
                                        <td class="product-name"><a href="{{route('products_details',$row['product_details']['product_id'])}}"> {{$row->quantity}} x {{$row['product_details']['product_name']}}</a></td>
                                        <td class="product-total">
                                            <span class="subtotal-amount">{{config('global.default_currency_code')}} {{$row['product_details']['total_amount']}}</span>
                                        </td>
                                    </tr>
									@endforeach

                                    <tr>
                                        <td class="order-subtotal"><span>Subtotal</span></td>
                                        <td class="order-subtotal-price">
                                            <span class="order-subtotal-amount">{{config('global.default_currency_code')}} {{$cart['sub_total']}}</span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="order-shipping"><span>Delivery Charge</span></td>
                                        <td class="shipping-price">
                                            <span id="shipp_amount">{{config('global.default_currency_code')}} {{$cart['delivery_charge']}}</span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="order-shipping"><span>Tax</span></td>
                                        <td class="shipping-price">
                                            <span id="tax_amount">{{config('global.default_currency_code')}} {{$cart['tax_amount']}}</span>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td class="total-price" style="background: var(--secondaryColor) !important; color: #fff;"><span class="text-white h5">Grand Total</span></td>
                                        <td class="product-subtotal" style="background: var(--secondaryColor) !important; color: #fff;">
                                            <span class="subtotal-amount text-white h5" id="total_amount">{{config('global.default_currency_code')}} {{$cart['grand_total']}}</span>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                        <div class="payment-box">
                            <div class="payment-method">
                                <p>
                                    <!-- <input type="radio" id="direct-bank-transfer" name="radio-group" checked> -->
                                    <!-- <label for="direct-bank-transfer">Debit/Credit Card </label> -->
                                    
                                <label class="select-radio">
                                    <input type="radio" name="payment_type" form="checkout_form" value="2" checked>
                                    <span class="checkmark"></span>
                                    <img src="{{asset('homepage')}}/assets/images/icon/card.png" alt="" class="icon">
                                    Debit/Credit Card 
                                </label>
                                    Make your payment directly into our bank account. Please use your Order ID as the payment reference. Your order will not be shipped until the funds have cleared in our account.
                                </p>
                                <p>                                            
                                <!-- <label class="select-radio">
                                    <input type="radio" name="radio3">
                                    <span class="checkmark"></span>
                                    <img src="{{asset('homepage')}}/assets/images/icon/apple-pay.png" alt="" class="icon">
                                    Apple Pay
                                </label>
                                    Make your payment directly into our bank account. Please use your Order ID as the payment reference. Your order will not be shipped until the funds have cleared in our account.
                                </p>
                                <p>                                            
                                    <label class="select-radio">
                                        <input type="radio" name="radio3">
                                        <span class="checkmark"></span>
                                        <img src="{{asset('homepage')}}/assets/images/icon/google.png" alt="" class="icon">
                                        Google Pay
                                    </label>
                                        Make your payment directly into our bank account. Please use your Order ID as the payment reference. Your order will not be shipped until the funds have cleared in our account.
                                </p> -->
                                <!-- <p>
                                    <input type="radio" id="check-payments" name="radio-group">
                                    <label for="check-payments">Check payments</label>
                                    Please send a check to Store Name, Store Street, Store Town, Store State / County, Store Postcode.
                                </p>
                                <p>
                                    <input type="radio" id="paypal" name="radio-group">
                                    <label for="paypal">PayPal</label>
                                    <img src="{{asset('homepage')}}/assets/img/paypal.png" alt="paypal">
                                    Your personal data will be used to process your order, support your experience throughout this website, and for other purposes described in our <a href="privacy-policy.html">privacy policy</a>.
                                </p> -->
                                <!-- <p>
                                    <input type="radio" id="cash-on-delivery" name="radio-group">
                                    <label for="cash-on-delivery">Cash on delivery</label>
                                    Pay with cash upon delivery.
                                </p> -->
                            </div>
                            <button type="submit" form="checkout_form" class="default-btn"><span>Place Order</span></button>
                            <!-- <a href="{{url('success')}}" class="default-btn"><span>Place Order</span></a> -->
                        </div>
                    </div>
                </div>
            </div>
        </form>
    </div>
</div>
<!-- End Checkout Area -->
    
<!-- Modal -->
<div class="modal fade" id="addaddressmodal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered modal-lg">
    <div class="modal-content">
      <div class="modal-header">
        <h1 class="modal-title fs-5" id="exampleModalLabel">Add Address</h1>
        <button type="button" class="btn-close btn-close-modal p-0" data-bs-dismiss="modal" aria-label="Close"><i class="bx bx-x"></i></button>
      </div>
        <input type="hidden" value="checkout" id="current_route" name="latitude">
      <div class="modal-body">
        @php
            $address =  new \App\Models\UserAdress();
        @endphp
        @include('frontend.partials.address.address_form') 
      </div>
    </div>
  </div>
</div>



<div class="modal fade" id="alertmodal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-body p-4">
                <button type="button" class="btn-close btn-close-modal" data-bs-dismiss="modal" aria-label="Close"><i class='bx bx-x'></i></button>
                <h5 class="text-center mt-3"> Are you sure you want to delete?</h5>
                <div class="alert-btns">
                    <button type="submit" class="default-btn confirm_delete_button"><span>Yes, Sure</span></button>
                    <button type="button" class="default-btn red" data-bs-dismiss="modal"><span>No</span></button>
                </div>
            </div>
        </div>
    </div>
</div>
<form method="POST" class="form-address_delete" id="address_delete_form">
    @csrf
    <input type="hidden" value="{{route('user.delete_address')}}" id="send_url" name="send_url">
    <input type="hidden" id="address_del_id" name="id">
</form>
@endsection
@section("script")

<script type="text/javascript">
      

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
              if(data['is_default'] == 1)
              {
               $("#is_default").attr("checked",true); 
              }
              
            }
        });
       });

        function reload_map(){

      $("#address_form")[0].reset();
      var latitude = 25.204819;
      var longitude = 55.270931;
      $("#id").val('');

      $("#exampleModalLabel").html("Add New Address");
      $("#is_default").attr("checked",false); 
      $('#address_type option[value=Home]').attr('selected','selected');

      $("#latitude").val(parseFloat(latitude));
      $("#longitude").val(parseFloat(longitude));

      initMap();
      initAutocomplete();

  }


</script>

@endsection