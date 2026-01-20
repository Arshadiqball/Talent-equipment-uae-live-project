  @php
                        $contact = \App\Models\ContactUsSetting::first();
                        if($contact == null){
                            $contact  = new \App\Models\ContactUsSetting();
                        }
                    @endphp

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
                                                src="{{asset('web_assets/assets/images/resource/image-spacer-for-validation.png')}}"
                                                data-src="{{asset('web_assets/assets/images/logo.png')}}" alt="" /></a>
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
                                        <li><a href="#">Terms and Conditions</a></li>
                                        <li><a href="#">Privacy Policy</a></li>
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
                                        <li><a href="about.html">About Us</a></li>
                                        <li><a href="contact.html">Contact Us</a></li>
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
                                        <li><i class="fas fa-map-marker-alt"></i>Office No 19,M-26, Mussafah Khalfan Abdullah Khading Building , Abu Dhabi</li>
                                        <!-- <li class="line">Office No 19,M-26</li> -->
                                        <li><i class="fas fa-envelope"></i><a
                                                href="mailto:">Lab@talentoilfields.com</a></li>
                                    </ul>
                                    <div class="number"><span class="fas fa-phone"></span>+971 58 9095209</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <!-- <div class="row">
                    <div class="col-xl-6 col-lg-12 col-sm-12" data-wow-delay="800ms" data-wow-duration="800ms">
                        <div class="help">
                            <h4>Our Quick Consultation Help</h4>
                            <p>Madipscing elitr, sed diam nonumy eirmod tempor invidunt ut labore et dolore magna
                                aliquyam erat, sed diam voluptua. At vero eos et accusam et justo duo dolores et ea
                                rebum. Stet clita kasd gubergren, no sea takimata </p>
                        </div>
                    </div>
                    <div class="col-xl-6 col-lg-12 col-sm-12" data-wow-delay="800ms" data-wow-duration="800ms">
                        <div class="subscribe">
                            <h4>Our Quick Consultation Help</h4>
                            <form method="post" action="#" id="contact-form">
                                <div class="row clearfix">
                                    <div class="col-md-12 form-group">
                                        <input type="email" name="email" id="email" placeholder="Your mail here"
                                            required="">
                                        <button type="submit" name="submit-form"><span
                                                class="btn-title">Submit</span></button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div> -->
            </div>
        </footer>
        <!--End Main Footer -->


        <!-- Footer Bottom -->
        <section class="footer-bottom">
            <div class="auto-container" data-wow-delay="800ms" data-wow-duration="800ms">
                <div class="copyright">
                    <p>© 2023, Talent Equipment Oil & Natural Gas LLC. All Right Reserved.</p>
                </div>
            </div>
        </section>
        <!--End Footer Bottom -->


</div>
<!--End pagewrapper-->


<!--Scroll to top-->
<div class="scroll-to-top scroll-to-target" data-target="html"><span class="fas fa-angle-double-up"></span></div>



<!-- Modal -->
<div class="modal order-detail-modal fade" id="veiwDetailModal" tabindex="-1" aria-labelledby="veiwDetailModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content">
        <div class="modal-header">
          <h5 class="modal-title" id="veiwDetailModalLabel">View Order Details</h5>
          <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close">
            <span aria-hidden="true">&times;</span>
          </button>
        </div>
        <div class="modal-body">

            <div id="loder" style="display: none;">
                <div class="d-flex justify-content-center align-items-center" style="height: 400px;">
                        <div class="spinner-grow" role="status">
                        <span class="sr-only">Loading...</span>
                    </div>
                </div>
            </div>

            <div class="accordion" id="accordionExample">
               
              </div>
       
        </div>
        
      </div>
    </div>
  </div>

   <div class="modal fade" id="changephonenumber" role="dialog" tabindex="-1" aria-labelledby="exampleModalLongTitle" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content">
                <div class="modal-body text-center position-relative">
                    <span  class="close btn_close" data-bs-dismiss="modal" aria-label="Close">&times;</span>
                    <h5 class="modal-title mt-3 mb-4">Change Phone Number</h5>
                     <form class="custom-form" id="changephoneform" method="POST" data-parsley-validate="true">
                                                @csrf
                      <div class="row">
                          <div class="col-md-4 form-group">
                                                        <select class="selectpicker" id="newdialcode" name="dial_code">
                                                            <option>Select Dial code</option>
                                                            @if(!empty($countries))
                                                            @if($countries->count() > 0) 
                            @foreach($countries as $country)
                            <option value="{{$country->dial_code}}" {{$user->dial_code == $country->dial_code ? 'selected' : ''}} >+{{$country->dial_code}} </option>
                            @endforeach 
                        @else 
                        @endif
                        @endif
                                                        </select>
                                                    </div>
                                                     <div class="col-md-8 form-group">
                                                        <input type="text" id="newphone" value="{{$user->phone??''}}" placeholder="Phone Number*" name="phone" required="">
                                                    </div>
                      </div>
                    <button type="submit" style="width: 200px;" class="theme-btn btn-style-one submit-btn login_btn pt-2 pb-2" data-bs-dismiss="modal">Save</button>
                </form>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="alertsuccess"  role="dialog" aria-labelledby="exampleModalLongTitle" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content">
                <div class="modal-body text-center position-relative">
                    <span  class="close btn_close" data-bs-dismiss="modal" aria-label="Close" aria-hidden="true">&times;</span>
                    <h5 class="modal-title mt-3 mb-4" id="messagealert">OTP VERIFICATION</h5>
                    <button type="button" style="width: 200px;" class="theme-btn btn-style-one submit-btn login_btn pt-2 pb-2" data-bs-dismiss="modal" aria-label="Close">Ok</button>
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
                    <button style="width: 200px;" class="theme-btn btn-style-one submit-btn login_btn pt-2 pb-2" data-bs-dismiss="modal">No</button>
                    <a href="{{route('logout')}}"><button type="button" style="width: 200px;" order-id="" id="submitcancel" class="theme-btn btn-style-one submit-btn login_btn pt-2 pb-2" >Yes</button></a>
                </div>
            </div>
        </div>
    </div>
    
     <div class="modal fade" id="ordercancel" tabindex="-1" role="dialog" aria-labelledby="exampleModalLongTitle" aria-hidden="true">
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


    <div class="modal fade" id="addressdelete" tabindex="-1" role="dialog" aria-labelledby="exampleModalLongTitle" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content">
                <div class="modal-body text-center position-relative">
                    <span  class="close btn_close" data-bs-dismiss="modal" aria-label="Close" aria-hidden="true">&times;</span>
                    <h5 class="modal-title mt-3 mb-4">Are you sure want to delete this address?</h5>
                    <button type="button" style="width: 200px;" class="theme-btn btn-style-one submit-btn login_btn pt-2 pb-2" data-bs-dismiss="modal" aria-label="Close">No</button>
                    <button type="button" style="width: 200px;" address-id="" id="submitdelete" class="theme-btn btn-style-one submit-btn login_btn pt-2 pb-2" >Yes</button>
                </div>
            </div>
        </div>
    </div>


