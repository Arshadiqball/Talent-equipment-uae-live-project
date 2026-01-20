@extends('web.layouts.content') 
@section('content')
<link href="{{asset('web_assets')}}/assets/css/jssocials.css" rel="stylesheet">
<link href="{{asset('web_assets')}}/assets/css/jssocials-theme-flat.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/rateYo/2.3.2/jquery.rateyo.min.css">
<?php //print_r($product); die(); ?>
	 <!-- Sidebar Page Container -->
	<section class="sidebar-page-container product-details">
		<div class="auto-container">
			<div class="row">
				<div class="col-xl-6 col-sm-12">
					<div class="inner-box image-inner-box">
						<div class="image">
							<!-- <img src="https://i0.wp.com/sawgrafter.com/wp-content/uploads/2018/05/GreatNeck-N2610-26-Inch-10-TPI-Cross-Cut-Hand-Saw.jpg?fit=1500%2C1500&ssl=1" alt=""> -->
							<!-- Theme Carousel -->
            					<div class="theme_carousel owl-theme owl-carousel" data-options='{"loop": true, "margin": 0, "autoheight":true, "lazyload":true, "nav": true, "dots": true, "autoplay": true, "autoplayTimeout": 6000, "smartSpeed": 300, "responsive":{ "0" :{ "items": "1" }, "600" :{ "items" : "1" }, "768" :{ "items" : "1" } , "992":{ "items" : "1" }, "1200":{ "items" : "1" }}}'>
            						@foreach($product['product_images'] as $ech)
									<div class="item">
										<div class="image"><img src="{{$ech}}" alt=""></div>
									</div>
									@endforeach
                              		
                               
                                </div>
						</div>
					</div>
				</div>
				<div class="col-xl-6 col-sm-12">
					<div class="inner-box">
						<h2>{{$product['product_name']}} </h2>
						<ul class="post-meta">
							<li><a href="#scrolltoreviews" class="text-black"><div id="rateYoStat"></div><span>4.0</span> Reviews and Ratings</a></li>
							<li>SKU No: {{$product['sku']}}</li>
						</ul>
						<h3 class="price">{{displayAmount($product['sale_price'])}}</h3>
						<p>{{$product['product_desc']}}</p>
						<div class="actcion-area">
							<div class="d-flex">
								<div class="qty-wrap mr-3">
									<button class="min"><i class="fas fa-minus"></i></button>
									<input type="text" form="add_to_cart_form" class="qty-input" name="qty" id="name" value="1" required="">
									<button class="add"><i class="fas fa-plus"></i></button>
								</div>
								<!--<button class="theme-btn btn-style-one cart-btn" form="add_to_cart_form"><span class="btn-title"><i class="fas fa-shopping-cart mr-2"></i> Add to Cart</span></button>-->
							</div>
							<!-- <button class="theme-btn btn-style-one secondery-btn mt-3 mr-3"><span class="btn-title"><i class="far fa-envelope mr-2"></i> Enquire This Product</span></button> -->
							<div class="d-flex gap-2">
							    <button class="theme-btn btn-style-one cart-btn mt-3 ml-0" form="add_to_cart_form"><span class="btn-title"><i class="fas fa-shopping-cart mr-2"></i> Add to Cart</span></button>
    							<button class="theme-btn btn-style-one outline-btn mt-3 add-to-wishlist ml-2" product_id="{{$product['product_id']}}" attributeid="{{$product['product_variant_id']}}" onclick="addToFav({{$product['product_id']}})"  >
    								<span class="btn-title wishlistbtn" >
    									@if($product['is_liked'] ==1)
    									<i class="fas fa-heart mr-2"></i> Remove from wishlist
    									@else
    									<i class="far fa-heart mr-2"></i> Add to wishlist @endif
    								</span>
    							</button>
							</div>
						</div>
						<br>
						<div>Share This:</div>
    					<div id="share"></div>

    					<form method="POST" class="form-cart" id="add_to_cart_form">
				    @csrf
				        <input type="hidden" value="{{ $product['product_id'] }}" id="product_id" name="product_id">
				        <input type="hidden" value="{{ route('add_to_cart') }}" id="send_url" name="send_url">
				        <input type="hidden" value="{{ $product['product_variant_id'] }}" id="product_variant_id" name="product_variant_id">
				    </form>
					</div>
			   </div>
			   <div class="col-xl-12 col-sm-12">
			   			<?php echo $product['product_full_descr'] ?>
						
					
				</div>
				
				<div class="col-xl-12 col-sm-12 mt-3" id="scrolltoreviews">
			   	    <h5 class="mb-4 font-weight-bold">CUSTOMER REVIEWS</h5>
					
					<div class="row">
					    <div class="col-lg-12 mb-4">
					        <div class="card review_box h-100">
					            <div class="card-body">
					                <div class="row align-items-center">
					                    <div class="col-lg-7 mb-2">
    					                    <div style="display:flex; align-items:center; gap: 10px">
    					                        <h4 class="mb-0">Sienna</h4>
        					                    <span>|</span>
        					                    <div id="customerrate1" data-rateyo-rating="3.0" data-rateyo-read-only="true" data-starrating2="0.0" class="p-0"></div>
    					                    </div>
    					                </div>
    					                <div class="col-lg-5 mb-2 text-left text-lg-right">
    					                    <p class="mb-0" style="font-size: 14px"><em>Posted Date: 26-09-2023</em></p>
    					                </div>
					                </div>
					                <p class="mb-0 font-italic">Lorem ipsum dolor sit amet, consectetur adipisicing elit. Delectus, suscipit exercitationem accusantium obcaecati quos voluptate nesciunt facilis itaque modi commodi dignissimos sequi repudiandae minus ab deleniti totam officia id incidunt?</p>
					            </div>
					        </div>
					    </div>
					    <div class="col-lg-12 mb-4">
					        <div class="card review_box h-100">
					            <div class="card-body">
					                <div class="row align-items-center">
					                    <div class="col-lg-7 mb-2">
    					                    <div style="display:flex; align-items:center; gap: 10px">
    					                        <h4 class="mb-0">Sienna</h4>
        					                    <span>|</span>
        					                    <div id="customerrate2" data-rateyo-rating="3.0" data-rateyo-read-only="true" data-starrating2="0.0" class="p-0"></div>
    					                    </div>
    					                </div>
    					                <div class="col-lg-5 mb-2 text-left text-lg-right">
    					                    <p class="mb-0" style="font-size: 14px"><em>Posted Date: 26-09-2023</em></p>
    					                </div>
					                </div>
					                <p class="mb-0 font-italic">Lorem ipsum dolor sit amet, consectetur adipisicing elit. Delectus, suscipit exercitationem accusantium obcaecati quos voluptate nesciunt facilis itaque modi commodi dignissimos sequi repudiandae minus ab deleniti totam officia id incidunt?</p>
					            </div>
					        </div>
					    </div>
					    <div class="col-lg-12 mb-4">
					        <div class="card review_box h-100">
					            <div class="card-body">
					                <div class="row align-items-center">
					                    <div class="col-lg-7 mb-2">
    					                    <div style="display:flex; align-items:center; gap: 10px">
    					                        <h4 class="mb-0">Sienna</h4>
        					                    <span>|</span>
        					                    <div id="customerrate3" data-rateyo-rating="3.0" data-rateyo-read-only="true" data-starrating2="0.0" class="p-0"></div>
    					                    </div>
    					                </div>
    					                <div class="col-lg-5 mb-2 text-left text-lg-right">
    					                    <p class="mb-0" style="font-size: 14px"><em>Posted Date: 26-09-2023</em></p>
    					                </div>
					                </div>
					                <p class="mb-0 font-italic">Lorem ipsum dolor sit amet, consectetur adipisicing elit. Delectus, suscipit exercitationem accusantium obcaecati quos voluptate nesciunt facilis itaque modi commodi dignissimos sequi repudiandae minus ab deleniti totam officia id incidunt?</p>
					            </div>
					        </div>
					    </div>
					    <div class="col-lg-12 mb-4">
					        <div class="card review_box h-100">
					            <div class="card-body">
					                <div class="row align-items-center">
					                    <div class="col-lg-7 mb-2">
    					                    <div style="display:flex; align-items:center; gap: 10px">
    					                        <h4 class="mb-0">Sienna</h4>
        					                    <span>|</span>
        					                    <div id="customerrate4" data-rateyo-rating="3.0" data-rateyo-read-only="true" data-starrating2="0.0" class="p-0"></div>
    					                    </div>
    					                </div>
    					                <div class="col-lg-5 mb-2 text-left text-lg-right">
    					                    <p class="mb-0" style="font-size: 14px"><em>Posted Date: 26-09-2023</em></p>
    					                </div>
					                </div>
					                <p class="mb-0 font-italic">Lorem ipsum dolor sit amet, consectetur adipisicing elit. Delectus, suscipit exercitationem accusantium obcaecati quos voluptate nesciunt facilis itaque modi commodi dignissimos sequi repudiandae minus ab deleniti totam officia id incidunt?</p>
					            </div>
					        </div>
					    </div>
					</div>
					
				</div>
				
				<div class="col-xl-12 col-sm-12 mt-3">
				    <h5 class="mb-4 font-weight-bold">WRITE REVIEW</h5>
				    <form class="review-form">
				        <h4 class="d-flex align-items-center mb-4">Rating <div style="margin-left: 5px" id="productdetailrate"></div></h4>
				        <div class="row">
				            <div class="col-md-6 mb-3">
                                <label for="name">Name</label>
                                <input type="text" class="" id="name" placeholder="Enter Your name" required="">
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="email">Email</label>
                                <input type="text" class="" id="email" placeholder="Email" required="">
                            </div>
                            <div class="col-md-12 mb-3">
                                <label for="review">Review Title</label>
                                <input type="text" class="" id="review" placeholder="Enter your Review Subjects" required="">
                            </div>
                            <div class="col-md-12 mb-3">
                                <label for="review">Review Title</label>
                                <textarea class="" placeholder="Wrire Your Testimonial Here" id="exampleFormControlTextarea1" rows="6"></textarea>
                            </div>
                            <div class="col-md-12">
                                <button class="theme-btn btn-style-one" type="submit"><span class="btn-title">Submit Your Review</span></button>
                            </div>
				        </div>
				    </form>
				</div>
			</div>
		</div>
	

	</section>
    <!-- End Sidebar Page Container -->
