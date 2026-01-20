<div class="col-xl-4  col-lg-3 col-6 mb-3">
   <div class="item position-relative overflow-hidden">
	<div class="image">
		<img src="{{getMainImage($product->image,true)}}" alt="">
		<a href="javascript:void(0)" class="add-wish add-to-wishlist" product_id="{{$product->id}}" attributeid="{{$product->product_variant_id}}">
			
			@if($product->is_liked ==1) 
			<i class="fas fa-heart listpro"></i>
			@else 
			<i class="far fa-heart listpro"></i>
			@endif
			
		</a>
	</div>
	
	   <div class="lower-content">
		   <h3><a href="{{route('product_details',['slug'=>$product->slug])}}">{{$product->product_name}}</a></h3>
		  <div class="rate-inf"><div class="rateYoStat pl-0" data-rateyo-rating="{{$product->rating}}"></div>{{$product->rating}}</div> 
		   <p class="price">{{displayAmount($product->sale_price)}}</p>
		 
	   </div>
   </div>
   <a href="{{route('product_details',['slug'=>$product->slug])}}" class="product-overlay-link"></a>
</div>
