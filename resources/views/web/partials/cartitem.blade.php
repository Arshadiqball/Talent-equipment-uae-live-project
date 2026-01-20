@if($cart['cart_items']->count() > 0 )
	@foreach($cart['cart_items'] as $eachitem)
		<div class="col-lg-12 col-sm-12">
			<div class="item">
				<div class="image">
					<img src="{{$eachitem['product_details']['product_image']}}" alt="">
				</div>
				
				<div class="lower-content">
					<h3><a href="">{{$eachitem['product_details']['product_name']}}</a></h3>
					<div class="rate-inf"><div class="rateYoStat pl-0" data-rateyo-rating="3.5"></div>3.5</div> 
					<div class="d-flex justify-content-between">
						<p class="price">{{displayAmount($eachitem['product_details']['sale_price'])}}</p>
						<div class="qty-wrap mr-3">
							<button class="del-btn mr-2 remove deletecart" data-cart_id="{{$eachitem->id}}">Delete</button>
							<button class="min updatecart" data-type="deduct" data-cart_id="{{$eachitem->id}}" data-max="{{$eachitem['product_details']['stock_quantity']}}"><i class="fas fa-minus"></i></button>
							<input type="text" class="qty-input"  id="name" form="add_to_cart_form" name="quantity" value="{{$eachitem['quantity']}}" required="" max="{{$eachitem['product_details']['stock_quantity']}}">
							<button class="add updatecart" data-type="add" data-cart_id="{{$eachitem->id}}" data-max="{{$eachitem['product_details']['stock_quantity']}}"><i class="fas fa-plus"></i></button>
						</div>
					</div>
				</div>
			</div>
		</div>
	@endforeach
@endif
	