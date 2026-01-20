@extends('web.layouts.content') 
@section('content')

	<style type="text/css">
		.selected_parent{
			color: red !important;
		}
	</style>

	    <!-- Sidebar Page Container -->
		<section class="sidebar-page-container">
			<div class="auto-container">
				<div class="row">
					
					<div class="col-sm-12">
					<!-- Clients -->
					<section class="clients two gray categories-slider">
						<div class="auto-container wow fadeInUp" data-wow-delay="200ms">
							<!--Sponsors Carousel-->
							<div class="theme_carousel owl-theme owl-carousel" data-options='{"loop": false, "margin": 15, "autoheight":true, "lazyload":true, "nav": true, "dots": true, "autoplay": true, "autoplayTimeout": 6000, "smartSpeed": 300, "responsive":{ "0" :{ "items": "1" }, "600" :{ "items" : "2" }, "768" :{ "items" : "3" } , "992":{ "items" : "4" }, "1200":{ "items" : "5" }}}'>
								@foreach($categories as $echCategory)
								<div class="slide-item ">
									<div class="item position-relative overflow-hidden @if( isset($_GET['category']) && $_GET['category']==$echCategory->id) {{'selectedtbl'}} @endif">
										<div class="image">
											<img src="{{$echCategory->image}}" alt="">
										</div>
										<div class="lower-content">
											<h3><a href="{{route('products')}}?industry=@if(isset($_GET['industry'])){{$_GET['industry']}}@endif&category={{$echCategory->id}}">{{$echCategory->name}}</a></h3>
										</div>
										<a href="{{route('products')}}?industry=@if(isset($_GET['industry'])){{$_GET['industry']}}@endif&category={{$echCategory->id}}" class="slide-category-overlay-link"></a>
									</div>
								</div>
								@endforeach
								
							</div>
						</div>
					</section>
					<!--End Clients -->
					</div>
					
					<div class="col-xl-4 col-sm-12">
						<form action="#" id="search_form" method="">
						<aside class="sidebar">
						   <!-- Search -->
						   <div class="sidebar-widget search-box">
							   <form method="post" action="#">
							   	<input type="hidden" id="industry_id" name="industry_id" value="@if(isset($_GET['industry'])){{$_GET['industry']}}@endif">
								   <div class="form-group">
									   <input type="search" name="search-field" id="search_key" value="" placeholder="Search..." required="">
									   <button type="submit" id="searchkeybtn"><span class="icon far fa-search"></span></button>
								   </div>
							   </form>
						   </div>
						   
						   <!-- Post Widget -->
						   <div class="sidebar-widget post ">
							   <div class="sidebar-title"><h3>Categories</h3></div>
							   <div class="widget-content">
								   <ul>
								   	@foreach($categories as $echCategory)
									   <li class="current"><a href="javascript:void(0)" class="category_search @if(isset($_GET['category']) &&  $echCategory->id== $_GET['category']) {{'selected_parent'}} 
									   	@endif" catid="{{$echCategory->id}}">{{$echCategory->name}}</a></li>
									 @endforeach
									   
								   </ul>
							   </div>

							   @if($Childcategories->count() > 0 )
							   <div class="sidebar-title mt-4"><h3>Sub Categories</h3></div>
							   <div class="widget-content">
								   <ul>
								   	@foreach($Childcategories as $child)
									   <li>
										  <div class="form-check">
											<input class="form-check-input category_check" value="{{$child->id}}" type="checkbox" value="{{$child->id}}" id="defaultCheck{{$child->id}}">
											<label class="form-check-label" for="defaultCheck{{$child->id}}">
											  {{$child->name}}
											</label>
										  </div>
									   </li>
									   @endforeach
									  
								   </ul>
							   </div>
							   @endif

							    @if($allBrands->count() > 0 )
							   <div class="sidebar-title mt-4"><h3>Brands</h3></div>
							   <div class="widget-content">
								   <ul>
								   	@foreach($allBrands as $child)
									   <li>
										  <div class="form-check">
											<input class="form-check-input brandcheck" value="{{$child->id}}" type="checkbox" value="{{$child->id}}" id="defaultCheckB{{$child->id}}">
											<label class="form-check-label" for="defaultCheckB{{$child->id}}">
											  {{$child->name}}
											</label>
										  </div>
									   </li>
									   @endforeach
									  
								   </ul>
							   </div>
							   @endif

						   </div>
						   
					   </aside>
					   </form>
				   </div>
				
					<div class="col-xl-8 col-sm-12">
						<div class="inner-box">
							


		
	     <!-- Service Two -->
		 <section class="service-two products-grid-sec" style="background: #fff; padding: 0;">
			<div class="anim-icons">
				<span class="icon shape-1 wow fadeInUp" data-wow-delay="200ms" data-wow-duration="1200ms"><img src="assets/images/shape/service-shape-1.png" alt=""></span>
			</div>
			<div class="auto-container">
				   <div class="row wow fadeInUp" data-wow-delay="600ms" data-wow-duration="1200ms" id="list_filterred_product">

					   
					 
					
				   </div>
			</div>
		</section>
		<!--End Service Two -->
						</div>
					</div>
				</div>
			</div>
		</section>
		<!-- End Sidebar Page Container -->
		
@endsection
@section('script')
<script type="text/javascript">
	$(document).ready(function(){
		loadProduct(); 
	})
	function loadProduct()
	{  
		var searchkey = $('#search_key').val();
		var arr = [];
		$('.category_check:checkbox:checked').each(function () {
		    arr.push($(this).val());
		});
		var brands = [];
		$('.brandcheck:checkbox:checked').each(function () {
		    brands.push($(this).val());
		});
		$.ajax({
	        type: "POST",
	        url: '{{ route("load_product") }}',
	        data: {
	                    
	            "_token": "{{ csrf_token() }}",
	            'category_id' :$('.selected_parent').attr('catid'),
	            'searchkey':searchkey,
	            'sub_category_id': arr,
	            'industry_id':$('#industry_id').val(),
	            'brands':brands
	        },
	        dataType: 'json',
	        success: function(res) {
	        	$('#list_filterred_product').html(res.list);
	        }
       });
	}

	$('.category_search').on('click',function(){
		if($(this).hasClass('selected_parent')) {
			$(this).removeClass('selected_parent');
		} else{
			var catid = $(this).attr('catid');
			$('.category_search').removeClass('selected_parent');
			$(this).addClass('selected_parent');
			
		}
		loadProduct();
		
	});
	$('#searchkeybtn').on('click',function(e){
		
		loadProduct();
		e.preventDefault();
	})

	$('.category_check').on('click',function(){
		loadProduct();
	})
	$('.brandcheck').on('click',function(){
		loadProduct();
	})
	
</script>
@endSection