<div class="address-modal-wrapper modal fade" id="addressmodal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLongTitle" aria-hidden="true">
      
      <div class="modal-dialog modal-xl modal-dialog-centered modal-dialog-scrollable">
          
          <div class="modal-content position-relative">
              <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"><i class="fa-solid fa-xmark"></i></button>
              <div class="modal-header b-0 p-0">
                  <h3 class="modal-title mb-0">Add/Edit Address</h3>
              </div>
              <div class="modal-body">
                  <div class="form-wrapper-one border-0 p-0" id="addressform">
                     
                  </div>
              </div>
          </div>
      </div>
    </div>

    
    <div class="modal fade" id="otpModal" tabindex="-1" role="dialog" aria-labelledby="exampleModalLongTitle" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered" role="document">
            <div class="modal-content">
                <div class="modal-body text-center position-relative">
                    <span  class="close btn_close" data-dismiss="modal" aria-label="Close" aria-hidden="true">&times;</span>
                    <h5 class="modal-title" id="exampleModalLongTitle">OTP VERIFICATION</h5>
                    
                    <form method="post" action="" id="otp-form-myaccount">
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
                                           <input type="hidden" name="dial_code" value="" id="dial_code">
                                           <input type="hidden" name="phone" value="" id="phone">
                        <button type="submit" style="width: 200px;" class="theme-btn btn-style-one submit-btn login_btn pt-2 pb-2" name="submit">Verify</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
<script src="{{asset('web_assets/assets/js/jquery.js')}}"></script>
<script src="{{asset('web_assets/assets/js/popper.min.js')}}"></script>
<script src="{{asset('web_assets/assets/js/bootstrap.min.js')}}"></script>
<script src="{{asset('web_assets/assets/js/bootstrap-select.min.js')}}"></script>
<script src="{{asset('web_assets/assets/js/jquery.bootstrap-touchspin.js')}}"></script>
<script src="{{asset('web_assets/assets/js/appear.js')}}"></script>
<script src="{{asset('web_assets/assets/js/swiper.min.js')}}"></script>
<script src="{{asset('web_assets/assets/js/jquery.fancybox.js')}}"></script>
<script src="{{asset('web_assets/assets/js/lazyload.js')}}"></script>
<script src="{{asset('web_assets/assets/js/wow.js')}}"></script>
<script src="{{asset('web_assets/assets/js/isotope.js')}}"></script>
<script src="{{asset('web_assets/assets/js/owl.js')}}"></script>
<script src="{{asset('web_assets/assets/js/scrollbar.js')}}"></script>
<script src="{{asset('web_assets/assets/js/TweenMax.min.js')}}"></script>
<!-- <script src="{{asset('web_assets/assets/html5lightbox/html5lightbox.js')}}"></script> -->
<script src="{{asset('web_assets/assets/js/knob.js')}}"></script>
<script src="{{asset('web_assets/assets/js/jquery.rateyo.min.js')}}"></script>
<script src="{{asset('web_assets/assets/js/script.js')}}"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/parsley.js/2.9.2/parsley.min.js" integrity="sha512-eyHL1atYNycXNXZMDndxrDhNAegH2BDWt1TmkXJPoGf1WLlNYt08CSjkqF5lnCRmdm3IrkHid8s2jOUY4NIZVQ==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/parsley.js/2.9.2/parsley.js" integrity="sha512-Fq/wHuMI7AraoOK+juE5oYILKvSPe6GC5ZWZnvpOO/ZPdtyA29n+a5kVLP4XaLyDy9D1IBPYzdFycO33Ijd0Pg==" crossorigin="anonymous" referrerpolicy="no-referrer"></script>
<!-- <script>
    $(function () {
        $(".rateYoStat").rateYo({
            starWidth: "16px",
            readOnly: true
        });
    });
</script> -->

</body>
</html>