@endsection
@section('script')
<script src="{{asset('web_assets')}}/assets/js/jssocials.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/rateYo/2.3.2/jquery.rateyo.min.js"></script>
<script type="text/javascript">
	$('.add').on('click',function(){
		var vl = $('.qty-input').val();
		vl++;
		$('.qty-input').val(vl);
	});
	$('.min').on('click',function(){
		var vl = $('.qty-input').val();
		vl--;
		if(vl>0) {
			$('.qty-input').val(vl);
		}
		
	});
	$("#share").jsSocials({
		showLabel: false,
		showCount: false,
		shares: ["email", "twitter", "facebook", "googleplus", "linkedin", "pinterest", "stumbleupon", "whatsapp"]
	});
$(function () {
 
  $("#productdetailrate").rateYo({
    // rating: 3.6,
    starWidth: "24px",
    spacing: "5px",
    ratedFill: "#EC4760",
    'starSvg':`<svg version="1.1"
                    xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:a="http://ns.adobe.com/AdobeSVGViewerExtensions/3.0/"
                    x="0px" y="0px" width="528.1px" height="512.1px" viewBox="0 0 528.1 512.1" style="enable-background:new 0 0 528.1 512.1;"
                    xml:space="preserve">
                    <path d="M292.8,18C287.5,7,276.3,0,264,0s-23.4,7-28.8,18l-64.3,132.3L27.3,171.5c-12,1.8-22,10.2-25.7,21.7s-0.7,24.2,7.9,32.7
                    L113.7,329L89.1,474.7c-2,12,3,24.2,12.9,31.3s23,8,33.8,2.3l128.3-68.5l128.3,68.5c10.8,5.7,23.9,4.9,33.8-2.3s14.9-19.3,12.9-31.3
                    L414.4,329l104.2-103.1c8.6-8.5,11.7-21.2,7.9-32.7s-13.7-19.9-25.7-21.7l-143.7-21.2L292.8,18z"/>
                    </svg>`,
  });
 
});


