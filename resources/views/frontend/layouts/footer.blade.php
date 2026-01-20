
<!-- Footer -->
<footer class="text-lg-start bg-light text-muted">

  <!-- Section: Links  -->
  <section class="pt-2 pb-3 footer_top">
    <div class="container text-md-start mt-5">
      <!-- Grid row -->
       <!-- Grid column -->
        <!-- if($page){
          $route = route('page',base64_encode($page->id));
        } -->
        @php
        $page = \App\Article::where('status',1)->where('slug','aboutus')->first();
        $contact_details = contact_details();
        $route = route('story').'#position';
        @endphp

      <div class="row mt-3">
        <!-- Grid column -->
        <div class="col-md-6 col-lg-3 col-xl-3 mx-auto mb-4">
          <!-- Content -->
          <h6 class="fw-bold mb-4">
            <img src="{{asset('homepage')}}/images/logo/logo.svg" class="img-fluid" width="180" alt="">
          </h6>
          <p class="d-flex align-items-start mb-4"><img src="{{asset('homepage')}}/images/icons/envelope-icon.svg" class="img-fluid me-3" alt=""> {{$contact_details->email}}</p>
          <p class="d-flex align-items-start"><img src="{{asset('homepage')}}/images/icons/map-icon.svg" class="img-fluid me-3" alt=""> {{$contact_details->location}}</p>
        </div>

        <!-- Grid column -->
        <div class="col-6 col-lg-3 col-xl-2 mx-auto mb-4">
          <!-- Links -->
          <h6 class="fw-bold mb-4">
            about splidu
          </h6>
          <p>
            <a href="{{$route}}">WORK WITH US</a>
          </p>

        </div>
        <!-- Grid column -->

        <!-- Grid column -->
        <div class="col-6 col-lg-3 col-xl-2 mx-auto mb-4">
          <!-- Links -->
          <h6 class="fw-bold mb-4">
            learn more
          </h6>
          @foreach(cms_pages() as $page)
            <p>
              <a href="{{route('page',base64_encode($page->id))}}">{{$page->title_en}}</a>
            </p>
          @endforeach

          <!-- <p>
            <a href="#">Privacy Policy</a>
          </p>
          <p>
            <a href="#">Terms And Conditions</a>
          </p>
          <p>
            <a href="#">Cookies Policy</a>
          </p>
          <p>
            <a href="#">Cancellation And Refund</a>
          </p>
          <p>
            <a href="#">Code Of Conduct</a>
          </p>
          <p>
            <a href="@">Terms Of Use</a>
          </p> -->
        </div>
        <!-- Grid column -->

        <!-- Grid column -->
        <div class="col-md-6 col-lg-3 col-xl-3 mx-auto mb-4">
          <!-- Links -->
          <h6 class="fw-bold mb-4">social links</h6>
          <div class="footer_social_links mb-4">
            <a href="{{$contact_details->twitter}}" target="_blank" class="me-2 text-reset">
              <img src="{{asset('homepage')}}/images/icons/twitter-icon.svg" class="img-fluid" alt="">
            </a>
            <a href="{{$contact_details->instagram}}" target="_blank" class="me-2 text-reset">
              <img src="{{asset('homepage')}}/images/icons/insta-icon.svg" class="img-fluid" alt="">
            </a>
            <a href="{{$contact_details->facebook}}" target="_blank" class="me-2 text-reset">
              <img src="{{asset('homepage')}}/images/icons/facebook-icon.svg" class="img-fluid" alt="">
            </a>
            <a href="{{$contact_details->linkedin}}" target="_blank" class="me-2 text-reset">
              <img src="{{asset('homepage')}}/images/icons/linkedin-icon.svg" class="img-fluid" alt="">
            </a>
            <!-- mobile -->
            <!--  -->
            <a href="https://api.whatsapp.com/send?phone={{$contact_details->mobile}}" target="_blank" class="me-2 text-reset">
              <img src="{{asset('homepage')}}/images/icons/whatsapp-icon.svg" class="img-fluid" alt="">
            </a>
          </div>
          <ul class="footer_app_links">
            <li>
              <a href="https://play.google.com/store/apps/details?id=com.dxb.splidu" target="_blank">
                <img src="{{asset('homepage')}}/images/google-play.png" width="150" alt="">
              </a>
            </li>
            <li>
              <a href="https://apps.apple.com/ae/app/splidu/id6444512357" target="_blank">
                <img src="{{asset('homepage')}}/images/app-store.png" width="150" alt="">
              </a>
            </li>
          </ul>
        </div>
        <!-- Grid column -->
      </div>
      <!-- Grid row -->
    </div>
  </section>
  <!-- Section: Links  -->
  <div class="container" style="border-top: 1px solid rgb(112 112 112 / 29%);">
    <div class="text-center p-3 footer_bottom">
      Copyright © 2022-2029 splidu.com. All Rights Reserved.
    </div>
  </div>
</footer>
<!-- Footer -->
