@php $settings = \App\Models\ContactUsSetting::get()->first(); @endphp
		<!-- Main Footer -->
		<footer class="main-footer" style="background-image: url({{asset('web_assets/assets/images/background/footer-bg.png')}});">
			<div class="auto-container">
				<div class="widgets-section">
					<div class="row clearfix">
						<div class="column col-xl-4  col-lg-6 col-sm-12" data-wow-delay="200ms"
							data-wow-duration="1200ms">
							<div class="footer-widget logo-widget">
								<div class="widget-content">
									<div class="footer-logo">
										<a href="#"><img class="lazy-image"
												src="{{asset('web_assets')}}/assets/images/logo.png"
												data-src="{{asset('web_assets')}}/assets/images/logo.png" alt="" /></a>
									</div>
									<!-- <p>Let’s start business today form grow Many.</p> -->
									<ul class="social-links clearfix">
										<li><a href="#"><span class="fab fa-facebook-f"></span></a></li>
										<li><a href="#"><span class="fab fa-twitter"></span></a></li>
										<li><a href="#"><span class="fab fa-linkedin-in"></span></a></li>
										<li><a href="#"><span class="fab fa-pinterest-p"></span></a></li>
									</ul>
								</div>
							</div>
						</div>
						<div class="column col-xl-2 col-lg-6 col-sm-12" data-wow-delay="400ms"
							data-wow-duration="1200ms">
							<div class="footer-widget links-widget">
								<div class="widget-content">
									<h3>Links</h3>
									<ul>
										<!-- <li><a href="#">Consultng Services</a></li> -->
										<li><a href="{{route('terms_conditions')}}">Terms and Conditions</a></li>
										<li><a href="{{route('privacy_policy')}}">Privacy Policy</a></li>
										<!-- <li><a href="contact.html">Contact Us</a></li> -->
										<!-- <li><a href="#">Home</a></li> -->
									</ul>
								</div>
							</div>
						</div>
						<div class="column col-xl-2 col-lg-6 col-sm-12" data-wow-delay="600ms"
							data-wow-duration="1200ms">
							<div class="footer-widget links-widget">
								<div class="widget-content">
									<h3>About Us.</h3>
									<ul>
										<li><a href="{{route('about_us')}}">About Us</a></li>
										<li><a href="{{route('contact_us')}}">Contact Us</a></li>
										<!-- <li><a href="contact.html">Contact Us</a></li> -->
										<!-- <li><a href="#">Sign in</a></li> -->
										<!-- <li><a href="#">My account</a></li> -->
									</ul>
								</div>
							</div>
						</div>
						<div class="column col-xl-4  col-lg-6 col-sm-12" data-wow-delay="800ms"
							data-wow-duration="1200ms">
							<div class="footer-widget contact-widget">
								<div class="widget-content">
									<!-- <h3>Contact Us.</h3> -->
									<ul class="list-address">
										<li><i class="fas fa-map-marker-alt"></i>{{$settings->location}}</li>
										<!-- <li class="line">Office No 19,M-26</li> -->
										<li><i class="fas fa-envelope"></i><a
												href="mailto:">{{$settings->email}}</a></li>
									</ul>
									<div class="number"><span class="fas fa-phone"></span>+{{$settings->mobile}}</div>
								</div>
							</div>
						</div>
					</div>
				</div>
				
			</div>
		</footer>
		<!--End Main Footer -->


		<!-- Footer Bottom -->
		<section class="footer-bottom">
			<div class="auto-container" data-wow-delay="800ms" data-wow-duration="800ms">
				<div class="copyright">
					<p>© {{date('Y')}}, {{config('global.site_name')}}. All Right Reserved.</p>
				</div>
			</div>
		</section>
		<!--End Footer Bottom -->


	</div>
	

	<!--Scroll to top-->
	<div class="scroll-to-top scroll-to-target" data-target="html"><span class="fas fa-angle-double-up"></span></div>

	<div class="modal fade" id="otpModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLongTitle" aria-hidden="true">
		<div class="modal-dialog modal-dialog-centered" role="document">
			<div class="modal-content">
				<div class="modal-body text-center position-relative">
					<span  class="close btn_close" data-dismiss="modal" aria-label="Close" aria-hidden="true">&times;</span>
					<h5 class="modal-title" id="exampleModalLongTitle">OTP VERIFICATION</h5>
					
					<form method="post" action="" id="otp-form">
						@csrf
						<div class="otp-input otp-group mt-4 mb-4">
                            <input type="number" id="otp1" class="otpinput" name="digit_1" oninput="digitValidate(this)" dir="ltr" onkeyup="tabChange(1)" max-length="1" pattern="/^-?\d+\.?\d*$/"  required="">
                            <input type="number" id="otp2" class="otpinput" oninput="digitValidate(this)" dir="ltr" onkeyup="tabChange(2)" max-length="1" pattern="/^-?\d+\.?\d*$/" name="digit_2" required="">
                            <input type="number" id="otp3" class="otpinput" oninput="digitValidate(this)" dir="ltr" onkeyup="tabChange(3)" max-length="1" pattern="/^-?\d+\.?\d*$/" name="digit_3" required="">
                            <input type="number" id="otp4" class="otpinput" oninput="digitValidate(this)" dir="ltr" onkeyup="tabChange(4)" max-length="1" pattern="/^-?\d+\.?\d*$/" name="digit_4" required="">
                        </div>
                        <input type="hidden" value="{{route('verify-otp')}}" id="send_url"
                                           name="send_url">
                                           <input type="hidden" name="signup" value="1">
                                           <input type="hidden" name="user_id" value="" id="userid">
						<button type="submit" style="width: 200px;" class="theme-btn btn-style-one submit-btn login_btn pt-2 pb-2" name="submit">Verify</button>
					</form>
				</div>
			</div>
		</div>
    </div>

    <div class="modal fade" id="modallogout" tabindex="-1" role="dialog" aria-labelledby="exampleModalLongTitle" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content">
                <div class="modal-body text-center position-relative">
                    <span  class="close btn_close" data-bs-dismiss="modal" aria-label="Close" aria-hidden="true">&times;</span>
                    <h5 class="modal-title mt-3 mb-4">Are you sure want to cancel this order?</h5>
                    <button type="button" style="width: 200px;" class="theme-btn btn-style-one submit-btn login_btn pt-2 pb-2" data-bs-dismiss="modal" aria-label="Close">No</button>
                    <button type="button" style="width: 200px;" order-id="" id="submitcancel" class="theme-btn btn-style-one submit-btn login_btn pt-2 pb-2" >Yes</button>
                </div>
            </div>
        </div>
    </div>



	<div class="modal fade" id="alertsuccess" tabindex="-1" role="dialog" aria-labelledby="exampleModalLongTitle" aria-hidden="true">
		<div class="modal-dialog modal-dialog-centered" role="document">
			<div class="modal-content">
				<div class="modal-body text-center position-relative">
					<span  class="close btn_close" data-dismiss="modal" aria-label="Close" aria-hidden="true">&times;</span>
					<h5 class="modal-title mt-3 mb-4" id="messagealert">OTP VERIFICATION</h5>
					<button type="button" style="width: 200px;" class="theme-btn btn-style-one submit-btn login_btn pt-2 pb-2" data-dismiss="modal" aria-label="Close">Ok</button>
				</div>
			</div>
		</div>
    </div>

     <div class="modal fade" id="modallgout" tabindex="-1" role="dialog" aria-labelledby="exampleModalLongTitle" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content">
                <div class="modal-body text-center position-relative">
                    <span  class="close btn_close" data-bs-dismiss="modal" aria-label="Close" aria-hidden="true">&times;</span>
                    <h5 class="modal-title mt-3 mb-4" >Are you sure want to logout?</h5>
                    <button type="button" style="width: 200px;" class="theme-btn btn-style-one submit-btn login_btn pt-2 pb-2" data-bs-dismiss="modal" aria-label="Close">No</button>
                    <a href="{{route('logout')}}"><button type="button" style="width: 200px;" order-id="" id="submitcancel" class="theme-btn btn-style-one submit-btn login_btn pt-2 pb-2" >Yes</button></a>
                </div>
            </div>
        </div>
    </div>
	
	
	<div class="modal fade" id="forgotpass" tabindex="-1" role="dialog" aria-labelledby="exampleModalLongTitle" aria-hidden="true">
		<div class="modal-dialog modal-dialog-centered" role="document">
			<div class="modal-content">
				<div class="modal-body position-relative">
					<span  class="close btn_close" data-dismiss="modal" aria-label="Close" aria-hidden="true">&times;</span>
					<h5 class="modal-title mt-3 text-center mb-3 text-black" id="exampleModalLongTitle">Reset Password</h5>

					<form  class="forgotpassform" id="forgot-password-form_" data-parsley-validate="true" method="post">
						<div class="form-group">
							<div class="title"><h3>Email Address*</h3></div>
							<input type="hidden" name="is_web" value="1" />
							<input type="email" name="email" id="emailid" placeholder="" required autocomplete="off">
							<input type="hidden" name="send_url" value="{{route('api.forgot_password')}}" autocomplete="off">
						</div>
						<button type="submit" style="width: 100%;" class="theme-btn btn-style-one pt-2 pb-2">Reset Password</button>
					</form>
				</div>
			</div>
		</div>
    </div>