$("#customerrate1").rateYo({
 rating: 3.6,
    starWidth: "14px",
    spacing: "5px",
    readOnly:true,
    ratedFill: "#EC4760",
    'starSvg':`<svg version="1.1"
                    xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:a="http://ns.adobe.com/AdobeSVGViewerExtensions/3.0/"
                    x="0px" y="0px" width="528.1px" height="512.1px" viewBox="0 0 528.1 512.1" style="enable-background:new 0 0 528.1 512.1;"
                    xml:space="preserve">
                    <path d="M292.8,18C287.5,7,276.3,0,264,0s-23.4,7-28.8,18l-64.3,132.3L27.3,171.5c-12,1.8-22,10.2-25.7,21.7s-0.7,24.2,7.9,32.7
                    L113.7,329L89.1,474.7c-2,12,3,24.2,12.9,31.3s23,8,33.8,2.3l128.3-68.5l128.3,68.5c10.8,5.7,23.9,4.9,33.8-2.3s14.9-19.3,12.9-31.3
                    L414.4,329l104.2-103.1c8.6-8.5,11.7-21.2,7.9-32.7s-13.7-19.9-25.7-21.7l-143.7-21.2L292.8,18z"/>
                    </svg>`,
});
$("#customerrate2").rateYo({
 rating: 3.6,
    starWidth: "14px",
    spacing: "5px",
    readOnly:true,
    ratedFill: "#EC4760",
    'starSvg':`<svg version="1.1"
                    xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:a="http://ns.adobe.com/AdobeSVGViewerExtensions/3.0/"
                    x="0px" y="0px" width="528.1px" height="512.1px" viewBox="0 0 528.1 512.1" style="enable-background:new 0 0 528.1 512.1;"
                    xml:space="preserve">
                    <path d="M292.8,18C287.5,7,276.3,0,264,0s-23.4,7-28.8,18l-64.3,132.3L27.3,171.5c-12,1.8-22,10.2-25.7,21.7s-0.7,24.2,7.9,32.7
                    L113.7,329L89.1,474.7c-2,12,3,24.2,12.9,31.3s23,8,33.8,2.3l128.3-68.5l128.3,68.5c10.8,5.7,23.9,4.9,33.8-2.3s14.9-19.3,12.9-31.3
                    L414.4,329l104.2-103.1c8.6-8.5,11.7-21.2,7.9-32.7s-13.7-19.9-25.7-21.7l-143.7-21.2L292.8,18z"/>
                    </svg>`,
});
$("#customerrate3").rateYo({
 rating: 3.6,
    starWidth: "14px",
    spacing: "5px",
    readOnly:true,
    ratedFill: "#EC4760",
    'starSvg':`<svg version="1.1"
                    xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:a="http://ns.adobe.com/AdobeSVGViewerExtensions/3.0/"
                    x="0px" y="0px" width="528.1px" height="512.1px" viewBox="0 0 528.1 512.1" style="enable-background:new 0 0 528.1 512.1;"
                    xml:space="preserve">
                    <path d="M292.8,18C287.5,7,276.3,0,264,0s-23.4,7-28.8,18l-64.3,132.3L27.3,171.5c-12,1.8-22,10.2-25.7,21.7s-0.7,24.2,7.9,32.7
                    L113.7,329L89.1,474.7c-2,12,3,24.2,12.9,31.3s23,8,33.8,2.3l128.3-68.5l128.3,68.5c10.8,5.7,23.9,4.9,33.8-2.3s14.9-19.3,12.9-31.3
                    L414.4,329l104.2-103.1c8.6-8.5,11.7-21.2,7.9-32.7s-13.7-19.9-25.7-21.7l-143.7-21.2L292.8,18z"/>
                    </svg>`,
});
$("#customerrate4").rateYo({
 rating: 3.6,
    starWidth: "14px",
    spacing: "5px",
    readOnly:true,
    ratedFill: "#EC4760",
    'starSvg':`<svg version="1.1"
                    xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:a="http://ns.adobe.com/AdobeSVGViewerExtensions/3.0/"
                    x="0px" y="0px" width="528.1px" height="512.1px" viewBox="0 0 528.1 512.1" style="enable-background:new 0 0 528.1 512.1;"
                    xml:space="preserve">
                    <path d="M292.8,18C287.5,7,276.3,0,264,0s-23.4,7-28.8,18l-64.3,132.3L27.3,171.5c-12,1.8-22,10.2-25.7,21.7s-0.7,24.2,7.9,32.7
                    L113.7,329L89.1,474.7c-2,12,3,24.2,12.9,31.3s23,8,33.8,2.3l128.3-68.5l128.3,68.5c10.8,5.7,23.9,4.9,33.8-2.3s14.9-19.3,12.9-31.3
                    L414.4,329l104.2-103.1c8.6-8.5,11.7-21.2,7.9-32.7s-13.7-19.9-25.7-21.7l-143.7-21.2L292.8,18z"/>
                    </svg>`,
});

(function($,document){
  $("a[href^='#']").click(function(){
    var url = $(this).attr('href');
    $('html,body').animate({scrollTop: $(url).offset().top - 120});
  });
})(jQuery);
</script>
@endSection
