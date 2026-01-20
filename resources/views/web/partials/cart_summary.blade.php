 <div class="sidebar-widget post">
   <div class="sidebar-title"><h3>Price Details</h3></div>
   <div class="widget-content">
	   <ul>
		   <li class="d-flex justify-content-between">Sub total <span>{{displayAmount($cart['cart_total'])}}</span></li>
		   <li class="d-flex justify-content-between">Tax <span>{{displayAmount($cart['tax_amount'])}}</span></li>
		   <!-- <li class="d-flex justify-content-between">Delivery Charge <span>{{displayAmount($cart['delivery_charge'])}}</span></li> -->
		   <!-- <li class="d-flex justify-content-between">Offer <span>{{displayAmount($cart['discount'])}}</span></li> -->
		   <li class="d-flex justify-content-between">Grand total <span class="bold">{{displayAmount($cart['grand_total'])}}</span></li>
	   </ul>
   </div>
   <a href="{{route('user.checkout')}}" class="theme-btn btn-style-one checkout-btn mt-3"><span class="btn-title">Place Order</span></a>
</div>