@extends('web.layouts.content') 
@section('content')

		<!-- Banner Section -->
		<section class="banner-section">
			<div class="banner-carousel theme_carousel owl-theme owl-carousel"
				data-options='{"loop": true, "margin": 0, "autoheight":true, "lazyload":true, "nav": true, "dots": true, "autoplay": true, "autoplayTimeout": 6000, "smartSpeed": 1000, "responsive":{ "0" :{ "items": "1" }, "768" :{ "items" : "1" } , "1000":{ "items" : "1" }}}'>
				<!-- Slide Item -->
				@foreach($banners as $eachbannr)
				<div class="slide-item">
					<div class="anim-icons">
						<span class="icon shape-1"><img src="{{asset('web_assets')}}/assets/images/shape/slider-1-shape-1.png" alt=""></span>
						<span class="icon shape-2"><img src="{{asset('web_assets')}}/{{asset('web_assets')}}/assets/images/shape/slider-1-shape-2.png" alt=""></span>
						<span class="icon shape-3"><img src="{{asset('web_assets')}}/assets/images/shape/slider-1-shape-3.png" alt=""></span>
					</div>
					<div class="image-layer lazy-image"
						data-bg="url({{$eachbannr->banner_image}})"></div>

					<div class="auto-container">
						<div class="content-box">
							<h3>Welcome To Talent Equipment Oil & Natural Gas</h3>
							<h1>leading supplier of
								<br> <span>laboratory products</span>
							</h1>
							<!-- <div class="text">Lolore magna aliquyam erat, sed diam voluptua. At vero eos et accusam et
								justo <br> duo dolores et ea rebum. Stet clita kasd gubergren, no sea takimata sanctus
								est <br> Lorem ipsum dolor sit amet.</div> -->
							<div class="btn-box"><a href="{{route('products')}}" class="theme-btn btn-style-one"><span
										class="btn-title">View Our Products</span></a>
								<!-- <a href="#" class="theme-btn btn-style-two"><span class="btn-title">Touch with
										Us</span></a> -->
							</div>
						</div>
					</div>
				</div>
				@endforeach

				<!-- Slide Item -->
			<!-- 	<div class="slide-item">
					<div class="anim-icons">
						<span class="icon shape-1"><img src="{{asset('web_assets')}}/assets/images/shape/slider-1-shape-1.png" alt=""></span>
						<span class="icon shape-2"><img src="{{asset('web_assets')}}/assets/images/shape/slider-1-shape-2.png" alt=""></span>
						<span class="icon shape-3"><img src="{{asset('web_assets')}}/assets/images/shape/slider-1-shape-3.png" alt=""></span>
					</div>
					<div class="image-layer lazy-image"
						data-bg="url('assets/images/20200702-Green-ports-reports-1000x500pxl_tcm8-179370.jpg')"></div>

					<div class="auto-container">
						<div class="content-box">
							<h3>Welcome To Talent Equipment Oil & Natural Gas</h3>
							<h1>leading supplier of
								<br> <span>Oil and natural gas products</span>
							</h1>
							
							<div class="btn-box"><a href="products.html" class="theme-btn btn-style-one"><span
										class="btn-title">View Our Products</span></a>
								
							</div>
						</div>
					</div>
				</div>-->

				<!-- Slide Item -->
				<!-- <div class="slide-item">
				<div class="anim-icons">
					<span class="icon shape-1"><img src="{{asset('web_assets')}}/assets/images/shape/slider-1-shape-1.png" alt=""></span>
					<span class="icon shape-2"><img src="{{asset('web_assets')}}/assets/images/shape/slider-1-shape-2.png" alt=""></span>
					<span class="icon shape-3"><img src="{{asset('web_assets')}}/assets/images/shape/slider-1-shape-3.png" alt=""></span>
				</div>
				<div class="image-layer lazy-image" data-bg="url('assets/images/mr/8.jpg')"></div>

				<div class="auto-container">
					<div class="content-box">
                        <h3>Welcome To Busifix Consulting--</h3>
						<h1>Ask More FAQs <br> <span>Get Solution Fast</span></h1>
						<div class="text">Lolore magna aliquyam erat, sed diam voluptua. At vero eos et accusam et justo <br> duo dolores et ea rebum. Stet clita kasd gubergren, no sea takimata sanctus est <br> Lorem ipsum dolor sit amet.</div>
						<div class="btn-box"><a href="#" class="theme-btn btn-style-one"><span class="btn-title">Get Your Soloution</span></a><a href="#" class="theme-btn btn-style-two"><span class="btn-title">Fastest Services</span></a></div>
					</div>
				</div>
			</div> -->

			</div>
		</section>
		<!--End Banner Section -->


		<!-- Service -->
		<section class="service">
			<div class="anim-icons">
				<span class="icon shape-1 wow fadeInLeft" data-wow-delay="200ms" data-wow-duration="1200ms"><img
						src="{{asset('web_assets')}}/assets/images/shape/service-shape-1.png" alt=""></span>
				<span class="icon shape-2 wow fadeInRight" data-wow-delay="200ms" data-wow-duration="1200ms"><img
						src="{{asset('web_assets')}}/assets/images/shape/service-shape-2.png" alt=""></span>
			</div>
			<div class="auto-container">
				<div class="row">
					<!-- <div class="col-xl-6  col-lg-6 col-sm-12" data-wow-delay="200ms" data-wow-duration="1200ms">
						<div class="item">
							<div class="image"><img src="{{asset('web_assets')}}/assets/images/service/h1-service-4.jpg" alt=""></div>
							<div class="lower-content">
								<h3>Company</h3>
								<h2><a href="#">Our Mission</a></h2>
								<p>What do you think? Start a online or <br> offline business. Yes, we help you. Ready
									<br> for goals just see our servies a few click.</p>
								<div class="btn-box"><a href="#" class="theme-btn btn-style-one"><span
											class="btn-title">Busifix Services</span></a></div>
							</div>
						</div>
					</div> -->
					<!-- <div class="col-xl-4  col-lg-6 col-sm-12" data-wow-delay="400ms" data-wow-duration="1200ms">
						<div class="item">
							<div class="image"><img src="{{asset('web_assets')}}/assets/images/service/h1-service-5.jpg" alt=""></div>
							<div class="lower-content">
								<h3>Better Mind Config</h3>
								<h2><a href="#">Our Confugrations</a></h2>
								<p>What do you think? Start a online or <br> offline business. Yes, we help you. Ready
									<br> for goals just see our servies a few click.</p>
								<div class="btn-box"><a href="#" class="theme-btn btn-style-one"><span
											class="btn-title">Busifix Services</span></a></div>
							</div>
						</div>
					</div> -->
					<div class="col-xl-12 col-sm-12" data-wow-delay="600ms" data-wow-duration="1200ms">
						<div class="item">
							<div class="image"><img src="{{asset('web_assets')}}/assets/images/employee_training_is_important.png" alt=""></div>
							<div class="lower-content">
								<h3>Company</h3>
								<h2><a href="#">{{$vissioncontent->title_en}}</a></h2>
								<p>	{!! $vissioncontent->desc_en !!}
									</p>
								
							</div>
						</div>
					</div>
				</div>
				
			</div>
		</section>
		<!--End Service -->


		<!--About us -->
		<section class="about-us">
			<div class="auto-container">
				<div class="row">
					<div class="col-xl-6 col-lg-12 col-sm-12">
						<div class="image-box"><img src="{{asset('web_assets')}}/assets/images/about/aboutus-1-1.png" alt=""></div>
					</div>
					<div class="col-xl-6 col-lg-12 col-sm-12">
						<div class="content">
							<div class="sec-title" data-wow-delay="200ms" data-wow-duration="1200ms">
								<h3>About the <span>{{config('global.site_name')}}</span></h3>
								<h2>{{config('global.site_name')}}</h2>
								<p><?php echo substr(strip_tags($aboutcontent->desc_en),0,500) ?></p>
							</div>
							
							<div class="btn-box wow fadeInUp" data-wow-delay="1000ms" data-wow-duration="1200ms"><a
									href="{{route('about_us')}}">More About Here</a></div>
						</div>
					</div>
				</div>
			</div>
		</section>
		<!--End About us -->




		<!-- Service Two -->
		<section class="service-two custom-service-section">
			<div class="anim-icons">
				<span class="icon shape-1 wow fadeInUp" data-wow-delay="200ms" data-wow-duration="1200ms"><img
						src="{{asset('web_assets')}}/assets/images/shape/service-shape-1.png" alt=""></span>
			</div>
			<div class="auto-container">

				<div class="sec-title wow fadeInUp" data-wow-delay="400ms" data-wow-duration="1200ms" style="margin-bottom: 0;">
					<h3>Checkout Our Divisions.</h3>
				</div>
				<ul class="nav nav-pills mb-3" id="pills-tab" role="tablist">
					@foreach($industries as $key=> $each_industry)
					<li class="nav-item @if($key == 0) {{'active'}}@endif" role="presentation">
					  <button class="nav-link @if($key == 0) {{'active'}}@endif" id="pills-home-tab{{$each_industry->id}}" data-toggle="pill" data-target="#pills-home{{$each_industry->id}}" type="button" role="tab" aria-controls="pills-home{{$each_industry->id}}" aria-selected="@if($key == 0) {{'true'}}@else {{'false'}}@endif">
						<img src="{{$each_industry->image}}" alt="">	
						<span class="txt">{{$each_industry->name}}</span>
					  </button>
					</li>
					@endforeach
					
				</ul>
				  <div class="tab-content" id="pills-tabContent">
				  	@foreach($industries as $key=> $each_industry)
					<div class="tab-pane fade @if($key == 0) {{'show active'}}@endif" id="pills-home{{$each_industry->id}}" role="tabpanel" aria-labelledby="pills-home-tab{{$each_industry->id}}">
						<div class="sec-title wow fadeInUp" data-wow-delay="400ms" data-wow-duration="1200ms">
							<h2>We supply products and services from <span>following manufacturers and suppliers</span></h2>
						</div>
						
						<div class="row wow fadeInUp" data-wow-delay="600ms" data-wow-duration="1200ms">
							@foreach($industryBase[$each_industry->id] as $ech)
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="{{$ech['image']}}" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="{{route('products')}}?industry={{$each_industry->id}}&category={{$ech['id']}}">{{$ech['name']}}</a></h3>
									
									</div>
								</div>
							</div>				
							@endforeach
							
							
							
							
						</div>
					</div>
					@endforeach
					<!-- <div class="tab-pane fade" id="pills-profile" role="tabpanel" aria-labelledby="pills-profile-tab">
						
						<div class="sec-title">
							<h2>We are specialized in oilfield <span>services and supplies</span></h2>
						</div>
						
						<div class="row">
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://image.made-in-china.com/202f0j00IVtRgdAEqUbf/Factory-Price-High-Durable-PP-Rope-Polypropylene-Rope.jpg" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Ropes & Hawsers, Hoses and Couplings </a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://cdn.shopify.com/s/files/1/0111/7329/8235/collections/Swivel_Hook_with_bearing_grade_80.png" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Rigging & Lashing Equipment</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://media.istockphoto.com/id/1264334837/photo/work-safety-protection-equipment-industrial-protective-gear-on-wooden-table-red-color.jpg?s=612x612&w=0&k=20&c=E68NB6JHK3XKH8kxWOqASq0iinxN2cbnfw-04UZzfYg=" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Safety Protective Cloths & Safety Equipment</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://www.marineinsight.com/wp-content/uploads/2020/12/marine-radar.png" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Nautical Equipment</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://images.meesho.com/images/products/218675455/guhlk_512.webp" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Hardware & Hand Tools and Cutting Tools </a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://images.drench.co.uk/products/pura-ivo-wall-hung-cloakroom-corner-basin.jpg?height=380&width=380&mode=crop&scale=both&quality=80" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Lavatory Equipment</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://formulacorp.com/wp-content/uploads/2014/07/private-label-cleaning-chemicals-800x549.png" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Cleaning Material & Cleaning Chemicals</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://cooks-home-center.com/wp-content/uploads/2018/07/bigstock-209334583-1024x745.jpg" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Pneumatic & Electrical Tools and Electrical Equipment</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://thediyplan.com/wp-content/uploads/2021/09/MeasuringTools.jpg" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Measuring Tools</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://constrofacilitator.com/wp-content/uploads/2021/08/Galvanization-of-Steel-Reinforcement-Bars.jpg" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Metal Sheets & Bars</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://static.businessworld.in/article/article_extra_large_image/1662712595_Qtl5ot_stainless_steel_pipes_1000x1000.jpg" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Pipes & Tubes</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://5.imimg.com/data5/SELLER/Default/2020/11/UL/CO/IH/19735826/3-4inch-ss-ro-plant-pipe-fittings-500x500.jpg" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Pipes and Tubes fitting & Screws and Nuts</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://www.jayarajpipes.com/upload/services/190621110_services.jpg" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Valves & Cocks</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://5.imimg.com/data5/GI/MV/NT/SELLER-321721/0pasting-stainless-steel-angles-to-tiles-edges-with-polyfix-super-glue-500x500.jpg" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Packing & Jointing, Provision and Bonds</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://www.miterindustrial.co.uk/wp-content/uploads/2019/08/welding_equipment_image_1-1024x682.jpg" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Welding Equipment</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://i0.wp.com/theconstructor.org/wp-content/uploads/2018/03/buildings-thermal-insulation.jpg?fit=634%2C454&ssl=1" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Insulating Materials</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://5.imimg.com/data5/XW/UB/MY-2355668/silent-diesel-generator-spare-parts-1000x1000.jpg" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Heavy machines & Engines, Generators and Spare Parts </a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://www.in-excess.com/cdn/shop/products/6N6A2411_ded17806-308a-4924-a6a4-2064496753d0_1024x.jpg?v=1660121486" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Painting Equipment, Brushers and Mats</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://img.freepik.com/premium-photo/equipment-science-experiments-oil-pouring-scientist-with-test-tube-yellow-making-research-laboratory_11304-1187.jpg?w=2000" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Chemicals & Laboratories equipment and Kits</a></h3>
									</div>
								</div>
							</div>
							<div class="col-xl-3  col-lg-4 col-md-6 col-sm-12 mb-3">
								<div class="item">
									<div class="image">
										<img src="https://steantycip.com/wp-content/uploads/2021/01/digitalisation-secteur-maritime.jpg" alt="">
										<span class="far fa-star"></span>
									</div>
									<div class="lower-content">
										<h3><a href="products.html">Advanced Technologies and systems for ports</a></h3>
									</div>
								</div>
							</div>
						</div>
					</div> -->
				  </div>
			</div>
		</section>
		<!--End Service Two -->


		<!-- Service Facilites -->
		<section class="service-facilites" style="display: none;">
			<div class="auto-container">
				<div class="sec-title center wow fadeInUp" data-wow-delay="200ms" data-wow-duration="1200ms">
					<h3>History of <span>Consultation</span></h3>
					<h2>Our Business <span>Consultation</span> Factory.</h2>
					<p>Our business is done according to the culture of different places in each country. <br> They are
						consulted dolore magna aliquyam erat, sed diam voluptua. At vero eos et accusam et justo duo
						dolores <br> et ea rebum. Stet clita kasd gubergren, no sea takimata sanctus est Lorem ipsum
						dolor sit am</p>
				</div>
				<div class="row">
					<div class="col-xl-4  col-lg-6 col-sm-12 wow " data-wow-delay="200ms" data-wow-duration="1200ms">
						<div class="item">
							<div class="icon">
								<span class="flaticon-pricing"></span>
							</div>
							<h2><a href="#">Ropes & Hawsers, Hoses and Couplings </a></h2>
							<p>Our business is done according to the culture of different places in each country. They
								are consulted dolo</p>
						</div>
					</div>
					<div class="col-xl-4  col-lg-6 col-sm-12 wow " data-wow-delay="300ms" data-wow-duration="1200ms">
						<div class="item">
							<div class="icon">
								<span class="flaticon-award"></span>
							</div>
							<h2><a href="#">Rigging & Lashing Equipment</a></h2>
							<p>Our business is done according to the culture of different places in each country. They
								are consulted dolo</p>
						</div>
					</div>
					<div class="col-xl-4  col-lg-6 col-sm-12 wow " data-wow-delay="400ms" data-wow-duration="1200ms">
						<div class="item">
							<div class="icon">
								<span class="flaticon-global"></span>
							</div>
							<h2><a href="#">Safety Protective Cloths & Safety Equipment</a></h2>
							<p>Our business is done according to the culture of different places in each country. They
								are consulted dolo</p>
						</div>
					</div>
					<div class="col-xl-4  col-lg-6 col-sm-12 wow " data-wow-delay="500ms" data-wow-duration="1200ms">
						<div class="item">
							<div class="icon">
								<span class="flaticon-advantage"></span>
							</div>
							<h2><a href="#">Nautical Equipment</a></h2>
							<p>Our business is done according to the culture of different places in each country. They
								are consulted dolo</p>
						</div>
					</div>
					<div class="col-xl-4  col-lg-6 col-sm-12 wow " data-wow-delay="600ms" data-wow-duration="1200ms">
						<div class="item">
							<div class="icon">
								<span class="flaticon-productivity"></span>
							</div>
							<h2><a href="#">Hardware & Hand Tools and Cutting Tools </a></h2>
							<p>Our business is done according to the culture of different places in each country. They
								are consulted dolo</p>
						</div>
					</div>
					<div class="col-xl-4  col-lg-6 col-sm-12 wow " data-wow-delay="700ms" data-wow-duration="1200ms">
						<div class="item">
							<div class="icon">
								<span class="flaticon-customer-support"></span>
							</div>
							<h2><a href="#">Lavatory Equipment</a></h2>
							<p>Our business is done according to the culture of different places in each country. They
								are consulted dolo</p>
						</div>
					</div>
					<div class="col-xl-12 wow " data-wow-delay="700ms" data-wow-duration="1200ms">
						<div class="btn-box">
							<a href="#" class="theme-btn btn-style-one">
								<span class="btn-title">See All Services</span>
							</a>
						</div>
					</div>
				</div>
			</div>
		</section>
		<!--End Service Facilites -->


		<!-- Faqs Testimonials -->
		<section class="faqs-testimonials" style="display: none;">
			<div class="anim-icons">
				<span class="icon shape-1 wow fadeInUp animated" data-wow-delay="200ms" data-wow-duration="1200ms"
					style="visibility: visible; animation-duration: 1200ms; animation-delay: 200ms; animation-name: fadeInUp;"><img
						src="{{asset('web_assets')}}/assets/images/shape/faqs-testimonials.png" alt=""></span>
			</div>
			<div class="auto-container">
				<div class="sec-title" data-wow-delay="200ms" data-wow-duration="1200ms">
					<h3><span>Quick Know</span></h3>
					<h2>Before Work With Us. What We Provided.</h2>
					<p>Lmet, consetetur sadipscing elitr, sed diam nonumy eirmod tempor invidunt ut labore et dolore
						magna aliquyam erat, sed diam voluptua. At vero eos et <br> accusam et justo duo dolores et ea
						rebum. Stet clita kasd gubergren, no sea takimata sanctus est Lorem ipsum dolor sit amet.</p>
				</div>
				<div class="row" data-wow-delay="600ms" data-wow-duration="1200ms">
					<div class="col-xl-6 col-lg-12 col-sm-12">
						<ul class="accordion-box mb-30">
							<!--Accordion Block-->
							<li class="accordion block">
								<div class="acc-btn active">Insurance consulting planning with responsiable fact<div
										class="icon-outer"><span class="icon icon_plus fas fa-angle-right"></span> <span
											class="icon icon_minus fas fa-angle-down"></span></div>
								</div>
								<div class="acc-content current">
									<div class="content">
										<div class="text">A strong idea change the best level est Lorem ipsum dolor sit
											ametarcu id, ultricies ante. Duis vel massa eleifend, porta est non, feugiat
											metus. Cras ante massa, tincidunt nec lobortis quis, dignissim vitae sem
										</div>
									</div>
								</div>
							</li>

							<!--Accordion Block-->
							<li class="accordion block">
								<div class="acc-btn">Insurance consulting planning with responsiable fact<div
										class="icon-outer"><span class="icon icon_plus fas fa-angle-right"></span> <span
											class="icon icon_minus fas fa-angle-down"></span></div>
								</div>
								<div class="acc-content">
									<div class="content">
										<div class="text">A strong idea change the best level est Lorem ipsum dolor sit
											ametarcu id, ultricies ante. Duis vel massa eleifend, porta est non, feugiat
											metus. Cras ante massa, tincidunt nec lobortis quis, dignissim vitae sem
										</div>
									</div>
								</div>
							</li>

							<!--Accordion Block-->
							<li class="accordion block">
								<div class="acc-btn">Insurance consulting planning with responsiable fact<div
										class="icon-outer"><span class="icon icon_plus fas fa-angle-right"></span> <span
											class="icon icon_minus fas fa-angle-down"></span></div>
								</div>
								<div class="acc-content">
									<div class="content">
										<div class="text">A strong idea change the best level est Lorem ipsum dolor sit
											ametarcu id, ultricies ante. Duis vel massa eleifend, porta est non, feugiat
											metus. Cras ante massa, tincidunt nec lobortis quis, dignissim vitae sem
										</div>
									</div>
								</div>
							</li>
						</ul>
						<div class="btn-box">
							<a href="#" class="theme-btn btn-style-one">
								<span class="btn-title">Busifix Config</span>
							</a>
						</div>
					</div>
					<div class="col-xl-6 col-lg-12 col-sm-12 culmn">
						<div class="testimonial">
							<div class="auto-container">
								<div class="testimonial-outer">
									<div class="testimonial-carousel">
										<div class="swiper-container testimonial-content">
											<div class="swiper-wrapper">
												<div class="swiper-slide">
													<!-- Testimonial Block -->
													<div class="testimonial-block">
														<div class="inner-box">
															<h2>Richard Robardson</h2>
															<h3>A Business Owner</h3>
															<div class="content-box">
																<div class="row">
																	<div class="col-xl-8 col-lg-12">
																		<p>Duis consectetur feugiat auctor. Morbi nec
																			enim luctus, feugiat arcu <br> id, ultricies
																			ante. Duis vel massa eleifend, porta est
																			non, feugiat <br> metus. Cras ante massa,
																			tincidunt nec vitae sem.</p>
																		<ul class="ratting">
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																		</ul>
																	</div>
																	<div class="col-xl-4 col-lg-12">
																		<div class="image">
																			<img src="{{asset('web_assets')}}/assets/images/testimonials/testimonials-1-1.png"
																				alt="">
																		</div>
																	</div>
																</div>
															</div>
														</div>
													</div>
												</div>
												<div class="swiper-slide">
													<!-- Testimonial Block -->
													<div class="testimonial-block">
														<div class="inner-box">
															<h2>Richard Robardson</h2>
															<h3>A Business Owner</h3>
															<div class="content-box">
																<div class="row">
																	<div class="col-xl-8 col-lg-12">
																		<p>Duis consectetur feugiat auctor. Morbi nec
																			enim luctus, feugiat arcu <br> id, ultricies
																			ante. Duis vel massa eleifend, porta est
																			non, feugiat <br> metus. Cras ante massa,
																			tincidunt nec vitae sem.</p>
																		<ul class="ratting">
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																		</ul>
																	</div>
																	<div class="col-xl-4 col-lg-12">
																		<div class="image">
																			<img src="{{asset('web_assets')}}/assets/images/testimonials/testimonials-1-1.png"
																				alt="">
																		</div>
																	</div>
																</div>
															</div>
														</div>
													</div>
												</div>
												<div class="swiper-slide">
													<!-- Testimonial Block -->
													<div class="testimonial-block">
														<div class="inner-box">
															<h2>Richard Robardson</h2>
															<h3>A Business Owner</h3>
															<div class="content-box">
																<div class="row">
																	<div class="col-xl-8 col-lg-12">
																		<p>Duis consectetur feugiat auctor. Morbi nec
																			enim luctus, feugiat arcu <br> id, ultricies
																			ante. Duis vel massa eleifend, porta est
																			non, feugiat <br> metus. Cras ante massa,
																			tincidunt nec vitae sem.</p>
																		<ul class="ratting">
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																		</ul>
																	</div>
																	<div class="col-xl-4 col-lg-12">
																		<div class="image">
																			<img src="{{asset('web_assets')}}/assets/images/testimonials/testimonials-1-1.png"
																				alt="">
																		</div>
																	</div>
																</div>
															</div>
														</div>
													</div>
												</div>
												<div class="swiper-slide">
													<!-- Testimonial Block -->
													<div class="testimonial-block">
														<div class="inner-box">
															<h2>Richard Robardson</h2>
															<h3>A Business Owner</h3>
															<div class="content-box">
																<div class="row">
																	<div class="col-xl-8 col-lg-12">
																		<p>Duis consectetur feugiat auctor. Morbi nec
																			enim luctus, feugiat arcu <br> id, ultricies
																			ante. Duis vel massa eleifend, porta est
																			non, feugiat <br> metus. Cras ante massa,
																			tincidunt nec vitae sem.</p>
																		<ul class="ratting">
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																			<li><i class="fas fa-star"></i></li>
																		</ul>
																	</div>
																	<div class="col-xl-4 col-lg-12">
																		<div class="image">
																			<img src="{{asset('web_assets')}}/assets/images/testimonials/testimonials-1-1.png"
																				alt="">
																		</div>
																	</div>
																</div>
															</div>
														</div>
													</div>
												</div>
											</div>
										</div>
										<div class="row">
											<div class="col-xl-8 col-lg-12">
												<!-- Swiper -->
												<div class="swiper-container testimonial-thumbs">
													<div class="swiper-wrapper">
														<div class="swiper-slide">
															<div class="author-thumb"><img
																	src="{{asset('web_assets')}}/assets/images/testimonials/testimonials-thumb-1.png"
																	alt=""></div>
														</div>
														<div class="swiper-slide">
															<div class="author-thumb"><img
																	src="{{asset('web_assets')}}/assets/images/testimonials/testimonials-thumb-2.png"
																	alt=""></div>
														</div>
														<div class="swiper-slide">
															<div class="author-thumb"><img
																	src="{{asset('web_assets')}}/assets/images/testimonials/testimonials-thumb-3.png"
																	alt=""></div>
														</div>
														<div class="swiper-slide">
															<div class="author-thumb"><img
																	src="{{asset('web_assets')}}/assets/images/testimonials/testimonials-thumb-4.png"
																	alt=""></div>
														</div>
													</div>
												</div>
											</div>
											<div class="col-xl-4 col-lg-12">
												<div class="swiper-nav-button">
													<!-- Add Arrows -->
													<div class="swiper-button-next"><i class="fas fa-arrow-right"></i>
													</div>
													<div class="swiper-button-prev"><i class="fas fa-arrow-left"></i>
													</div>
												</div>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</section>
		<!--End Faqs Testimonials -->


		<!-- Why Choos us -->
		<section class="why-choos-us" style="background-image: url(assets/images/background/why-choos-us-bg-3.png); display: none;">
			<div class="auto-container">
				<div class="row">
					<div class="col-lg-8 col-sm-12">
						<div class="sec-title" data-wow-delay="200ms" data-wow-duration="1200ms">
							<h3>Why Choose <span>Us</span></h3>
							<h2>Perfect Calculation Grow Your <br> Business <span>Right Consultation</span></h2>
							<p>Dolore magna aliquyam erat, sed diam voluptua. At vero eos et accusam et justo duo do-
								<br>lores et ea rebum. Stet clita kasd gubergren, no sea takimata sanctus est Lorem
								ipsum justo <br> duo dolores et ea rebum. Stet clita ipsum dolor sit ame</p>
						</div>
						<!-- <div class="service-block">
							<div class="row">
								<div class="col-xl-4  col-lg-6 col-sm-12" data-wow-delay="400ms"
									data-wow-duration="1200ms">
									<div class="item">
										<div class="icon"><span class="flaticon-consulting"></span></div>
										<h2>30k Consultation</h2>
										<p>Country we have adviced they are very satisfied.</p>
									</div>
								</div>
								<div class="col-xl-4  col-lg-6 col-sm-12" data-wow-delay="600ms"
									data-wow-duration="1200ms">
									<div class="item">
										<div class="icon"><span class="flaticon-problem"></span></div>
										<h2>46k Solved</h2>
										<p>Country we have adviced they are very satisfied.</p>
									</div>
								</div>
								<div class="col-xl-4  col-lg-6 col-sm-12" data-wow-delay="800ms"
									data-wow-duration="1200ms">
									<div class="item">
										<div class="icon"><span class="flaticon-certification"></span></div>
										<h2>Worlwide Awards</h2>
										<p>Country we have adviced they are very satisfied.</p>
									</div>
								</div>
							</div>
						</div> -->
						<div class="btn-box" data-wow-delay="1000ms" data-wow-duration="1200ms">
							<a href="#" class="theme-btn btn-style-one">
								<span class="btn-title">Request Your Call Back</span>
							</a>
						</div>
					</div>
					<div class="col-lg-4 col-sm-12 ">
						<div class="image"><img src="{{asset('web_assets')}}/assets/images/resource/why-choos-us-1.png" alt=""></div>
					</div>
				</div>
			</div>
		</section>
		<!--End Why Choos us -->


		<!-- Calltoaction -->
		<!-- <section class="calltoaction" style="background-image: url(assets/images/background/calltoaction-bg.jpg);">
			<div class="auto-container">
				<div class="row">
					<div class="col-lg-9 col-sm-12">
						<div class="sec-title light wow fadeInUp" data-wow-delay="200ms" data-wow-duration="1200ms">
							<h3>Click in Mind</h3>
							<h2>It’s Time To Show You. <br>We Help, We Fix You. Just Start Today</h2>
						</div>
					</div>
					<div class="col-lg-3 col-sm-12 wow fadeInUp" data-wow-delay="200ms" data-wow-duration="1200ms">
						<div class="btn-box">
							<a href="#" class="theme-btn btn-style-one">
								<span class="btn-title">Get a Free Qoute</span>
							</a>
						</div>
					</div>
				</div>
			</div>
		</section> -->
		<!--End Calltoaction -->


		<!-- Team -->
		<section class="team" style="display: none;">
			<div class="auto-container">
				<div class="sec-title wow fadeInUp" data-wow-delay="200ms" data-wow-duration="1200ms">
					<h3>Consultation <span>Management Team</span></h3>
					<h2>We Do- Protect, Fix, Business <br> <span>Growth, Make Smile You.</span></h2>
					<!-- <p>Think positive.It’s very important to create myself groth. Our consultation <br> team will help
						you.</p> -->
				</div>
				<div class="row">
					<div class="col-xl-4  col-lg-6 col-sm-12 wow fadeInUp" data-wow-delay="400ms"
						data-wow-duration="1200ms">
						<div class="item">
							<div class="image"><img src="{{asset('web_assets')}}/assets/images/team/team1-1.png" alt=""></div>
							<h2><a href="#">Mantul Maronx</a></h2>
							<h3>Senior Advisor</h3>
							<p>I will help you with any financial advices. <br> justo duo dolores et ea rebum. Stet
								clita kasd guber- <br> gren, no sea takimata sanctus est <br> Lorem ipsum dolor sit amet
							</p>
							<div class="link-btn"><a href="#"><span class="fas fa-plus"></span></a></div>
						</div>
					</div>
					<div class="col-xl-4  col-lg-6 col-sm-12 wow fadeInUp" data-wow-delay="600ms"
						data-wow-duration="1200ms">
						<div class="item">
							<div class="image"><img src="{{asset('web_assets')}}/assets/images/team/team1-2.png" alt=""></div>
							<h2><a href="#">Janorex Makey</a></h2>
							<h3>Problem Fixer</h3>
							<p>I will help you with any financial advices. <br> justo duo dolores et ea rebum. Stet
								clita kasd guber- <br> gren, no sea takimata sanctus est <br> Lorem ipsum dolor sit amet
							</p>
							<div class="link-btn"><a href="#"><span class="fas fa-plus"></span></a></div>
						</div>
					</div>
					<div class="col-xl-4  col-lg-6 col-sm-12 wow fadeInUp" data-wow-delay="800ms"
						data-wow-duration="1200ms">
						<div class="item">
							<div class="image"><img src="{{asset('web_assets')}}/assets/images/team/team1-3.png" alt=""></div>
							<h2><a href="#">RT Shuvroli</a></h2>
							<h3>Senior Advisor</h3>
							<p>I will help you with any financial advices. <br> justo duo dolores et ea rebum. Stet
								clita kasd guber- <br> gren, no sea takimata sanctus est <br> Lorem ipsum dolor sit amet
							</p>
							<div class="link-btn"><a href="#"><span class="fas fa-plus"></span></a></div>
						</div>
					</div>
				</div>
			</div>
		</section>
		<!--End Team -->


		<!-- Clients -->
		<section class="clients pt-0" style="background-image: url(assets/images/background/clinents-bg.png);" >
			@include('web.partials.brands')
		</section>
		<!--End Clients -->


		<!-- Work -->
		<section class="work"  style="display: none;">
			<div class="auto-container">
				<div class="sec-title wow fadeInUp" data-wow-delay="200ms" data-wow-duration="1200ms">
					<h3>Our <span>Products</span></h3>
					<h2>Explore <br> <span>Our Products.</span></h2>
					<!-- <p>Think positive.It’s very important to create myself groth. Our consultation <br> team will help
						you.</p> -->
				</div>
				<div class="row wow fadeInUp" data-wow-delay="400ms" data-wow-duration="1200ms">
					<div class="col-xl-4  col-lg-6 col-sm-12">
						<div class="item">
							<div class="image"><img src="https://i0.wp.com/sawgrafter.com/wp-content/uploads/2018/05/GreatNeck-N2610-26-Inch-10-TPI-Cross-Cut-Hand-Saw.jpg?fit=1500%2C1500&ssl=1" alt=""></div>
							<div class="lower-content"
								style="background-image: url(assets/images/shape/work-link-img-shape.png);">
								<div class="link-btn"><a href="#"><span class="fas fa-plus"></span></a></div>
								<h2>FERROVER, IRON REAGENT    PK/100</h2>
								<h4>AED 110.00</h4>
								<!-- <p>Loinvidunt ut labore et dolore <br> magquyam erat, sed diam voluptua. At vero <br>
									eos et accusam et. lores et ea rebum. </p> -->
							</div>
						</div>
					</div>
					<div class="col-xl-4  col-lg-6 col-sm-12">
						<div class="item">
							<div class="image"><img src="https://rukminim1.flixcart.com/image/416/416/ku04o7k0/hammer/r/c/u/1-finishing-hammer-raghavoverseas-original-imag78ctfpymvaua.jpeg?q=70" alt=""></div>
							<div class="lower-content"
								style="background-image: url(assets/images/shape/work-link-img-shape.png);">
								<div class="link-btn"><a href="#"><span class="fas fa-plus"></span></a></div>
								<h2>FERROVER, IRON REAGENT    PK/100</h2>
								<h4>AED 110.00</h4>
							</div>
						</div>
					</div>
					<div class="col-xl-4  col-lg-6 col-sm-12">
						<div class="item">
							<div class="image"><img src="https://images.thdstatic.com/productImages/272a1d32-206d-4ea6-9090-e6bcc3769b9d/svn/stanley-planes-21-296-e1_600.jpg" alt=""></div>
							<div class="lower-content"
								style="background-image: url(assets/images/shape/work-link-img-shape.png);">
								<div class="link-btn"><a href="#"><span class="fas fa-plus"></span></a></div>
								<h2>FERROVER, IRON REAGENT    PK/100</h2>
								<h4>AED 110.00</h4>
							</div>
						</div>
					</div>
					<div class="col-xl-4  col-lg-6 col-sm-12">
						<div class="item">
							<div class="image"><img src="https://5.imimg.com/data5/EI/YO/XF/SELLER-89275743/screwdriver-500x500.jpg" alt=""></div>
							<div class="lower-content"
								style="background-image: url(assets/images/shape/work-link-img-shape.png);">
								<div class="link-btn"><a href="#"><span class="fas fa-plus"></span></a></div>
								<h2>FERROVER, IRON REAGENT    PK/100</h2>
								<h4>AED 110.00</h4>
							</div>
						</div>
					</div>
					<div class="col-xl-4  col-lg-6 col-sm-12">
						<div class="item">
							<div class="image"><img src="https://www.nelsencorp.com/ecomm_images/items/large/tk927.jpg" alt=""></div>
							<div class="lower-content"
								style="background-image: url(assets/images/shape/work-link-img-shape.png);">
								<div class="link-btn"><a href="#"><span class="fas fa-plus"></span></a></div>
								<h2>FERROVER, IRON REAGENT    PK/100</h2>
								<h4>AED 110.00</h4>
								<!-- <p>Loinvidunt ut labore et dolore <br> magquyam erat, sed diam voluptua. At vero <br>
									eos et accusam et. lores et ea rebum. </p> -->
							</div>
						</div>
					</div>
					<div class="col-xl-4  col-lg-6 col-sm-12">
						<div class="item">
							<div class="image"><img src="https://m.media-amazon.com/images/I/51RsIgx-MkL.jpg" alt=""></div>
							<div class="lower-content"
								style="background-image: url(assets/images/shape/work-link-img-shape.png);">
								<div class="link-btn"><a href="#"><span class="fas fa-plus"></span></a></div>
								<h2>FERROVER, IRON REAGENT    PK/100</h2>
								<h4>AED 110.00</h4>
							</div>
						</div>
					</div>
				</div>
			</div>
		</section>
		<!--End Work -->


		<!-- Blog -->
		<section class="blog" style="background-image: url(assets/images/background/blog-bg.png); display: none;">
			<div class="auto-container">
				<div class="sec-title center wow fadeInUp" data-wow-delay="200ms" data-wow-duration="1200ms">
					<h3>Every Day <span>Updates</span></h3>
					<h2>Consilting News And <span>Updates</span></h2>
				</div>
				<div class="theme_carousel owl-theme owl-carousel"
					data-options='{"loop": true, "margin": 30, "autoheight":true, "lazyload":true, "nav": true, "dots": true, "autoplay": true, "autoplayTimeout": 6000, "smartSpeed": 300, "responsive":{ "0" :{ "items": "1" }, "600" :{ "items" : "2" }, "768" :{ "items" : "3" } , "992":{ "items" : "3" }, "1200":{ "items" : "3" }}}'>

					<div class="inner-box">
						<div class="image">
							<div class="overflow">
								<a href="#"><img src="{{asset('web_assets')}}/assets/images/blog/blog-1-1.jpg" alt=""></a>
							</div>
							<div class="date">15 Mar 2020</div>
						</div>
						<div class="lower-content">
							<ul class="post-meta">
								<li><a href="#"><i class="far fa-user"></i>Post By: Kj Rihut</a></li>
								<li><a href="#"><i class="far fa-comment"></i>03 Comments</a></li>
							</ul>
							<h3><a href="#">Most financial skill provided to you grow business</a></h3>
							<div class="link-btn"><a href="#"><span
										class="fas fa-angle-double-right"></span></a></div>
						</div>
					</div>
					<div class="inner-box">
						<div class="image">
							<div class="overflow">
								<a href="#"><img src="{{asset('web_assets')}}/assets/images/blog/blog-1-2.jpg" alt=""></a>
							</div>
							<div class="date">15 Mar 2020</div>
						</div>
						<div class="lower-content">
							<ul class="post-meta">
								<li><a href="#"><i class="far fa-user"></i>Post By: Kj Rihut</a></li>
								<li><a href="#"><i class="far fa-comment"></i>03 Comments</a></li>
							</ul>
							<h3><a href="#">Most financial skill provided to you grow business</a></h3>
							<div class="link-btn"><a href="#"><span
										class="fas fa-angle-double-right"></span></a></div>
						</div>
					</div>
					<div class="inner-box">
						<div class="image">
							<div class="overflow">
								<a href="#"><img src="{{asset('web_assets')}}/assets/images/blog/blog-1-3.jpg" alt=""></a>
							</div>
							<div class="date">15 Mar 2020</div>
						</div>
						<div class="lower-content">
							<ul class="post-meta">
								<li><a href="#"><i class="far fa-user"></i>Post By: Kj Rihut</a></li>
								<li><a href="#"><i class="far fa-comment"></i>03 Comments</a></li>
							</ul>
							<h3><a href="#">Most financial skill provided to you grow business</a></h3>
							<div class="link-btn"><a href="#"><span
										class="fas fa-angle-double-right"></span></a></div>
						</div>
					</div>

				</div>
			</div>
		</section>
		<!--End Blog -->


		<!-- Map Contact -->
		<section class="map-contact-info" style="display: none;">
			<div class="auto-container">
				<div class="row">
					<div class="col-xl-6 col-lg-12 col-sm-12">
						<div class="map">
							<div class="map-column">
								<iframe class="map-height" src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3634.862413777317!2d54.516456036117006!3d24.35128490941628!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3e5e40b4b650fcb7%3A0x9c4f4fd6d4d0ac29!2sMusaffah%20-%20M-26%20-%20Abu%20Dhabi%20-%20United%20Arab%20Emirates!5e0!3m2!1sen!2sin!4v1685777547086!5m2!1sen!2sin" width="100%" height="100%" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>
								<!-- <div class="map-canvas" data-zoom="12" data-lat="-37.817085" data-lng="144.955631"
									data-type="roadmap" data-hue="#ffc400" data-title="Envato"
									data-icon-path="{{asset('web_assets')}}/assets/images/icons/map-marker.png"
									data-content="Melbourne VIC 3000, Australia<br><a href='mailto:Lab@talentoilfields.com'>Lab@talentoilfields.com</a>">
								</div> -->
							</div>
						</div>
					</div>
					<div class="col-xl-6 col-lg-12 col-sm-12">
						<div class="contact">
							<div class="sec-title wow fadeInUp" data-wow-delay="200ms" data-wow-duration="1200ms">
								<h3>Our Address</h3>
								<h2>Contact <span>Information</span></h2>
							</div>
							<div class="row wow fadeInUp" data-wow-delay="400ms" data-wow-duration="1200ms">
								<div class="info-column col-lg-12">
									<div class="icon-box">
										<div class="icon"><span class="fas fa-envelope"></span></div>
										<h3>Mail Information</h3>
										<ul>
											<li>Lab@talentoilfields.com</li>
										</ul>
									</div>
								</div>
								<div class="info-column col-lg-12">
									<div class="icon-box">
										<div class="icon"><span class="fas fa-map-marker-alt"></span></div>
										<h3>Our Main Office Address</h3>
										<ul>
											<li>Office No 19,M-26, Mussafah Khalfan Abdullah Khading Building , Abu
												Dhabi</li>
										</ul>
									</div>
								</div>
								<div class="info-column col-lg-12">
									<div class="icon-box">
										<div class="icon"><span class="fas fa-phone"></span></div>
										<h3>Call Us Now</h3>
										<ul>
											<li>02 5866266, +971 58 9095209</li>
										</ul>
									</div>
								</div>
							</div>
							<div class="btn-box wow fadeInUp" data-wow-delay="600ms" data-wow-duration="1200ms">
								<a href="#" class="theme-btn btn-style-one"><span class="btn-title">Contact
										Us</span></a>
							</div>
						</div>
					</div>
				</div>
			</div>
		</section>
		<!--End Map Contact -->


		    <!-- Contact Info -->
			<section class="contact-info" id="contactinfo">
				<div class="auto-container">
					<div class="full-content wow fadeInUp" data-wow-delay="700ms" data-wow-duration="1200ms" style="background-image: url(assets/images/shape/contact-info.png);">
						<div class="row">
							<div class="col-xl-6 col-lg-12 col-sm-12">
								<div class="contact">
									<div class="sec-title">
										<!-- <h3><span>Our Address</span></h3> -->
										<h2>Contact <span>Information</span></h2>
									</div>
									@include('web.partials.contact_info')
								</div>
							</div>
							<div class="col-xl-6 col-lg-12 col-sm-12">
								<!-- Contact Form-->
								<div class="contact-form">
									<div class="sec-title">
										<!-- <h3><span>Our Address</span></h3> -->
										<h2>Get a free<span> Quote</span></h2>
									</div>
									@include('web.partials.contact_form')
								</div>
							</div>
						</div>
					</div>
				</div>
			</section>
			<!--End Contact Info -->


@endsection